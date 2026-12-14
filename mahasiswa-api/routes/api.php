<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\MahasiswaController;
use App\Http\Controllers\MataKuliahController;

Route::apiResource('mahasiswa', MahasiswaController::class);
Route::apiResource('matakuliah', MataKuliahController::class);