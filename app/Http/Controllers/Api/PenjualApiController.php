<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Schema;
use App\Models\penjual;

class PenjualApiController extends Controller
{
    // logika untuk menampilkan semua penjual
    public function index()
    {
       
        $penjual = penjual::with(['ulasan.respon'])->get();

        return response()->json([
            'message' => 'List of sellers retrieved successfully',
            'data' => $penjual
        ], 200);
    }

    // logika untuk menampilkan detail penjual berdasarkan ID
    public function show($id)
    {
        
        $penjual = penjual::with(['ulasan.respon'])->find($id);

        if (!$penjual) {
            return response()->json([
                'message' => 'Seller not found',
                'data' => null
            ], 404);
        }

        return response()->json([
            'message' => 'Seller retrieved successfully',
            'data' => $penjual
        ], 200);
    }

    // logika untuk menampilkan detail penjual berdasarkan ID user yang sedang login
    public function myStore(Request $request)
    {
        
        $userId = $request->user()->id;

        $penjual = penjual::with(['ulasan.respon'])->find($userId);
    
        if (!$penjual) {
            return response()->json([
                'message' => 'Profil toko belum dibuat',
                'data'    => null
            ], 404);
        }

        return response()->json([
            'message' => 'Data toko penjual berhasil dimuat',
            'data'    => $penjual
        ], 200);
    }

    // logika untuk menampilkan semua ulasan penjual berdasarkan ID user yang sedang login
    public function myUlasan(Request $request)
    {
    
        $userId = $request->user()->id;
        $penjual = penjual::with('ulasan.respon')->find($userId);

        if (!$penjual) {
            return response()->json([
                'message' => 'Data penjual tidak ditemukan',
                'data'    => null
            ], 404);
        }

        return response()->json([
            'message' => 'Data ulasan penjual berhasil dimuat',
            'data'    => $penjual->ulasan
        ], 200);
    }

    // logika untuk menyimpan atau memperbarui data penjual
    public function store(Request $request)
    {
        // Validasi input
        $request->validate([
            'Id_Kategori' => 'nullable|integer|exists:kategoris,Id_Kategori',
            'Nama_Penjual' => 'required|string|max:255',
            'Deskripsi' => 'nullable|string',
            'Alamat_Penjual' => 'required|string|max:255',
            'No_Telp_Penjual' => 'required|string|max:15',
        ]);

        
        $userId = $request->user()->id;

        $data = [
            'Nama_Penjual' => $request->Nama_Penjual,
            'Deskripsi' => $request->Deskripsi ?? '',
            'Alamat_Penjual' => $request->Alamat_Penjual,
            'No_Telp_Penjual' => $request->No_Telp_Penjual,
        ];

        if (Schema::hasColumn('penjual', 'Id_Kategori')) {
            $data['Id_Kategori'] = $request->Id_Kategori;
        }

        if (Schema::hasColumn('penjual', 'Id_User')) {
            $data['Id_User'] = $userId;
        }

        // Simpan data penjual ke database
        penjual::updateOrCreate(
            ['Id_Penjual' => $userId],
            $data
        );

        $penjual = penjual::find($userId);

        return response()->json([
            'message' => 'Toko berhasil disimpan!',
            'data'    => $penjual
        ], 200);
    }
}
