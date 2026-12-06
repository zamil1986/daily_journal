# Daily Journal Mahasiswa

Website daily journal sederhana berbasis HTML, Bootstrap 5, PHP, dan MariaDB/MySQL.

## Struktur Project

```
daily_journal/
├── index.html            # Halaman utama (tanggal & jam, scroll to top, light/dark theme)
├── login.php             # Halaman login
├── koneksi.php           # Koneksi PHP ke database
├── images/               # Gambar yang dipakai di halaman
├── db/init.sql           # Membuat tabel `user` + akun admin awal
├── docker/php/Dockerfile # Image PHP 8.3 + Apache + ekstensi mysqli
└── docker-compose.yml    # Menjalankan web (PHP) dan database (MariaDB)
```

Project ini bisa dijalankan dengan dua cara: **Docker** (disarankan) atau **XAMPP**. Pilih salah satu.

---

## Cara 1: Menggunakan Docker (disarankan)

### Prasyarat

- [Git](https://git-scm.com/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (sudah termasuk Docker Compose)

### Langkah

1. Clone repository lalu masuk ke folder project:

   ```bash
   git clone <url-repository> daily_journal
   ```

   ```bash
   cd daily_journal
   ```

2. Pastikan Docker Desktop sudah berjalan, lalu jalankan container:

   ```bash
   docker compose up -d --build
   ```

   Perintah ini akan:
   - membangun image PHP 8.3 + Apache dengan ekstensi `mysqli`,
   - menjalankan MariaDB 11.8 dengan database `webdailyjournal`,
   - menjalankan `db/init.sql` untuk membuat tabel `user` dan akun admin (hanya saat pertama kali).

3. Buka di browser:

   | Halaman          | URL                                |
   | ---------------- | ---------------------------------- |
   | Halaman utama    | http://localhost:8080/index.html   |
   | Login            | http://localhost:8080/login.php    |
   | Cek koneksi DB   | http://localhost:8080/koneksi.php  |

   Jika koneksi berhasil, `koneksi.php` menampilkan tulisan **Connected successfully**.

### Perintah Docker yang sering dipakai

Melihat status container:

```bash
docker compose ps
```

Melihat log (misalnya jika ada error):

```bash
docker compose logs -f
```

Menghentikan container (data database tetap tersimpan):

```bash
docker compose down
```

Mereset database dari awal (menghapus volume, lalu `init.sql` dijalankan ulang):

```bash
docker compose down -v
```

Masuk ke MariaDB lewat terminal:

```bash
docker exec -it dailyjournal-db mariadb -u root webdailyjournal
```

> Catatan: file project di-mount langsung ke container, jadi perubahan pada file `.php`/`.html` langsung terlihat cukup dengan me-refresh browser. Perubahan pada `db/init.sql` baru berlaku setelah `docker compose down -v` lalu `docker compose up -d`.

---

## Cara 2: Menggunakan XAMPP

### Prasyarat

- [XAMPP](https://www.apachefriends.org/) (Apache + MariaDB + PHP)

### Langkah

1. Salin/clone folder project ke dalam folder `htdocs` XAMPP:
   - Windows: `C:\xampp\htdocs\daily_journal`
   - macOS: `/Applications/XAMPP/htdocs/daily_journal`
2. Buka **XAMPP Control Panel**, lalu jalankan **Apache** dan **MySQL**.
3. Buka phpMyAdmin di http://localhost/phpmyadmin, lalu:
   1. Buat database baru bernama `webdailyjournal`.
   2. Pilih database tersebut, buka tab **Import**, pilih file `db/init.sql`, lalu klik **Import**.
      (Atau buka tab **SQL**, salin isi `db/init.sql`, lalu klik **Go**.)
4. Buka di browser:
   - Halaman utama: http://localhost/daily_journal/index.html
   - Login: http://localhost/daily_journal/login.php
   - Cek koneksi DB: http://localhost/daily_journal/koneksi.php

`koneksi.php` otomatis memakai host `localhost` jika tidak berjalan di Docker, dengan user `root` tanpa password (bawaan XAMPP). Jika MySQL di XAMPP Anda memakai password, ubah variabel `$password` di `koneksi.php`.

---

## Akun Login

| Username | Password |
| -------- | -------- |
| admin    | 123456   |

Akun ini juga tersimpan di tabel `user` (password dalam bentuk MD5). Untuk saat ini `login.php` masih mencocokkan username dan password dengan data dummy di dalam kode, belum mengambil dari database.

---

## Troubleshooting

- **Port 8080 atau 3306 sudah dipakai**
  Ubah bagian `ports` di `docker-compose.yml`, misalnya `"8081:80"` untuk web atau `"3307:3306"` untuk database. Jika XAMPP MySQL sedang berjalan, matikan dulu sebelum memakai Docker (atau sebaliknya), karena keduanya memakai port 3306.
- **`Connection failed` di `koneksi.php`**
  Pastikan container `db` sudah *healthy* (`docker compose ps`) atau MySQL di XAMPP sudah berjalan, dan database `webdailyjournal` sudah dibuat.
- **Tabel `user` tidak ada di Docker**
  `init.sql` hanya dijalankan saat volume database masih kosong. Jalankan `docker compose down -v` lalu `docker compose up -d` untuk membuat ulang.
- **`Class "mysqli" not found`**
  Pastikan image dibangun ulang dengan `docker compose up -d --build`. Di XAMPP, ekstensi `mysqli` sudah aktif secara bawaan.
