<?php

namespace App\Filament\Resources;

use App\Filament\Resources\SuratMasukResource\Pages;
use App\Filament\Resources\SuratMasukResource\RelationManagers;
use App\Models\SuratMasuk;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class SuratMasukResource extends Resource
{
    protected static ?string $model = SuratMasuk::class;

    //protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';
   // protected static ?string $model = SuratMasuk::class;
protected static ?string $navigationGroup = 'Manajemen Surat';
protected static ?string $navigationLabel = 'Surat Masuk';
protected static ?string $pluralModelLabel = 'Surat Masuk';
protected static ?string $navigationIcon = 'heroicon-o-inbox-arrow-down';
    public static function form(Form $form): Form
{
    return $form
        ->schema([
            Forms\Components\Section::make('Informasi Surat')
                ->schema([
                    Forms\Components\TextInput::make('pengirim')
                        ->required()
                        ->maxLength(255),
                    Forms\Components\TextInput::make('no_surat')
                        ->label('Nomor Surat')
                        ->required()
                        ->maxLength(255),
                    Forms\Components\TextInput::make('perihal')
                        ->required()
                        ->maxLength(255),
                    Forms\Components\Select::make('sifat')
                        ->options([
                            'Biasa' => 'Biasa',
                            'Penting' => 'Penting',
                            'Segera' => 'Segera',
                            'Rahasia' => 'Rahasia',
                        ])
                        ->required()
                        ->native(false),
                ])->columns(2),

            Forms\Components\Section::make('Tanggal & Disposisi')
                ->schema([
                    Forms\Components\DatePicker::make('tgl_surat')
                        ->label('Tanggal Surat')
                        ->required(),
                    Forms\Components\DatePicker::make('tgl_masuk')
                        ->label('Tanggal Masuk')
                        ->default(now())
                        ->required(),
                    Forms\Components\DatePicker::make('tgl_kegiatan')
                        ->label('Tanggal Kegiatan')
                        ->helperText('Isi jika surat berupa undangan kegiatan.'),
                    Forms\Components\Select::make('department_id')
                        ->label('Tujuan Disposisi (Seksi/Subbag)')
                        ->relationship('department', 'name')
                        ->searchable()
                        ->preload(),
                ])->columns(2),

            Forms\Components\Section::make('Lampiran Dokumen')
                ->schema([
                    // Membuat pilihan Radio Button (Upload atau URL)
                    Forms\Components\Radio::make('jenis_lampiran')
                        ->label('Metode Lampiran')
                        ->options([
                            'upload' => 'Upload File',
                            'url' => 'Gunakan Tautan / URL',
                        ])
                        // Menentukan default berdasarkan apakah kolom tautan sudah ada isinya (untuk mode Edit)
                        ->default(fn ($record) => $record && $record->tautan ? 'url' : 'upload')
                        ->live() // Memicu form untuk berubah secara real-time
                        ->dehydrated(false) // Mencegah field virtual ini disimpan ke database
                        ->inline(),

                    // Form Upload File (Hanya muncul jika jenis_lampiran = 'upload')
                    Forms\Components\FileUpload::make('file')
    ->label('File Scan Surat')
    ->directory('surat-masuk')
    // 1. Ubah ini agar HANYA menerima PDF
    ->acceptedFileTypes(['application/pdf']) 
    // 2. Batas ukuran dalam Kilobyte (5 MB = 5 * 1024 = 5120 KB)
    ->maxSize(5120) 
    // 3. (Opsional tapi penting) Tambahkan teks bantuan agar staf tahu aturannya
    ->helperText('Format dokumen wajib .pdf dengan ukuran maksimal 5 MB.') 
    ->visible(fn (\Filament\Forms\Get $get): bool => $get('jenis_lampiran') === 'upload'),

                    // Form URL (Hanya muncul jika jenis_lampiran = 'url')
                    Forms\Components\TextInput::make('tautan')
                        ->label('Tautan Dokumen (Google Drive, dll)')
                        ->url()
                        ->placeholder('https://drive.google.com/...')
                        ->visible(fn (\Filament\Forms\Get $get): bool => $get('jenis_lampiran') === 'url'),
                ]),
        ]);
}

public static function table(Table $table): Table
{
    return $table
        ->columns([
            Tables\Columns\TextColumn::make('pengirim')
                ->searchable(),
            Tables\Columns\TextColumn::make('no_surat')
                ->label('No. Surat')
                ->searchable(),
            Tables\Columns\TextColumn::make('perihal')
                ->searchable()
                ->limit(30),
            Tables\Columns\TextColumn::make('sifat')
                ->badge()
                ->color(fn (string $state): string => match ($state) {
                    'Biasa' => 'success',
                    'Penting' => 'warning',
                    'Segera' => 'danger',
                    'Rahasia' => 'gray',
                }),
            Tables\Columns\TextColumn::make('tgl_masuk')
                ->label('Tgl Masuk')
                ->date('d M Y')
                ->sortable(),
            Tables\Columns\TextColumn::make('department.name')
                ->label('Disposisi Ke')
                ->sortable(),

            Tables\Columns\TextColumn::make('lampiran')
                ->label('Dokumen')
                ->getStateUsing(fn ($record) => $record->file ? 'Lihat File' : ($record->tautan ? 'Buka Tautan' : 'Tidak Ada'))
                ->url(fn ($record) => $record->file ? asset('storage/' . $record->file) : $record->tautan)
                ->openUrlInNewTab()
                ->badge()
                ->color(fn (string $state): string => match ($state) {
                    'Lihat File' => 'success',
                    'Buka Tautan' => 'info',
                    default => 'gray',
                }),
                
            Tables\Columns\TextColumn::make('tgl_masuk')
                ->label('Tgl Masuk')
                ->date('d M Y')
                ->sortable(),
        ])
        ->filters([
            Tables\Filters\SelectFilter::make('department_id')
                ->label('Filter Seksi')
                ->relationship('department', 'name'),
        ])
        ->actions([
            Tables\Actions\ViewAction::make(),
            Tables\Actions\EditAction::make(),
            Tables\Actions\DeleteAction::make(),
        ])
        ->bulkActions([
            Tables\Actions\BulkActionGroup::make([
                Tables\Actions\DeleteBulkAction::make(),
            ]),
        ]);
}

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListSuratMasuks::route('/'),
            'create' => Pages\CreateSuratMasuk::route('/create'),
            'edit' => Pages\EditSuratMasuk::route('/{record}/edit'),
        ];
    }
}
