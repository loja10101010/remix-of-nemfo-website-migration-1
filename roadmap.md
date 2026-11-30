# Roadmap

- [x] Satukan penawaran terbaru, data lembar kerja, dan petunjuk pemulihan bersama kode untuk Git sync; periksa kesamaan salinan JSON/SQL tanpa menyertakan akun atau secret.

- [x] Turunkan markup menjadi 15%; selaraskan total tiga hotel, pembayaran, dan salinan pemulihan.

- [x] Sesuaikan keterangan halaman klien dengan harga dan fasilitas paket terbaru; hapus klaim paket lama yang tidak sesuai.

- [x] Hapus kata “final” pada halaman klien agar penawaran tampil profesional.

- [x] Tanam isi halaman klien dan pilihan hotel agar tetap terbuka setelah remix meskipun data/koneksi belum tersedia; pertahankan revisi baru yang sengaja disimpan.

- [ ] Pindahkan keterangan umum paket di atas pengali; personal + sharing menghitung pax; Sabda Alam tetap tersedia 16–18 Desember.
- [x] Pertahankan harga dan hitungan Sabda Alam sesuai kiriman; jangan ubah jumlah malam dari jadwal umum.

- [x] Tambahkan big bus non-legrest Rp4.750.000 per bus per hari, kebutuhan 3 bus, pengali hari dan total paket klien konsisten.

- [x] Ubah Harga Dasar menjadi Penyusunan Paket dan simpan nama paket serta total setelah mark up
- [x] Hubungkan paket tersimpan ke halaman klien dengan fasilitas lengkap, tanpa rincian harga internal
- [x] Sesuaikan pilihan MC dengan halaman klien: jumlah pria/wanita, harga per MC, dan total setelah mark up
- [x] Periksa ulang TL dihitung per orang per hari, bukan jumlah peserta
- [x] Kategori buatan sendiri langsung masuk tabel dan perhitungan otomatis sesuai satuan
- [x] Sertakan 15 harga dasar yang aman dalam berkas pemulihan proyek tanpa password atau data pribadi
- [x] Rapikan tampilan lembar kerja tim dan tabel harga di ponsel, tablet, dan desktop
- [x] Hapus menu kalkulator Tour & Travel di tim; pertahankan halaman perjalanan klien
- [ ] Pertahankan semua data dan file saat remix: memerlukan ekspor aman data beserta akun dari pemilik dan unduhan file penyimpanan; remix tidak menyalin isinya
- [x] Tambahkan pilihan opsi hiburan (Opsi 1–4 / centang manual) dan kolom Mark up (%) pada tabel Harga Dasar di lembar kerja tim
- [x] Tambahkan pilihan dekorasi (Dekorasi Simpel Rp 2.500.000 / Dekorasi Oke Rp 5.000.000 / Tanpa dekorasi) yang ikut menghitung total paket
- [x] Hitung TL (tour leader) per orang per hari di tabel Harga Dasar: jumlah TL × hari kerja × gaji per orang, bukan dikalikan jumlah pax
- [x] Masukkan daftar harga dasar kegiatan dari PDF ke lembar kerja tim secara rapi (harga kosong dibiarkan kosong dulu)
- [x] Ganti foto banner layanan utama dengan suasana alami sesuai layanan; pertahankan Kalamuda, Pasanggiri, dan Pasar Seni
- [x] Tambahkan Tour & Travel ke banner utama beranda; foto tampil di ponsel/komputer dan tombol membuka halaman perjalanan

- [x] Tambahkan Valen (Event) ke tim beranda dengan foto berbaju dan bergaya sama seperti anggota lain; diperiksa di ponsel dan komputer

Migrasi dari GitHub (yuhiiii1212/…nemfo-website-migration-5) ke proyek ini.

- [x] Kode, halaman, media, dan pengujian disalin dan berjalan
- [x] Pulihkan isi bawaan setelah remix tanpa menimpa data lain
- [x] 13 file media dipindahkan ke penyimpanan proyek ini
- [ ] Data lama (jika ada isi di luar bawaan): menunggu file ekspor CSV/JSON dari pemilik
- [x] Pulihkan akun tim `nempoteam` dengan password tetap dari formulir aman; login dan kalkulator diuji dengan akun tersebut
- [x] Jelaskan bahwa password tetap tidak perlu diganti; remix membutuhkan pemulihan akun dengan password yang sama
- [x] Terapkan 6 tour leader × Rp 250.000 per hari; pertahankan penawaran klien dan hitung selisih sebagai keuntungan; uji layar dengan akun uji
- [ ] Akun admin: menunggu pemilik mengaktifkan lewat "Aktifkan akun" di /admin (email di daftar admin)
- [ ] File unggahan lama (poster acara, dokumen tim, berkas lomba, foto yearbook): menunggu file dari pemilik
- [ ] Publikasi dan pemindahan domain

- [ ] Tambahkan cadangan otomatis harga dasar, paket tersimpan, dan pengali lembar kerja; unduh dan pulihkan lintas remix, dengan validasi dan akses pengelola.
- [x] Periksa dan pulihkan data perhitungan GitHub yang hilang di lembar kerja tanpa menimpa perubahan pengguna.
- [x] Masukkan 3 pilihan hotel sesuai lembar kerja ke halaman klien (kode Elnusa) supaya bisa direvisi nanti.
- [x] Pertahankan isi lengkap halaman klien Elnusa dan hanya ganti bagian kartu penawaran harga dengan 3 pilihan hotel dari lembar kerja.
- [x] Rapikan fasilitas pada kartu penawaran dan tampilkan penjelasan bonus tanpa mengubah harga atau bagian halaman lain.
- [x] Pulihkan 36 harga dan tiga paket hotel dari foto/revisi terakhir yang disetujui; salinan JSON/SQL ikut proyek, tersedia untuk pengelola, dan kartu klien diuji dengan kode 171819. Ini rekonstruksi, bukan cadangan database lama.
- [x] Periksa penyebab kartu klien kembali ke paket lama: data paket kosong setelah remix memicu penawaran bawaan.

## Migrasi ke proyek ini (30 Nov 2026)
- [x] Kode, halaman, gambar, dan tes disalin; build jalan
- [x] 13 foto/video diunggah ulang ke penyimpanan proyek ini (pointer bukan proyek lama lagi)
- [x] 24 tabel + 46 aturan akses + pemicu admin dipasang dari database/nempo-database.sql
- [x] 19 tabel ruang kerja tim dibangun ulang dari definisi tipe lama (portfolio_events, page_content, profiles, team_*, lomba_pendaftaran) + 4 fungsi ruang kerja: cadangan lembar kerja, pemulihan, dan buka paket klien
- [x] Isi bawaan restore-after-remix.sql masuk: 11 slide beranda, 7 mitra, 12 portofolio kegiatan, alias admin, catatan arsip media
- [x] Isi bawaan menyusul masuk: database/tour-travel-content.sql (teks halaman Tour & Travel) dan database/team-base-prices-content.sql (28 baris harga dasar, 25 sudah berisi harga, 14 baris hotel Sabda Alam)
- [x] Akun tim dibuat dan masuk ke Penyusunan Paket berhasil; akun admin masih memerlukan aktivasi dan verifikasi email pemilik.
- [x] Sesuaikan tes harga bus dengan keputusan pemilik: default 3 bus; 32 tes terkait lulus.
- [x] Verifikasi lembar kerja keuangan Nempo Tim setelah masuk: 28 baris harga tersedia, bus Rp42.750.000 untuk 3 bus × 3 hari.
- [x] Aktifkan akses tim dengan password baru tersimpan aman dan masuk email diaktifkan.
- [ ] Akses admin: pemilik perlu membuka /admin → Aktifkan akun lalu memverifikasi email.
- [x] Tambahkan bonus merchandise Garut 1 paket per orang pada seluruh pilihan hotel klien Elnusa tanpa mengubah harga; diperiksa di ponsel dan komputer.
- [x] Hapus bagian "Kebutuhan acara yang masih perlu dikonfirmasi" di halaman klien.
- [x] DP 50% dan pelunasan H-3 acara; tabel pembayaran di bawah memakai nama dan total kartu pilihan hotel di atas.
