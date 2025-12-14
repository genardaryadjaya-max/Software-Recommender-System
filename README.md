# Software Recommender System
## Sistem Rekomendasi Alat Produktivitas Digital Berbasis Gaya Kerja

Aplikasi web Decision Support System (DSS) yang memberikan rekomendasi aplikasi produktivitas digital berdasarkan preferensi dan gaya kerja pengguna menggunakan algoritma Content-Based Filtering.

## 🚀 Fitur

- **Kuesioner Interaktif**: Kuesioner gaya kerja dengan slider interaktif
- **Content-Based Filtering**: Algoritma pencocokan berbasis atribut aplikasi
- **Database Aplikasi**: Database lengkap dengan 7 aplikasi produktivitas populer
- **Rekomendasi Personal**: Hasil rekomendasi berdasarkan preferensi pengguna
- **Link Download Resmi**: Tautan langsung ke halaman download resmi
- **Dashboard Profesional**: UI modern dan responsif siap presentasi
- **Multi-Platform**: Dukungan PC, Mobile, atau keduanya

## 📋 Aplikasi yang Tersedia

1. **Trello** - Papan visual kanban untuk manajemen proyek
2. **Notion** - All-in-one workspace untuk notes dan project management
3. **Asana** - Platform manajemen proyek untuk tim
4. **Microsoft To Do** - Aplikasi sederhana untuk to-do list
5. **Google Calendar** - Kalender digital untuk jadwal
6. **Slack** - Platform komunikasi tim
7. **Todoist** - Task manager dengan fitur produktivitas canggih

## 🛠️ Teknologi

- **Backend**: PHP Native
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Database**: MySQL
- **Server**: XAMPP (Apache + MySQL)

## 📦 Instalasi

### Prerequisites
- XAMPP (PHP 7.4+ dan MySQL 5.7+)
- Web Browser modern

### Langkah Instalasi

1. **Clone atau Download Repository**
   ```bash
   git clone <repository-url>
   cd Software-Recommender-System
   ```

2. **Copy ke htdocs XAMPP**
   - Salin folder proyek ke `C:\xampp\htdocs\Software-Recommender-System`

3. **Import Database**
   - Buka phpMyAdmin: `http://localhost/phpmyadmin`
   - Buat database baru atau gunakan yang sudah ada
   - Import file `database.sql` ke database

4. **Konfigurasi Database**
   - Edit file `config/database.php` jika diperlukan
   - Default:
     - Host: `localhost`
     - User: `root`
     - Password: `` (kosong)
     - Database: `software_recommender`

5. **Akses Aplikasi**
   - Buka browser dan akses: `http://localhost/Software-Recommender-System`

## 📁 Struktur Proyek

```
Software-Recommender-System/
│
├── index.html              # Halaman utama dengan kuesioner
├── database.sql            # Skema database dan data awal
├── README.md               # Dokumentasi proyek
│
├── config/
│   └── database.php        # Konfigurasi koneksi database
│
├── api/
│   ├── get_applications.php    # API untuk mendapatkan daftar aplikasi
│   └── recommend.php           # API untuk mendapatkan rekomendasi
│
└── assets/
    ├── css/
    │   └── style.css       # Styling aplikasi
    └── js/
        └── app.js          # Logika frontend JavaScript
```

## 🎯 Cara Penggunaan

1. **Buka Aplikasi**
   - Akses `http://localhost/Software-Recommender-System` di browser

2. **Isi Kuesioner**
   - Pilih platform yang digunakan (PC/Mobile/Keduanya)
   - Atur slider untuk setiap preferensi:
     - Kolaborasi tim
     - Elemen visual
     - Kompleksitas fitur
     - Note-taking
     - Task management
     - Komunikasi

3. **Dapatkan Rekomendasi**
   - Klik tombol "Dapatkan Rekomendasi"
   - Sistem akan menganalisis preferensi Anda
   - Hasil rekomendasi ditampilkan dengan skor kecocokan (%)

4. **Download Aplikasi**
   - Klik tombol "Download Resmi" pada aplikasi yang direkomendasikan
   - Akan dibuka di tab baru menuju halaman download resmi

## 🔬 Algoritma Content-Based Filtering

Aplikasi menggunakan algoritma Content-Based Filtering yang disederhanakan:

1. **User Profile**: Preferensi pengguna dari kuesioner (0-1 scale)
2. **Item Profile**: Atribut aplikasi dengan bobot (0-1 scale)
3. **Similarity Score**: Perhitungan cosine similarity sederhana
   ```
   Score = Σ (User_Preference × App_Attribute_Weight) / Total_Weight
   ```
4. **Ranking**: Aplikasi diurutkan berdasarkan skor tertinggi

## 🎨 Fitur UI/UX

- **Design Modern**: Gradient background, card-based layout
- **Responsive**: Mobile-friendly design
- **Interactive Sliders**: Real-time value display
- **Smooth Animations**: Transitions dan hover effects
- **Professional Dashboard**: Siap untuk presentasi

## 📝 Atribut Aplikasi

Setiap aplikasi memiliki atribut dengan bobot:

- **collaborative**: Mendukung kerja tim
- **single-user**: Dirancang untuk individu
- **visual**: Elemen visual (board, diagram)
- **kompleks**: Fitur lengkap dan canggih
- **note-taking**: Fokus pada dokumentasi
- **task-management**: Manajemen tugas
- **communication**: Fitur komunikasi/chat

## 🔧 Konfigurasi

### Database Configuration
Edit `config/database.php`:
```php
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'software_recommender');
```

## 📄 Lisensi

Proyek ini dibuat untuk keperluan akademik dan pembelajaran.

## 👨‍💻 Developer

Dibuat dengan ❤️ menggunakan PHP Native, JavaScript, dan MySQL

## 🐛 Troubleshooting

**Database connection error:**
- Pastikan MySQL service berjalan di XAMPP
- Periksa kredensial database di `config/database.php`
- Pastikan database sudah di-import

**API tidak merespons:**
- Periksa path file API
- Pastikan mod_rewrite aktif (jika menggunakan .htaccess)
- Cek error log Apache

**Styling tidak muncul:**
- Periksa path file CSS/JS
- Pastikan struktur folder `assets/` benar
- Clear browser cache

## 📚 Referensi

- Decision Support System (DSS)
- Content-Based Filtering
- Recommender Systems
- PHP & MySQL Development

---

**Status**: ✅ Production Ready
**Version**: 1.0.0

