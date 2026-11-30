-- banner beranda: kunci slide bawaan (dipakai src/lib/home-banner-sync.ts dan src/pages/home.tsx)
ALTER TABLE public.banners ADD COLUMN builtin_key text;
CREATE UNIQUE INDEX banners_builtin_key_key ON public.banners (builtin_key) WHERE builtin_key IS NOT NULL;

-- portofolio kegiatan: slug unik (dipakai restore-after-remix.sql)
CREATE UNIQUE INDEX portfolio_events_slug_key ON public.portfolio_events (slug);