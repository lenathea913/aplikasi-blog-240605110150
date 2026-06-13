@extends('layouts.pengunjung')
@section('title', 'Beranda - Blog Kami')

@section('content')
<div class="row">
    {{-- Kolom Artikel --}}
    <div class="col-md-8">
        @forelse($artikels as $item)
        <div class="artikel-card">
            <img src="{{ asset('storage/gambar/' . $item->gambar) }}"
                 alt="{{ $item->judul }}" class="cover">
            <div class="body">
                <span class="badge-kategori">{{ $item->kategori->nama_kategori }}</span>
                <h2>{{ $item->judul }}</h2>
                <div class="meta">
                    <div class="avatar">{{ strtoupper(substr($item->penulis->nama_depan, 0, 1)) }}</div>
                    <span>{{ $item->penulis->nama_depan }} {{ $item->penulis->nama_belakang }}</span>
                    <span>&bull;</span>
                    <span>{{ $item->hari_tanggal }}</span>
                </div>
                <p class="excerpt">{{ Str::limit(strip_tags($item->isi), 180) }}</p>
                <a href="{{ route('pengunjung.detail', $item->id) }}" class="btn-baca">
                    Baca Selengkapnya &rarr;
                </a>
            </div>
        </div>
        @empty
        <div class="artikel-card">
            <div class="body text-center" style="color:#999;font-style:italic;">
                Belum ada artikel tersedia.
            </div>
        </div>
        @endforelse
    </div>

    {{-- Kolom Sidebar --}}
    <div class="col-md-4">
        <div class="sidebar-card">
            <h6>Kategori Artikel</h6>
            <a href="{{ route('pengunjung.index') }}"
               class="kategori-item {{ !$kategori_id ? 'active' : '' }}">
                Semua Artikel
                <span class="badge-count">{{ $kategoris->sum('artikel_count') }}</span>
            </a>
            @foreach($kategoris as $kat)
            <a href="{{ route('pengunjung.index', ['kategori' => $kat->id]) }}"
               class="kategori-item {{ $kategori_id == $kat->id ? 'active' : '' }}">
                {{ $kat->nama_kategori }}
                <span class="badge-count">{{ $kat->artikel_count }}</span>
            </a>
            @endforeach
        </div>
    </div>
</div>
@endsection