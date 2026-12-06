# Desain: Website Marketing Mobooking (v1)

Tanggal: 2026-12-06
Repo: `mobooking-v2/website-mobooking` (folder lokal `/Users/mirwan/AI-Code/mobooking`)

## 1. Maksud dan alasan

Website lama mobooking.id sudah hilang. Pemilik ingin membuat ulang website marketing untuk produk aplikasi **Mobooking** — "bikin yang sama, tapi kita kembangkan". Website lama dipakai sebagai acuan awal untuk struktur, isi, dan gaya.

Mobooking adalah aplikasi "one stop solution" untuk **bisnis jasa & layanan** (salon, barbershop, cuci kendaraan, klinik, fasilitas olahraga, gedung serbaguna, dll.): antrean online/offline, kelola layanan & harga, operator, membership, laporan keuangan otomatis, monitoring real-time, produk toko. Tagline: "Booking Like a King" dan "Semua mudah, mudahkan semua!".

**Pengunjung sasaran:** pemilik usaha jasa (calon *merchant*). Bukan pelanggan akhir yang mau booking.
**Tujuan halaman:** meyakinkan pemilik usaha untuk bergabung jadi mitra / minta demo.

## 2. Acuan

Keduanya dicatat di memori project, dan wajib dibuka builder sebelum mengerjakan tampilan:

1. **Screenshot penuh desain lama:** `/Users/mirwan/Downloads/Website Mobooking.pdf` (1 halaman tinggi, 1366×6144 px).
2. **Versi yang pernah tayang (Wayback Machine, Nov 2024):** https://web.archive.org/web/20241118230605/http://mobooking.id/

Ringkasan perbedaan:
- PDF punya: hero "Aplikasi One Stop Solution Bisnis Jasa & Layanan Anda", strip kategori usaha, 4 pilar fitur, video "Mobooking Merchant", 9 kartu fitur, daftar keunggulan + 2 mockup HP, paket harga PRO vs FREE, FAQ, CTA "Gabung sekarang menjadi Merchant Mobooking!", footer.
- Arsip punya tambahan: 3 bagian manfaat (konversi pelanggan, laporan bisnis otomatis, pengembangan bisnis/kerja sama merchant), 3 fitur integrasi (antrean real-time, pengalaman pelanggan, dukungan bisnis & finansial), testimoni (Ken Barbershop, Escode Salon, Carwash 99), tombol "Jadwalkan Demo".

## 3. Sasaran, bukan sasaran, anti-sasaran

**Sasaran v1**
- Satu landing page di `/` yang menggabungkan bagian terbaik dari PDF dan arsip (urutan di §5).
- Gaya visual setia pada yang lama: biru royal, latar putih kebiruan, kartu putih berbayang lembut, sudut membulat, logo mahkota "MOBOOKING — BOOKING LIKE A KING". Dirapikan supaya terasa modern.
- Teks diperbaiki: tiap kartu fitur punya deskripsi sendiri (di PDF semuanya sama), FAQ berisi tanya-jawab sungguhan (di PDF masih lorem ipsum).
- Rapi di HP (mulai 360 px) sampai desktop; cepat dimuat; siap SEO dasar (title, description, Open Graph, `lang="id"`).

**Bukan sasaran v1 (nanti)**
- Halaman per jenis usaha (`/salon`, `/cuci-kendaraan`, …), halaman Kebijakan Privasi & Syarat Ketentuan, form Jadwalkan Demo (Supabase), blog, karier, halaman Team, booking pelanggan lewat web.
- **Semua tautan keluar dihilangkan dulu** (keputusan pemilik): tidak ada link Google Play, WhatsApp, media sosial, email (`mailto:`), telepon (`tel:`), atau link halaman footer (Careers, Blog, Terms, Privacy, dll.).

**Anti-sasaran**
- Tampilan yang tidak lagi terasa seperti Mobooking (warna/logo berbeda).
- Teks placeholder yang tidak ditandai lalu tayang seolah-olah fakta (harga, angka klaim, kontak, testimoni).

## 4. Pendekatan

Dipertimbangkan:
- **A. Bangun di project Next.js yang sudah ada** — ganti halaman starter Supabase dengan landing page; pakai Tailwind + komponen UI yang sudah ada. Masuk repo `website-mobooking`, mudah deploy ke Vercel (akun mobooking), dan nanti form/halaman tambahan tinggal ditambah.
- B. Situs statis terpisah (Astro) — lebih ringan, tapi harus bongkar project dan ganti teknologi.
- C. Website builder (Framer/Webflow) — bisa diedit tanpa kode, tapi di luar repo, berbayar, dan tidak bisa dibangun dari sini.

**Dipilih pemilik: A.**

## 5. Isi halaman (urutan)

1. **Header** (sticky): logo kiri; menu Fitur · Solusi · Harga · FAQ · Kontak (menggulir ke bagian di halaman yang sama); tombol *Jadwalkan Demo* (outline) dan *Gabung Mitra* (solid). Di HP: menu hamburger.
2. **Hero**: label "Semua Mudah, Mudahkan Semua!", judul besar tentang aplikasi one stop solution bisnis jasa & layanan, paragraf singkat, tombol *Gunakan Sekarang, Gratis!* + *Pelajari lebih lanjut* (gulir ke Fitur), mockup 2 HP di kanan.
3. **Strip kategori usaha**: Salon Kecantikan, Pangkas Rambut, Cuci Kendaraan, Acara & Promosi, Klinik Kesehatan, Gedung Serbaguna, Fasilitas Olahraga, Dan masih banyak lagi — ikon dalam lingkaran.
4. **Solusi / 4 pilar** ("Terintegrasi Dalam Satu Aplikasi"): Operasional & Keuangan, Pemasaran & Pelanggan, Real-Time Monitoring, Pengembangan Bisnis — dengan ilustrasi dashboard di sisi lain.
5. **3 manfaat utama** (dari arsip), selang-seling teks/visual: lebih banyak pelanggan lewat reservasi online real-time; laporan bisnis otomatis; kembangkan bisnis lewat kerja sama antar merchant.
6. **Video "Mobooking Merchant"**: embed YouTube `https://www.youtube.com/embed/H5mWbofh4zM` (dari pemilik, 2026-12-06), diputar langsung di halaman.
7. **Kartu fitur** ("Fitur Terbaik Untuk Usaha Anda"), 9 kartu: Tampil di Pencarian Maps, Antrian Online & Offline, Jenis Layanan & Harga, Beragam Metode Pembayaran, Membership, Kelola Operator, Laporan Keuangan Otomatis, Monitoring Real-Time, Produk Toko — masing-masing dengan deskripsi sendiri.
8. **Daftar keunggulan** ("Solusi Transformasi Digital Jasa & Layanan"): daftar centang (antri online tercatat, tidak perlu catat manual, jangkauan pelanggan baru, peran Owner & Operator, tampilan mudah) diapit 2 mockup HP, tombol *Mulai Sekarang Tanpa Biaya*.
9. **Testimoni** (dari arsip): 3 kartu — Ken Barbershop, Escode Salon, Carwash 99.
10. **Harga** ("Tawaran Terbaik Dari Kami"): 2 kartu, Merchant PRO dan Merchant FREE, daftar fitur centang/silang seperti di PDF.
11. **FAQ** ("Temukan jawaban di sini"): accordion ±6 pertanyaan.
12. **CTA akhir**: panel biru "Gabung sekarang menjadi Merchant Mobooking!" + tombol *Hubungi Sales* + mockup HP. Tanpa badge Google Play.
13. **Footer** (id `kontak`): logo + deskripsi + slogan; alamat Gedung BITC, Baros, Kota Cimahi; email dan nomor telepon sebagai **teks biasa** (bukan link). Tanpa kolom Navigation/Links dan ikon sosial.

**Perilaku tombol CTA di v1:** semua tombol tampil sebagai tombol, tapi belum mengarah ke halaman/layanan luar. Tombol yang wajar menggulir di dalam halaman (mis. *Pelajari lebih lanjut* → Fitur, *Gunakan Sekarang* / *Gabung Mitra* / *Mulai Sekarang* → Harga); sisanya (*Jadwalkan Demo*, *Hubungi Sales*) menggulir ke footer/kontak.

## 6. Konten: yang sudah pasti vs placeholder

Teks disusun ulang dari kedua acuan dalam Bahasa Indonesia, nada ramah dan meyakinkan. Semua isi disimpan di satu file data (mis. `lib/content.ts`) supaya mudah diganti.

Item berikut **belum dikonfirmasi** pemilik — tetap ditampilkan, tapi ditandai `// TODO: konfirmasi` di file konten dan dicatat di README:
- Harga paket (PDF: PRO Rp0/bulan selama promosi, FREE Rp0/bulan).
- Klaim angka (arsip: "tingkatkan 80% penjualan") — v1 tidak memakai angka ini; pakai kalimat tanpa angka.
- Kontak: arsip memakai info@mobooking.id, 0888 2397 865, 0851 5696 7339; PDF memakai hello@mobooking.id, 0811 223344. v1 memakai versi arsip (yang pernah tayang).
- Testimoni: nama usaha & orang dari arsip, dipakai apa adanya.
- Isi FAQ: ditulis builder dari pengetahuan fitur di atas.

## 7. Keputusan teknis

**Diputuskan pemilik**
- Next.js (project yang ada), deploy nanti ke Vercel akun mobooking.

**Keputusan Claude (bisa dikoreksi)**
- Visual berupa **komponen kode**, bukan gambar: mockup HP digambar dengan HTML/CSS (layar mini berisi daftar usaha, kartu status bisnis, laporan keuangan), ikon dari `lucide-react`, ilustrasi pilar dibuat sederhana dengan ikon + bentuk. Alasan: aset gambar lama hilang, dan potongan dari screenshot terlalu buram.
- Logo: wordmark "MOBOOKING" biru + mahkota kuning + "BOOKING LIKE A KING", dibuat sebagai SVG/komponen sampai ada file logo asli.
- Warna (dari Figma): biru `#3F69EB` sebagai primary, latar `#FCFDFF`, aksen kuning mahkota `#F2C94C`. Tokens dimasukkan ke `globals.css`/Tailwind menggantikan tema abu-abu starter.
- Font (dari Figma): Inter; judul Extra Bold (800).
- Hanya mode terang di v1 (desain lama terang). `ThemeSwitcher` tidak dipakai di halaman.
- `metadata` di `app/layout.tsx` disesuaikan (judul/deskripsi marketing Mobooking), `themeColor` jadi biru.
- Halaman starter dibersihkan: isi `app/page.tsx` diganti; komponen `tutorial/`, `hero.tsx`, `deploy-button.tsx`, `next-logo.tsx`, `supabase-logo.tsx` dihapus bila tidak dipakai. Route `app/auth/*`, `app/protected/*`, dan `proxy.ts` **dibiarkan** untuk sekarang (di luar cakupan), asal tidak menghalangi landing page tampil tanpa env Supabase.
- `InstallPrompt` dan `app/manifest.ts` (perubahan pemilik yang belum di-commit) tidak diubah.

**Git (keputusan Claude):** builder tidak commit dan tidak push selama mengerjakan ini. Pemilik sudah dua kali menunda commit. Perubahan pemilik yang belum di-commit (`layout.tsx`, `package.json`, file PWA) dibiarkan di tempatnya; edit landing page ditumpuk di atasnya. Commit/push hanya bila pemilik memintanya, memakai akun GitHub mobooking-v2.

## 8. Diserahkan ke builder
- Pembagian komponen dan nama file.
- Detail spacing, animasi ringan (mis. muncul saat scroll), dan isi mockup HP.
- Kata-kata akhir untuk deskripsi kartu fitur dan FAQ, dalam batas §6.
- Cara memeriksa (build lulus, lint, cek tampilan di 375 px dan desktop lewat preview `dev`).
