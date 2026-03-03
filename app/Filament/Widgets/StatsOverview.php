<?php

namespace App\Filament\Widgets;

use Filament\Widgets\StatsOverviewWidget as BaseWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;
use App\Models\SuratMasuk;
use App\Models\SuratKeluar;
use App\Models\SuratTugas;

class StatsOverview extends BaseWidget
{
    // Mengatur agar widget ini selalu tampil paling atas di Dashboard
    protected static ?int $sort = 1;

    // Mengatur seberapa sering widget memperbarui data tanpa perlu refresh halaman (contoh: tiap 10 detik)
    protected static ?string $pollingInterval = '10s';

    protected function getStats(): array
    {
        // Menghitung jumlah SPT yang butuh tindakan (Menunggu Kasi atau Menunggu Sekcam)
        $sptPending = SuratTugas::whereIn('status', ['Menunggu Kasi', 'Menunggu Sekcam'])->count();

        return [
            // Kotak 1: Surat Masuk
            Stat::make('Total Surat Masuk', SuratMasuk::count())
                ->description('Seluruh arsip surat masuk')
                ->descriptionIcon('heroicon-m-inbox-arrow-down')
                ->color('success')
                ->chart([7, 2, 10, 3, 15, 4, 17]) // Menambahkan grafik kecil pemanis
                ->icon('heroicon-o-envelope'),

            // Kotak 2: Surat Keluar
            Stat::make('Total Surat Keluar', SuratKeluar::count())
                ->description('Seluruh arsip surat keluar')
                ->descriptionIcon('heroicon-m-paper-airplane')
                ->color('info')
                ->chart([3, 5, 2, 12, 6, 14, 20]) 
                ->icon('heroicon-o-envelope-open'),

            // Kotak 3: Surat Tugas Pending
            Stat::make('SPT Butuh Persetujuan', $sptPending)
                ->description($sptPending > 0 ? 'Segera lakukan verifikasi' : 'Semua dokumen sudah diproses')
                ->descriptionIcon($sptPending > 0 ? 'heroicon-m-exclamation-circle' : 'heroicon-m-check-badge')
                ->color($sptPending > 0 ? 'warning' : 'gray')
                ->icon('heroicon-o-briefcase'),
        ];
    }
}