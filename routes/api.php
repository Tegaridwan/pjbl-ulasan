<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\PenjualApiController;
use App\Http\Controllers\Api\UlasanApiController;
use App\Http\Controllers\Api\ResponApiController;
use App\Http\Controllers\Api\AdminController;
use App\Http\Controllers\LaporanController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
*/

// ==========================================
// 1. ROUTE PUBLIK (Bisa diakses tanpa login)
// ==========================================
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/user', function (Request $request) {
        return $request->user();
    });
    
    Route::post('/logout', [AuthController::class, 'logout']);

    // Cek sesi & role user aktif (untuk kebutuhan frontend)
    Route::get('/user/check', [AuthController::class, 'checkAuthAndRole']);

    // Kelola data penjual
    Route::get('/penjual-saya', [PenjualApiController::class, 'myStore']);
    Route::post('/simpan-penjual', [PenjualApiController::class, 'store']);

    // Kelola data ulasan penjual
    Route::get('/penjual/ulasan', [PenjualApiController::class, 'myUlasan']);
    Route::get('/penjual/ulasan/export', [LaporanController::class, 'exportExcel']);

    // Kelola respon ulasan
    Route::post('/respon', [ResponApiController::class, 'store']);
});

// Data Penjual & Ulasan (Publik)
Route::get('/penjual', [PenjualApiController::class, 'index']); // Daftar penjual
Route::get('/ulasan', [UlasanApiController::class, 'index']); // Daftar ulasan
Route::get('/penjual/{id}', [PenjualApiController::class, 'show']); // Detail penjual
Route::post('/ulasan', [UlasanApiController::class, 'store']); // Tambah ulasan baru
Route::get('/ulasan/penjual/{id}', [UlasanApiController::class, 'byPenjual']); // Daftar ulasan per penjual
Route::get('/ulasan/{id}', [UlasanApiController::class, 'show'])->whereNumber('id');

// ---> KATEGORI PUBLIK (Siapa saja bisa melihat daftar kategori)
Route::get('/kategori', [AdminController::class, 'indexKategori']);


// ==========================================
// 2. ROUTE TERAUTENTIKASI (Wajib Login / Sanctum)
// ==========================================



// ==========================================
// 3. ROUTE KHUSUS ADMIN (Sanctum + Admin Middleware)
// ==========================================
Route::middleware('auth:sanctum')->prefix('admin')->group(function () {
    Route::post('/kategori', [AdminController::class, 'storeKategori']); // Tambah kategori baru
    Route::put('/kategori/{id}', [AdminController::class, 'updateKategori']); // Update kategori
    Route::delete('/kategori/{id}', [AdminController::class, 'destroyKategori']); // Hapus kategori
});