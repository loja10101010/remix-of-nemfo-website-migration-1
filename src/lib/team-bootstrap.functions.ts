import { createServerFn } from '@tanstack/react-start';
import { z } from 'zod';
import { teamLoginAddress } from './team-login';

const FIRST_TEAM_ID = 'nempoteam';

/** Restore only the configured shared account; never let visitors choose its password. */
export const ensureConfiguredTeamAccount = createServerFn({ method: 'POST' })
  .inputValidator((d) => z.object({ password: z.string().min(8).max(72) }).parse(d))
  .handler(async ({ data }) => {
    const configuredPassword = process.env['NEMPO_TEAM_BOOTSTRAP_PASSWORD'];
    if (!configuredPassword) {
      console.warn('Team account provisioning: server credential unavailable');
      return { ok: false };
    }
    const encoder = new TextEncoder();
    const [expected, supplied] = await Promise.all([
      crypto.subtle.digest('SHA-256', encoder.encode(configuredPassword)),
      crypto.subtle.digest('SHA-256', encoder.encode(data.password)),
    ]);
    const a = new Uint8Array(expected);
    const b = new Uint8Array(supplied);
    let difference = 0;
    for (let index = 0; index < a.length; index++) difference |= (a[index] ?? 0) ^ (b[index] ?? 0);
    if (difference !== 0) return { ok: false };

    // The server-held credential authorizes provisioning this one identity, not CMS admin.
    const { supabaseAdmin } = await import('@/integrations/supabase/client.server');
    const { count, error: countError } = await supabaseAdmin.from('team_members').select('user_id', { count: 'exact', head: true });
    if (countError || count === null) throw new Error('Login belum tersedia. Silakan coba lagi.');
    if (count > 0) return { ok: true };
    const { data: created, error } = await supabaseAdmin.auth.admin.createUser({
      email: teamLoginAddress(FIRST_TEAM_ID), password: data.password, email_confirm: true,
    });
    // Existing identities are never reset or overwritten, including concurrent requests.
    if (error || !created.user) {
      console.warn('Team account provisioning failed', error?.code ?? 'no-user');
      if (error?.code === 'weak_password') {
        throw new Error('Password tim ditolak karena terlalu lemah. Pengelola perlu menyimpan password yang lebih kuat melalui formulir aman.');
      }
      return { ok: false };
    }
    const id = created.user.id;
    const steps = [
      await supabaseAdmin.from('profiles').upsert({ id, username: FIRST_TEAM_ID, display_name: 'Nempo Team' }),
      await supabaseAdmin.from('team_members').upsert({ user_id: id, active: true }),
      await supabaseAdmin.from('team_access_roles').upsert({ user_id: id, role: 'manager' }),
    ];
    const failed = steps.find((s) => s.error);
    if (failed) throw new Error('Akses tim belum tersedia. Silakan coba lagi.');
    return { ok: true };
  });
