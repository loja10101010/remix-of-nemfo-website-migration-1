-- kolom yang diisi otomatis oleh aplikasi
ALTER TABLE public.team_client_packages ALTER COLUMN active SET DEFAULT true;
ALTER TABLE public.lomba_pendaftaran ALTER COLUMN status SET DEFAULT 'menunggu_bayar';

-- cadangan lembar kerja: ambil salinan harga dasar, paket tersimpan, dan pengaturan
CREATE OR REPLACE FUNCTION public.capture_team_worksheet_backup(reason_text text DEFAULT 'manual')
RETURNS text
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $function$
DECLARE
  v_id uuid;
  v_payload jsonb;
BEGIN
  IF NOT public.is_team_manager() THEN
    RAISE EXCEPTION 'Pengelola tim diperlukan';
  END IF;

  SELECT jsonb_build_object(
    'format', 'nempo-team-worksheet',
    'version', 1,
    'createdAt', to_char(now() at time zone 'utc', 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
    'prices', coalesce((SELECT jsonb_agg(jsonb_build_object(
        'id', p.id,
        'sort_order', p.sort_order,
        'category', p.category,
        'item', p.item,
        'details', p.details,
        'price', p.price,
        'unit', p.unit,
        'notes', p.notes,
        'created_at', to_char(p.created_at at time zone 'utc', 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
        'updated_at', to_char(p.updated_at at time zone 'utc', 'YYYY-MM-DD"T"HH24:MI:SS"Z"')
      ) ORDER BY p.sort_order) FROM public.team_base_prices p), '[]'::jsonb),
    'packages', coalesce((SELECT jsonb_agg(jsonb_build_object(
        'id', k.id,
        'name', k.name,
        'client', k.client,
        'pax', k.pax,
        'total', k.total,
        'facilities', coalesce(k.facilities, '[]'::jsonb),
        'access_hash', k.access_hash,
        'active', k.active,
        'created_at', to_char(k.created_at at time zone 'utc', 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
        'options', coalesce(k.options, '[]'::jsonb)
      ) ORDER BY k.created_at) FROM public.team_client_packages k), '[]'::jsonb),
    'settings', coalesce((SELECT s.data FROM public.team_worksheet_settings s ORDER BY s.updated_at DESC LIMIT 1), '{}'::jsonb)
  ) INTO v_payload;

  INSERT INTO public.team_worksheet_backups (payload, reason)
  VALUES (v_payload, coalesce(reason_text, 'manual'))
  RETURNING id INTO v_id;

  DELETE FROM public.team_worksheet_backups
  WHERE id NOT IN (SELECT id FROM public.team_worksheet_backups ORDER BY created_at DESC LIMIT 20);

  RETURN v_id::text;
END;
$function$;

CREATE OR REPLACE FUNCTION public.create_team_worksheet_backup()
RETURNS text
LANGUAGE sql SECURITY DEFINER SET search_path = public
AS $function$ SELECT public.capture_team_worksheet_backup('manual') $function$;

-- pulihkan lembar kerja dari berkas cadangan
CREATE OR REPLACE FUNCTION public.restore_team_worksheet_backup(document jsonb)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $function$
DECLARE
  p record;
  k record;
BEGIN
  IF NOT public.is_team_manager() THEN
    RAISE EXCEPTION 'Pengelola tim diperlukan';
  END IF;
  IF document IS NULL OR jsonb_typeof(document->'prices') <> 'array' OR jsonb_typeof(document->'packages') <> 'array' THEN
    RAISE EXCEPTION 'Berkas cadangan tidak valid';
  END IF;

  FOR p IN SELECT value AS v FROM jsonb_array_elements(document->'prices') LOOP
    INSERT INTO public.team_base_prices (id, sort_order, category, item, details, price, unit, notes, created_at, updated_at)
    VALUES ((p.v->>'id')::uuid, (p.v->>'sort_order')::int, p.v->>'category', p.v->>'item', p.v->>'details',
            (p.v->>'price')::numeric, p.v->>'unit', p.v->>'notes',
            (p.v->>'created_at')::timestamptz, (p.v->>'updated_at')::timestamptz)
    ON CONFLICT (id) DO UPDATE SET
      sort_order = EXCLUDED.sort_order, category = EXCLUDED.category, item = EXCLUDED.item,
      details = EXCLUDED.details, price = EXCLUDED.price, unit = EXCLUDED.unit,
      notes = EXCLUDED.notes, updated_at = EXCLUDED.updated_at;
  END LOOP;

  FOR k IN SELECT value AS v FROM jsonb_array_elements(document->'packages') LOOP
    INSERT INTO public.team_client_packages (id, name, client, pax, total, facilities, access_hash, active, created_at, options)
    VALUES ((k.v->>'id')::uuid, k.v->>'name', k.v->>'client', (k.v->>'pax')::numeric, (k.v->>'total')::numeric,
            coalesce(k.v->'facilities', '[]'::jsonb), k.v->>'access_hash',
            coalesce((k.v->>'active')::boolean, true),
            (k.v->>'created_at')::timestamptz, coalesce(k.v->'options', '[]'::jsonb))
    ON CONFLICT (id) DO UPDATE SET
      name = EXCLUDED.name, client = EXCLUDED.client, pax = EXCLUDED.pax, total = EXCLUDED.total,
      facilities = EXCLUDED.facilities, access_hash = EXCLUDED.access_hash,
      active = EXCLUDED.active, options = EXCLUDED.options;
  END LOOP;

  IF jsonb_typeof(document->'settings') = 'object' THEN
    UPDATE public.team_worksheet_settings
       SET data = document->'settings', updated_at = now()
     WHERE id = (SELECT id FROM public.team_worksheet_settings ORDER BY updated_at DESC LIMIT 1);
    INSERT INTO public.team_worksheet_settings (id, data, updated_at)
    SELECT gen_random_uuid(), document->'settings', now()
    WHERE NOT EXISTS (SELECT 1 FROM public.team_worksheet_settings);
  END IF;
END;
$function$;

-- buka paket klien lewat kode akses: hanya data yang boleh dilihat klien
CREATE OR REPLACE FUNCTION public.open_team_client_package(code text)
RETURNS TABLE (id uuid, name text, client text, pax numeric, total numeric, facilities jsonb, options jsonb)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public
AS $function$
  SELECT k.id, k.name, k.client, k.pax, k.total,
         coalesce(k.facilities, '[]'::jsonb), coalesce(k.options, '[]'::jsonb)
  FROM public.team_client_packages k
  WHERE k.active IS TRUE
    AND k.access_hash = encode(extensions.digest(convert_to(btrim(coalesce(code, '')), 'UTF8'), 'sha256'), 'hex')
$function$;

-- hak pakai fungsi
REVOKE EXECUTE ON FUNCTION public.capture_team_worksheet_backup(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.capture_team_worksheet_backup(text) TO authenticated, service_role;
REVOKE EXECUTE ON FUNCTION public.create_team_worksheet_backup() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.create_team_worksheet_backup() TO authenticated, service_role;
REVOKE EXECUTE ON FUNCTION public.restore_team_worksheet_backup(jsonb) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.restore_team_worksheet_backup(jsonb) TO authenticated, service_role;
REVOKE EXECUTE ON FUNCTION public.open_team_client_package(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.open_team_client_package(text) TO anon, authenticated, service_role;