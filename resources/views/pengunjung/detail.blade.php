@extends('layouts.pengunjung')
@section('title', $artikel->judul . ' - Blog Kami')

@section('content')
<div class="row">
    {{-- Konten Artikel --}}
    <div class="col-md-8">
        {{-- Breadcrumb --}}
        <nav style="font-size:13px;margin-bottom:16px;">
            <a href="{{ route('pengunjung.index') }}" style="color:#2e7d32;text-decoration:none;">Beranda</a>
            <span class="mx-1" style="color:#999;">/</span>
            <a href="{{ route('pengunjung.index', ['kategori' => $artikel->id_kategori]) }}"
               style="color:#2e7d32;text-decoration:none;">
                {{ $artikel->kategori->nama_kategori }}
            </a>
            <span class="mx-1" style="color:#999;">/</span>
            <span style="color:#555;">{{ Str::limit($artikel->judul, 40) }}</span>
        </nav>

        <div class="artikel-card">
            <img src="{{ asset('storage/gambar/' . $artikel->gambar) }}"
                 alt="{{ $artikel->judul }}" class="cover">
            <div class="body">
                <span class="badge-kategori">{{ $artikel->kategori->nama_kategori }}</span>
                <h2>{{ $artikel->judul }}</h2>
                <div class="meta">
                    <div class="avatar">
                        {{ strtoupper(substr($artikel->penulis->nama_depan, 0, 1)) }}
                    </div>
                    <div>
                        <div style="font-weight:600;color:#333;font-size:13px;">
                            {{ $artikel->penulis->nama_depan }} {{ $artikel->penulis->nama_belakang }}
                        </div>
                        <div style="font-size:11px;color:#999;">{{ $artikel->hari_tanggal }}</div>
                    </div>
                </div>
                <div style="font-size:14px;color:#444;line-height:1.9;margin-top:16px;">
                    {!! nl2br(e($artikel->isi)) !!}
                </div>

                <div style="margin-top:28px;padding-top:20px;border-top:1px solid #f0f0f0;">
                    <a href="{{ route('pengunjung.index') }}"
                       style="font-size:13px;color:#2e7d32;text-decoration:none;">
                        &larr; Kembali ke Beranda
                    </a>
                </div>
            </div>
        </div>
    </div>

    {{-- Sidebar Artikel Terkait --}}
    <div class="col-md-4">
        <div class="sidebar-card">
            <h6>Artikel Terkait</h6>
            @forelse($artikelTerkait as $terkait)
            <a href="{{ route('pengunjung.detail', $terkait->id) }}"
               style="display:flex;gap:12px;align-items:flex-start;margin-bottom:16px;text-decoration:none;">
                <img src="{{ asset('storage/gambar/' . $terkait->gambar) }}"
                     style="width:64px;height:48px;object-fit:cover;border-radius:6px;flex-shrink:0;">
                <div>
                    <div style="font-size:13px;font-weight:600;color:#333;line-height:1.4;">
                        {{ Str::limit($terkait->judul, 50) }}
                    </div>
                    <div style="font-size:11px;color:#999;margin-top:4px;">
                        {{ $terkait->hari_tanggal }}
                    </div>
                </div>
            </a>
            @empty
            <p style="font-size:13px;color:#999;font-style:italic;">
                Tidak ada artikel terkait.
            </p>
            @endforelse
        </div>
    </div>
</div>
@endsection