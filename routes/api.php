<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\PenjualApiController;
use App\Http\Controllers\Api\UlasanApiController;
use App\Http\Controllers\Api\ResponApiController;
use App\Http\Controllers\Api\AdminController;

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

// Data Penjual & Ulasan (Publik)
Route::get('/penjual', [PenjualApiController::class, 'index']);
Route::get('/penjual/{id}', [PenjualApiController::class, 'show']);
Route::get('/ulasan', [UlasanApiController::class, 'index']);   
Route::post('/ulasan', [UlasanApiController::class, 'store']);
Route::get('/ulasan/penjual/{id}', [UlasanApiController::class, 'byPenjual']);

// ---> KATEGORI PUBLIK (Siapa saja bisa melihat daftar kategori)
Route::get('/kategori', [AdminController::class, 'indexKategori']);


// ==========================================
// 2. ROUTE TERAUTENTIKASI (Wajib Login / Sanctum)
// ==========================================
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

    // Kelola respon ulasan
    Route::post('/respon', [ResponApiController::class, 'store']);
    Route::put('/respon/{id}', [ResponApiController::class, 'update']);
    Route::delete('/respon/{id}', [ResponApiController::class, 'destroy']);
});


// ==========================================
// 3. ROUTE KHUSUS ADMIN (Sanctum + Admin Middleware)
// ==========================================
Route::middleware('auth:sanctum')->prefix('admin')->group(function () {
    // ---> DIPERBAIKI: Hapus kata 'admin/' karena sudah di-handle oleh prefix('admin')
    Route::post('/kategori', [AdminController::class, 'storeKategori']);
    Route::put('/kategori/{id}', [AdminController::class, 'updateKategori']);
    Route::delete('/kategori/{id}', [AdminController::class, 'destroyKategori']);
});