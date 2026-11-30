# Aplikasi Real Count Pemilihan — CRUD Java Swing & JDBC MySQL

Repository ini berisi project UTS mata kuliah **Pemrograman Berorientasi Objek 2 (PBO 2)** yang mengimplementasikan operasi CRUD pada database MySQL menggunakan Java Swing (`JFrame`) dan JDBC di Apache NetBeans IDE.

## Identitas Mahasiswa
* **Nama:** Aditya Effendi
* **NPM:** 2410010479
* **Nama Project:** `tugas_2410010479`
* **Database:** `aplikasi_real_count`
* **Tabel Utama:** `pilihan`

## Ringkasan Materi Pertemuan 1–6
1. **Pertemuan 1 — Pengenalan Project & Struktur Aplikasi Java**
   * Pembuatan project Java di NetBeans IDE dan pengorganisasian package (`apkrealcount`).
   * Pemahaman alur kerja aplikasi desktop berbasis objek dan pemisahan logika akses data.
2. **Pertemuan 2 — Perancangan Database & Tabel di MySQL**
   * Perancangan database dan tabel sesuai patokan jurnal.
   * Konfigurasi struktur tabel `pilihan` pada database `aplikasi_real_count` (`pilihan_id`, `no_urut`, `nama_pilihan`, `jumlah_suara`).
3. **Pertemuan 3 — Koneksi Database Menggunakan JDBC**
   * Registrasi driver MySQL dan pembuatan koneksi menggunakan `DriverManager.getConnection(...)`.
   * Penanganan exception (`SQLException`) serta verifikasi status koneksi saat aplikasi dijalankan.
4. **Pertemuan 4 — Operasi Data Menggunakan `Statement` & `ResultSet`**
   * Eksekusi query SQL secara langsung menggunakan `Statement` (`executeQuery` dan `executeUpdate`).
   * Pembacaan hasil query menggunakan `ResultSet` serta pengecekan duplikasi primary key.
5. **Pertemuan 5 — Operasi Data Menggunakan `PreparedStatement` & Enkapsulasi Class `crud`**
   * Implementasi query berparameter (`?`) dengan `PreparedStatement` untuk keamanan dan kerapian query.
   * Penyusunan method pada class `crud` (`simpanPilihan`, `simpanPilihanPreparedStatement`, `simpanPilihanStatement`, `ubahPilihan`, `deletePilihan`, `tampilPilihan`, dan `duplikatKey`).
6. **Pertemuan 6 — Integrasi GUI Form (`JFrame`) & Pengujian CRUD**
   * Pembuatan antarmuka form `FromPilihan` menggunakan Java Swing (`JTextField`, `JButton`, `JLabel`, dan `JOptionPane`).
   * Menghubungkan aksi tombol pada `JFrame` dengan proses validasi primary key dan eksekusi operasi ke database MySQL.

## Struktur Struktur File Utama
* `src/apkrealcount/crud.java` — Class utilitas koneksi dan operasi CRUD ke tabel `pilihan`.
* `src/apkrealcount/FromPilihan.java` — Form GUI (`JFrame`) untuk input dan pengujian penyimpanan data ke database.
* `src/apkrealcount/apkrealcount.java` — Class utama / pengujian alur aplikasi.

## Cara Menjalankan Project
1. Nyalakan layanan **MySQL** (misalnya melalui XAMPP) dan pastikan database `aplikasi_real_count` serta tabel `pilihan` sudah dibuat sesuai rancangan jurnal.
2. Pastikan library **MySQL Connector/J** sudah ditambahkan ke bagian **Libraries** pada project NetBeans.
3. Buka project di **Apache NetBeans IDE**, sesuaikan kredensial koneksi (`user` dan `pass`) bila diperlukan, lalu jalankan project.
