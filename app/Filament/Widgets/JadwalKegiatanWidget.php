<?php

namespace App\Filament\Widgets;

use App\Models\SuratMasuk;
use Filament\Tables;
use Filament\Tables\Table;
use Filament\Widgets\TableWidget as BaseWidget;

class JadwalKegiatanWidget extends BaseWidget
{
    // Mengatur agar tabel ini mengambil lebar penuh di layar dashboard
    protected int | string | array $columnSpan = 'full';
    
    // Mengatur urutan tampil di dashboard (paling atas)
    protected static ?int $sort = 1;

    public function table(Table $table): Table
    {
        return $table
            ->query(
                // Mengambil Surat Masuk yang ada tgl_kegiatan dan waktunya >= hari ini
                SuratMasuk::query()
                    ->whereNotNull('tgl_kegiatan')
                    ->whereDate('tgl_kegiatan', '>=', now())
                    ->orderBy('tgl_kegiatan', 'asc')
            )
            ->heading('🗓️ Pengingat Jadwal Kegiatan Mendatang')
            ->description('Daftar undangan atau agenda dari surat masuk yang belum terlaksana.')
            ->columns([
                Tables\Columns\TextColumn::make('tgl_kegiatan')
                    ->label('Tanggal Kegiatan')
                    ->date('d F Y')
                    ->badge() // Memberi warna agar mencolok
                    ->color(fn ($state) => $state->isToday() ? 'danger' : 'warning')
                    ->sortable(),
                    
                Tables\Columns\TextColumn::make('perihal')
                    ->label('Acara / Perihal')
                    ->wrap() // Agar teks panjang turun ke bawah, tidak memotong tabel
                    ->searchable(),
                    
                Tables\Columns\TextColumn::make('pengirim')
                    ->label('Penyelenggara / Instansi'),
                    
                Tables\Columns\TextColumn::make('department.name')
                    ->label('Disposisi Ke')
                    ->badge()
                    ->color('info'),

                // Kolom aksi untuk langsung membuka detail surat atau lampirannya
                Tables\Columns\TextColumn::make('lampiran')
                    ->label('Dokumen')
                    ->getStateUsing(fn ($record) => $record->file ? 'Lihat File' : ($record->tautan ? 'Buka Tautan' : '-'))
                    ->url(fn ($record) => $record->file ? asset('storage/' . $record->file) : $record->tautan)
                    ->openUrlInNewTab()
                    ->color('primary'),
            ])
            ->paginationPageOptions([5]); // Dibatasi 5 baris saja agar dashboard tidak terlalu panjang
    }
}
