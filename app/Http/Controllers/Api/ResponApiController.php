<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Respon;
use App\Models\Ulasan; 

class ResponApiController extends Controller
{
    // Balas ulasan
    public function store(Request $request)
    {
        $validatedData = $request->validate([
            'Id_Respon' => 'required|exists:ulasan,Id_Ulasan|unique:respon,Id_Respon',
            'Respon' => 'required|string',
        ]);

        $ulasan = Ulasan::findOrFail($validatedData['Id_Respon']);
        
        if ($ulasan->Id_Penjual !== $request->user()->id) {
            return response()->json(['message' => 'Anda tidak memiliki izin untuk membalas ulasan ini.'], 403);
        }

        $respon = Respon::create($validatedData);

        return response()->json(['message' => 'Respon berhasil disimpan.', 'respon' => $respon], 201);
    }

}