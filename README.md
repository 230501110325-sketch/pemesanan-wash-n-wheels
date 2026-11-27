# Wash N' Wheels

Web pemesanan cuci motor, servis, dan menu Wash & Chill Café. Situs statis (satu file `index.html`) + database Supabase.

## 1. Siapkan database (Supabase)
1. Buat akun dan project baru di https://supabase.com
2. Buka **SQL Editor**, tempel isi `supabase.sql`, klik **Run**.
3. Buka **Authentication > Users > Add user**, buat akun admin (email + password). Centang auto confirm.
4. Buka **Project Settings > API**, salin **Project URL** dan **anon public key**.
5. Buka **Authentication > Sign In / Providers**, matikan **Allow new users to sign up** supaya orang lain tidak bisa mendaftar jadi admin.

## 2. Isi konfigurasi
Di `index.html`, cari dua baris ini dan ganti nilainya:
```js
const SUPABASE_URL='ISI_SUPABASE_URL';
const SUPABASE_ANON_KEY='ISI_SUPABASE_ANON_KEY';
```
Anon key memang boleh publik. Yang melindungi data adalah aturan RLS di `supabase.sql`. Jangan pernah memasukkan `service_role` key.

## 3. Deploy di GitHub Pages
1. Buat repository baru di GitHub (misal `wash-n-wheels`).
2. Unggah semua file di folder ini (`index.html`, `supabase.sql`, `README.md`, `.nojekyll`).
3. Buka **Settings > Pages**, pilih **Deploy from a branch**, branch `main`, folder `/ (root)`, Save.
4. Tunggu 1-2 menit. Alamat: `https://USERNAME.github.io/wash-n-wheels/`

## 4. Domain sendiri (opsional)
1. Di **Settings > Pages > Custom domain**, isi domain Anda, Save.
2. Di DNS registrar, buat record:
   - domain utama: 4 record `A` ke `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   - `www`: record `CNAME` ke `USERNAME.github.io`
3. Centang **Enforce HTTPS** setelah aktif.

## Melihat data pesanan (owner)
Buka `https://alamat-anda/#admin`, tab **Data** akan muncul di menu bawah. Login dengan akun admin dari langkah 1. Anda bisa melihat ringkasan, tabel pesanan, dan mengunduh CSV. Data lengkap juga bisa dilihat di Supabase > Table Editor.
