# Welcome to your Lovable project

This project was built with [Lovable](https://lovable.dev).

## Build with Lovable

Open your project in the [Lovable editor](https://lovable.dev) and keep building.

- **Ship faster**: describe what you want to build and Lovable handles the code.
- **Stay in sync**: connect the project to GitHub and every change made in Lovable is committed straight to your repository.
- **Full ownership**: this code is yours. Push to your repository and your changes sync back into Lovable, ready for your next prompt.

## Data web dan pemulihan remix

Kode web membawa salinan penawaran Elnusa yang disetujui, bukan hanya tampilan kosong:

- `database/team-worksheet-recovery.json`: harga dasar, paket hotel, dan pengali lembar kerja (markup 15%).
- `database/restore-team-worksheet.sql`: pemulihan eksplisit dari salinan yang sama, hanya mengisi data yang belum ada tanpa menimpa revisi baru.
- `src/lib/client-hotel-recovery.server.ts`: penawaran klien tiga hotel, tanpa harga internal, dipakai saat data paket belum tersedia.
- `src/lib/travel-plan-access.server.ts`: isi perjalanan, bonus merchandise Garut 1 paket per orang, DP 50%, dan pelunasan H-3 acara; tetap dibuka melalui kode akses.
- `database/restore-after-remix.sql`, `database/tour-travel-content.sql`, dan `database/team-base-prices-content.sql`: isi bawaan situs dari proses migrasi.

Total penawaran: Sabda Alam Rp276.005.750, Danau Dariza Rp317.275.858, dan Cahaya Villa Rp438.667.500. Penawaran baru yang tersimpan tetap diprioritaskan daripada salinan pemulihan.

Salinan ini ikut kode saat Git sync aktif. Ini bukan ekspor seluruh database: akun, password, secret, data pribadi, dan unggahan tambahan tidak ditanam ke repositori. Secrets harus tersedia di proyek tujuan; data lain dan berkas unggahan memerlukan pemindahan terpisah. Hubungkan atau periksa Git sync melalui Project settings → Git; perubahan tersimpan tidak otomatis memublikasikan situs.

## Development

Prefer working locally? You need Node.js and npm — [install with nvm](https://github.com/nvm-sh/nvm#installing-and-updating).

```sh
git clone <this-repository-url>
cd <repository-name>
npm i
npm run dev
```

## Built with

- TanStack Start
- TypeScript
- React
- Tailwind CSS
