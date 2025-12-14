# Panduan Instalasi Cepat

## Langkah-langkah Instalasi

### 1. Persiapan
- Pastikan XAMPP sudah terinstall dan berjalan
- Aktifkan Apache dan MySQL di XAMPP Control Panel

### 2. Setup Database
1. Buka browser dan akses: `http://localhost/phpmyadmin`
2. Klik tab "Import"
3. Pilih file `database.sql` dari folder proyek
4. Klik "Go" untuk mengimport
5. Database `software_recommender` akan dibuat otomatis

### 3. Konfigurasi (Opsional)
Jika kredensial database berbeda dari default, edit file:
```
config/database.php
```

Ubah nilai:
- `DB_USER` (default: 'root')
- `DB_PASS` (default: '')
- `DB_NAME` (default: 'software_recommender')

### 4. Akses Aplikasi
Buka browser dan akses:
```
http://localhost/Software-Recommender-System
```

## Verifikasi Instalasi

### Cek Database
1. Buka phpMyAdmin
2. Pastikan database `software_recommender` ada
3. Pastikan tabel berikut ada:
   - `applications`
   - `attributes`
   - `application_attributes`

### Cek API
Akses URL berikut untuk test API:
- `http://localhost/Software-Recommender-System/api/get_applications.php`
- Harus menampilkan JSON dengan daftar aplikasi

## Troubleshooting

### Error: Database connection failed
**Solusi:**
- Pastikan MySQL service berjalan
- Periksa kredensial di `config/database.php`
- Pastikan database sudah di-import

### Error: 404 Not Found
**Solusi:**
- Pastikan folder berada di `C:\xampp\htdocs\Software-Recommender-System`
- Periksa path URL di browser
- Pastikan Apache service berjalan

### API tidak merespons
**Solusi:**
- Periksa path file API
- Cek error log Apache di XAMPP
- Pastikan file PHP dapat diakses

### Styling tidak muncul
**Solusi:**
- Periksa path file CSS/JS di browser DevTools
- Pastikan struktur folder `assets/` benar
- Clear browser cache (Ctrl+F5)

## Testing

### Test Kuesioner
1. Isi semua field kuesioner
2. Klik "Dapatkan Rekomendasi"
3. Pastikan loading muncul
4. Pastikan hasil rekomendasi ditampilkan

### Test Rekomendasi
1. Coba berbagai kombinasi slider
2. Pastikan skor rekomendasi berubah
3. Pastikan aplikasi yang direkomendasikan sesuai preferensi

### Test Download Link
1. Klik tombol "Download Resmi"
2. Pastikan link membuka di tab baru
3. Pastikan link mengarah ke halaman download resmi

## Selesai! 🎉

Aplikasi siap digunakan dan siap untuk di-push ke GitHub!

