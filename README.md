<p align="center"><a href="https://laravel.com" target="_blank"><img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo"></a></p>

<p align="center">
<a href="https://github.com/laravel/framework/actions"><img src="https://github.com/laravel/framework/workflows/tests/badge.svg" alt="Build Status"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/dt/laravel/framework" alt="Total Downloads"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/v/laravel/framework" alt="Latest Stable Version"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/l/laravel/framework" alt="License"></a>
</p>

# Aplikasi Blog - 240605110150

## Deskripsi

Sistem Manajemen Blog (CMS) berbasis Laravel yang memiliki fitur
pengelolaan artikel, penulis, dan kategori artikel, serta halaman
publik untuk pengunjung.

## Akun Admin

- Username: `nnayr`
- Password: `nnayr1234`

## Cara Menjalankan Aplikasi

1. Clone repositori ini
   git clone https://github.com/hafizfiqul/aplikasi-blog-240605110153.git

2. Masuk ke folder proyek
   cd aplikasi-blog-240605110153-main

3. Install dependencies
   composer install

4. Salin file .env
   cp .env.example .env

5. Generate app key
   php artisan key:generate

6. Sesuaikan konfigurasi database di file .env
   DB_DATABASE=db_blog_240605110153
   DB_USERNAME=root
   DB_PASSWORD=

7. Jalankan migrasi dan seeder untuk membuat tabel sekaligus akun admin
   php artisan migrate --seed

8. Buat symbolic link storage
   php artisan storage:link

9. Jalankan server
   php artisan serve

10. Akses di browser
    http://localhost:8000

## Video Demonstrasi

https://youtu.be/akL3aGJJOWo?si=xzuJp61sUCpqETCR
