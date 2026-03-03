<?php

use Illuminate\Support\Facades\Route;
use App\Models\SuratMasuk;
use App\Models\Instansi;
Route::get('/', function () {
    // Mengambil 5 jadwal kegiatan terdekat mulai dari hari ini
    $kegiatan = SuratMasuk::query()
        ->whereNotNull('tgl_kegiatan')
        ->whereDate('tgl_kegiatan', '>=', now())
        ->orderBy('tgl_kegiatan', 'asc')
        ->take(10)
        ->get();

    $instansi = Instansi::first();

    // 3. Kirim kedua variabel tersebut ke view
    return view('welcome', compact('kegiatan', 'instansi'));
});
Route::get('/cetak-spt/{id}', function ($id) {
    // Ambil data surat tugas beserta relasi pegawainya
    $spt = \App\Models\SuratTugas::with('employees')->findOrFail($id);
    
    // Ambil data Master Instansi untuk Kop Surat
    $instansi = \App\Models\Instansi::first();
    
    return view('cetak.spt', compact('spt', 'instansi'));
})->name('cetak.spt');