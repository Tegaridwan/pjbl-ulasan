<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Kategori;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AdminController extends Controller
{
    // 1. Menampilkan semua kategori
    public function indexKategori()
    {
        return response()->json([
            'status' => 'success',
            'data' => Kategori::all()
        ], 200);
    }

    // 2. Menambah kategori baru
    public function storeKategori(Request $request)
    {
        if (Auth::user()->role !== 'admin') {
            abort(403, 'Akses khusus Admin.');
        }

        $request->validate([
            'Nama_Kategori' => 'required|string|max:255',
            'Deskripsi_Kategori' => 'nullable|string',
            'jumlah_produk' => 'nullable|integer',
        ]);

        $kategori = Kategori::create($request->all());

        return response()->json([
            'status' => 'success',
            'message' => 'Kategori berhasil ditambahkan!',
            'data' => $kategori
        ], 201);
    }

    // 3. Memperbarui kategori
    public function updateKategori(Request $request, $id)
    {
        if (Auth::user()->role !== 'admin') {
            abort(403, 'Akses khusus Admin.');
        }

        $kategori = Kategori::find($id);
        if (!$kategori) {
            return response()->json(['message' => 'Kategori tidak ditemukan'], 404);
        }

        $validated = $request->validate([
            'Nama_Kategori' => 'required|string|max:255',
            'Deskripsi_Kategori' => 'nullable|string',
            'jumlah_produk' => 'nullable|integer',
        ]);

        $kategori->update($validated);

        return response()->json([
            'status' => 'success',
            'message' => 'Kategori berhasil diperbarui!',
            'data' => $kategori
        ], 200);
    }

    // 4. Menghapus kategori
    public function destroyKategori($id)
    {
        if (Auth::user()->role !== 'admin') {
            abort(403, 'Akses khusus Admin.');
        }

        $kategori = Kategori::find($id);
        if (!$kategori) {
            return response()->json(['message' => 'Kategori tidak ditemukan'], 404);
        }

        $kategori->delete();

        return response()->json([
            'status' => 'success',
            'message' => 'Kategori berhasil dihapus!'
        ], 200);
    }
}