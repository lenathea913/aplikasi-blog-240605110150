<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Artikel;
use App\Models\KategoriArtikel;

class PengunjungController extends Controller
{
    public function index(Request $request)
    {
        $kategori_id = $request->query('kategori');

        $query = Artikel::with(['penulis', 'kategori'])->orderBy('id', 'desc');
        if ($kategori_id) {
            $query->where('id_kategori', $kategori_id);
        }

        $artikels  = $query->take(5)->get();
        $kategoris = KategoriArtikel::withCount('artikel')->get();

        return view('pengunjung.index', compact('artikels', 'kategoris', 'kategori_id'));
    }

    public function detail($id)
    {
        $artikel = Artikel::with(['penulis', 'kategori'])->findOrFail($id);

        $artikelTerkait = Artikel::with('penulis')
            ->where('id_kategori', $artikel->id_kategori)
            ->where('id', '!=', $id)
            ->orderBy('id', 'desc')
            ->take(5)
            ->get();

        return view('pengunjung.detail', compact('artikel', 'artikelTerkait'));
    }
}