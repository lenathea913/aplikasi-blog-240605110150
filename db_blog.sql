-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Waktu pembuatan: 13 Jun 2026 pada 18.29
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_blog`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `artikel`
--

CREATE TABLE `artikel` (
  `id` int(11) NOT NULL,
  `id_penulis` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL,
  `gambar` varchar(255) NOT NULL,
  `hari_tanggal` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `artikel`
--

INSERT INTO `artikel` (`id`, `id_penulis`, `id_kategori`, `judul`, `isi`, `gambar`, `hari_tanggal`) VALUES
(4, 7, 5, 'Pengenalan Framework Laravel untuk Pemula', 'Laravel adalah framework PHP open source yang dirancang untuk memudahkan \r\npengembangan aplikasi web modern. Framework ini pertama kali dirilis oleh \r\nTaylor Otwell pada tahun 2011 dan sejak saat itu berkembang menjadi salah \r\nsatu framework PHP paling populer di dunia.\r\n\r\nSalah satu keunggulan utama Laravel adalah arsitektur MVC atau Model View \r\nController yang memisahkan logika bisnis, tampilan, dan pengelolaan data \r\nsecara terstruktur. Dengan pendekatan ini, kode aplikasi menjadi lebih mudah \r\ndibaca, dipelihara, dan dikembangkan.\r\n\r\nLaravel menyediakan berbagai fitur bawaan seperti Eloquent ORM, Blade Template \r\nEngine, Middleware, Authentication, Validation, hingga Artisan CLI. Fitur-fitur \r\ntersebut membantu pengembang membangun aplikasi secara lebih cepat dan efisien.\r\n\r\nDengan ekosistem yang kaya serta komunitas yang besar, Laravel menjadi pilihan \r\nutama bagi pengembang yang ingin membangun aplikasi web yang aman, skalabel, \r\ndan mudah dikembangkan dalam jangka panjang.', '6a2c2ea7ac7dc.png', 'Jumat, 12 Juni 2026 | 23:07'),
(5, 7, 5, 'Memahami Konsep MVC dalam Pengembangan Web', 'MVC merupakan pola arsitektur perangkat lunak yang memisahkan model, view, dan \r\ncontroller sehingga kode menjadi lebih rapi, mudah dipelihara, dan mudah \r\ndikembangkan.\r\n\r\nModel bertugas mengelola data dan logika bisnis aplikasi. Model berkomunikasi \r\nlangsung dengan database untuk mengambil, menyimpan, dan memperbarui data sesuai \r\nkebutuhan aplikasi.\r\n\r\nView bertugas menampilkan data kepada pengguna dalam bentuk antarmuka yang \r\nmudah dipahami. View tidak boleh mengandung logika bisnis, melainkan hanya \r\nmenampilkan data yang dikirimkan oleh Controller.\r\n\r\nController bertugas menjadi perantara antara Model dan View. Controller menerima \r\ninput dari pengguna, memprosesnya melalui Model, lalu mengirimkan hasilnya ke \r\nView untuk ditampilkan.\r\n\r\nDengan memahami konsep MVC, pengembang dapat membangun aplikasi yang lebih \r\nterstruktur dan mudah dikelola meskipun ukurannya semakin besar.', '6a2c2edcc63ca.jpeg', 'Jumat, 12 Juni 2026 | 23:07'),
(6, 7, 5, 'Eloquent ORM dan Relasi Antar Tabel di Laravel', 'Eloquent ORM memungkinkan pengembang melakukan interaksi dengan database \r\nmenggunakan sintaks yang sederhana dan elegan tanpa harus menulis query SQL \r\nyang kompleks.\r\n\r\nSetiap tabel database direpresentasikan oleh sebuah kelas Model. Dengan Model, \r\noperasi seperti mengambil data, menyimpan data baru, memperbarui, dan menghapus \r\ndata dapat dilakukan hanya dengan beberapa baris kode PHP yang mudah dibaca.\r\n\r\nEloquent juga menyediakan fitur Relationship untuk mendefinisikan relasi antar \r\ntabel. Relasi hasMany digunakan ketika satu data memiliki banyak data di tabel \r\nlain. Relasi belongsTo digunakan ketika satu data merujuk ke satu data di tabel \r\nlain.\r\n\r\nDengan eager loading menggunakan method with(), Laravel mengambil data relasi \r\nsekaligus dalam satu query tambahan sehingga lebih efisien dan terhindar dari \r\nmasalah N+1 query yang dapat memperlambat aplikasi.', '6a2c2f2141251.jpeg', 'Jumat, 12 Juni 2026 | 23:09'),
(7, 7, 1, 'Cara Mudah Belajar HTML dan CSS untuk Pemula', 'HTML atau HyperText Markup Language adalah bahasa dasar yang digunakan untuk \r\nmembuat struktur halaman web. Setiap elemen di halaman web seperti judul, \r\nparagraf, gambar, dan tautan didefinisikan menggunakan tag HTML.\r\n\r\nLangkah pertama belajar HTML adalah memahami struktur dasar dokumen HTML yang \r\nterdiri dari tag html, head, dan body. Tag head berisi informasi tentang halaman \r\nseperti judul dan link ke file CSS. Tag body berisi konten yang ditampilkan di \r\nbrowser.\r\n\r\nCSS atau Cascading Style Sheets digunakan untuk mengatur tampilan elemen HTML. \r\nDengan CSS, pengembang dapat mengubah warna, ukuran font, jarak antar elemen, \r\ndan banyak aspek visual lainnya.\r\n\r\nUntuk memulai belajar, cukup gunakan teks editor sederhana seperti Notepad atau \r\nVS Code dan browser untuk melihat hasilnya. Praktik langsung adalah cara terbaik \r\nuntuk menguasai HTML dan CSS dengan cepat.', '6a2c2f58840a7.png', 'Jumat, 12 Juni 2026 | 23:10'),
(8, 7, 1, 'Mengenal Git dan GitHub untuk Developer Pemula', 'Git adalah sistem version control terdistribusi yang memungkinkan developer \r\nmelacak setiap perubahan yang terjadi pada kode program. Dengan Git, developer \r\ndapat bekerja secara kolaboratif tanpa khawatir perubahan satu orang akan \r\nmenimpa pekerjaan orang lain.\r\n\r\nGitHub adalah platform berbasis web yang menyediakan layanan hosting untuk \r\nrepositori Git. Selain sebagai tempat menyimpan kode, GitHub juga menyediakan \r\nfitur kolaborasi seperti pull request, issue tracking, dan code review.\r\n\r\nPerintah dasar Git yang wajib dikuasai adalah git init untuk membuat repositori \r\nbaru, git add untuk menambahkan file ke staging area, git commit untuk menyimpan \r\nperubahan, dan git push untuk mengunggah perubahan ke repositori remote.\r\n\r\nDengan memahami Git dan GitHub, developer dapat bekerja lebih terorganisir, \r\nmudah berkolaborasi dengan tim, dan memiliki backup kode yang aman di cloud.', '6a2c2f8bbf961.png', 'Jumat, 12 Juni 2026 | 23:10'),
(9, 7, 7, 'Tips produktivitas untuk developer', 'Menjadi developer yang produktif bukan hanya soal menulis kode dengan cepat, \r\ntetapi juga soal mengelola waktu dan energi dengan bijak agar hasil kerja \r\ntetap berkualitas.\r\n\r\nPertama, gunakan teknik Pomodoro yaitu bekerja fokus selama 25 menit lalu \r\nistirahat 5 menit. Teknik ini terbukti meningkatkan fokus dan mengurangi \r\nkelelahan mental saat mengerjakan tugas yang membutuhkan konsentrasi tinggi.\r\n\r\nKedua, pelajari shortcut keyboard dari tools yang sering digunakan. Shortcut \r\nkeyboard dapat menghemat waktu yang signifikan karena tangan tidak perlu \r\nberpindah dari keyboard ke mouse terlalu sering.\r\n\r\nKetiga, tulis kode yang bersih dan mudah dibaca. Kode yang bersih menghemat \r\nwaktu saat melakukan debugging dan memudahkan kolaborasi dengan developer lain.\r\n\r\nKeempat, manfaatkan version control seperti Git untuk melacak perubahan kode. \r\nDengan Git, kamu dapat kembali ke versi sebelumnya jika terjadi kesalahan.\r\n\r\nKelima, jangan lupa beristirahat yang cukup. Otak yang segar menghasilkan \r\nsolusi yang lebih kreatif dibandingkan otak yang kelelahan.', '6a2d80aa8c49f.jpeg', 'Sabtu, 13 Juni 2026 | 23:09');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori_artikel`
--

CREATE TABLE `kategori_artikel` (
  `id` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategori_artikel`
--

INSERT INTO `kategori_artikel` (`id`, `nama_kategori`, `keterangan`) VALUES
(1, 'Tutorial', 'Artikel panduan langkah demi langkah'),
(2, 'data Structure', 'Artikel seputar Struktur data'),
(5, 'Pemrograman', 'Artikel seputar dunia pemrograman dan pengembangan software'),
(6, 'Teknologi', 'Artikel tentang perkembangan teknologi terkini'),
(7, 'Tips & trick', 'Tips dan trivk untuk kegiatan baru');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penulis`
--

CREATE TABLE `penulis` (
  `id` int(11) NOT NULL,
  `nama_depan` varchar(100) NOT NULL,
  `nama_belakang` varchar(100) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `foto` varchar(255) NOT NULL DEFAULT 'default.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penulis`
--

INSERT INTO `penulis` (`id`, `nama_depan`, `nama_belakang`, `user_name`, `password`, `foto`) VALUES
(7, 'Nayr', 'Joseph', 'nnayr', '$2y$12$gl/FzJIfxEfvCnJzK5P9E.9753EdPuIC6CSyZLiAfnhbaANL01l3O', '1781044233_WhatsApp Image 2026-03-26 at 18.43.00.jpeg'),
(8, 'Ahmad', 'Basuki', 'ahmadbas', '$2y$12$J7rzO49v8doQ0gpbpwaPFOd2.KNTsfMcHgZUo5p2mYkUP9atgeiZu', '1781280257_Screenshot 2025-08-10 174229.png');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `artikel`
--
ALTER TABLE `artikel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_artikel_penulis` (`id_penulis`),
  ADD KEY `fk_artikel_kategori` (`id_kategori`);

--
-- Indeks untuk tabel `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_nama_kategori` (`nama_kategori`);

--
-- Indeks untuk tabel `penulis`
--
ALTER TABLE `penulis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_name` (`user_name`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `artikel`
--
ALTER TABLE `artikel`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `penulis`
--
ALTER TABLE `penulis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `artikel`
--
ALTER TABLE `artikel`
  ADD CONSTRAINT `fk_artikel_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_artikel` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_artikel_penulis` FOREIGN KEY (`id_penulis`) REFERENCES `penulis` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
