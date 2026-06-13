<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Blog Kami')</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }

        .navbar-blog {
            background-color: #2C3E50;
            padding: 14px 0;
        }
        .navbar-blog .brand-title {
            color: #fff;
            font-size: 18px;
            font-weight: 700;
            text-decoration: none;
        }
        .navbar-blog .brand-sub {
            color: #aaa;
            font-size: 11px;
        }
        .navbar-blog .nav-link {
            color: #ccc !important;
            font-size: 13px;
            margin-left: 16px;
        }
        .navbar-blog .nav-link:hover { color: #fff !important; }

        .main-wrapper { max-width: 960px; margin: 36px auto; padding: 0 16px; }

        /* Artikel card */
        .artikel-card { background: #fff; border-radius: 10px; margin-bottom: 28px; overflow: hidden; box-shadow: 0 1px 4px rgba(0,0,0,.07); }
        .artikel-card img.cover { width: 100%; height: 220px; object-fit: cover; }
        .artikel-card .body { padding: 20px 24px 24px; }
        .badge-kategori { background-color: #e8f5e9; color: #2e7d32; font-size: 11px; font-weight: 600; padding: 3px 10px; border-radius: 20px; display: inline-block; margin-bottom: 10px; }
        .artikel-card h2 { font-size: 20px; font-weight: 700; color: #212529; margin-bottom: 10px; }
        .meta { display: flex; align-items: center; gap: 10px; font-size: 12px; color: #888; margin-bottom: 12px; }
        .avatar { width: 28px; height: 28px; border-radius: 50%; object-fit: cover; background: #2e7d32; color: #fff; font-weight: 700; font-size: 13px; display: flex; align-items: center; justify-content: center; }
        .artikel-card p.excerpt { font-size: 13px; color: #555; line-height: 1.7; margin-bottom: 16px; }
        .btn-baca { background-color: #2e7d32; color: #fff; font-size: 13px; padding: 7px 18px; border-radius: 6px; text-decoration: none; display: inline-block; }
        .btn-baca:hover { background-color: #1b5e20; color: #fff; }

        /* Sidebar */
        .sidebar-card { background: #fff; border-radius: 10px; padding: 20px; box-shadow: 0 1px 4px rgba(0,0,0,.07); }
        .sidebar-card h6 { font-size: 14px; font-weight: 700; color: #333; margin-bottom: 14px; }
        .kategori-item { display: flex; justify-content: space-between; align-items: center; padding: 8px 12px; border-radius: 6px; font-size: 13px; color: #555; text-decoration: none; margin-bottom: 4px; }
        .kategori-item:hover { background-color: #f0f0f0; color: #333; }
        .kategori-item.active { background-color: #2e7d32; color: #fff; }
        .kategori-item .badge-count { background-color: rgba(255,255,255,.3); font-size: 11px; padding: 2px 8px; border-radius: 10px; }
        .kategori-item:not(.active) .badge-count { background-color: #e9ecef; color: #555; }

        footer { background-color: #2C3E50; color: #aaa; text-align: center; padding: 20px; font-size: 13px; margin-top: 48px; }
    </style>
</head>
<body>

<nav class="navbar-blog">
    <div class="container d-flex justify-content-between align-items-center">
        <a href="{{ route('pengunjung.index') }}" class="brand-title">
            Blog Kami
            <div class="brand-sub">Artikel terbaru seputar teknologi dan pemrograman</div>
        </a>
        <div class="d-flex">
            <a href="{{ route('pengunjung.index') }}" class="nav-link">Beranda</a>
            <a href="{{ route('pengunjung.index') }}" class="nav-link">Artikel</a>
            <a href="{{ route('pengunjung.index') }}" class="nav-link">Kategori</a>
            <a href="{{ route('pengunjung.index') }}" class="nav-link">Tentang</a>
        </div>
    </div>
</nav>

<div class="main-wrapper">
    @yield('content')
</div>

<footer>
    &copy; {{ date('Y') }} Blog Kami. Seluruh hak cipta dilindungi.
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>