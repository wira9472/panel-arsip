<?php

namespace App\Filament\Resources;

use App\Filament\Resources\SuratKeluarResource\Pages;
use App\Filament\Resources\SuratKeluarResource\RelationManagers;
use App\Models\SuratKeluar;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class SuratKeluarResource extends Resource
{
    protected static ?string $model = SuratKeluar::class;

    //protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';
    protected static ?string $navigationGroup = 'Manajemen Surat';
    protected static ?string $navigationLabel = 'Surat Keluar';
    protected static ?string $pluralModelLabel = 'Surat Keluar';
    protected static ?string $navigationIcon = 'heroicon-o-paper-airplane'; // Ikon pesawat kertas
    protected static ?int $navigationSort = 2; // Tampil di bawah Surat Masuk
    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make('Informasi Surat')
                    ->schema([
                        Forms\Components\DatePicker::make('tgl_surat')
                            ->label('Tanggal Surat')
                            ->default(now())
                            ->required()
                            ->live(),
                        Forms\Components\TextInput::make('no_surat')
                            ->label('Nomor Surat')
                            ->required()
                            ->maxLength(255)
                            ->suffixAction(
                                Forms\Components\Actions\Action::make('generate_number')
                                    ->icon('heroicon-m-arrow-path')
                                    ->label('Generate')
                                    ->color('primary')
                                    // PERHATIKAN PERUBAHAN DI BARIS INI:
                                    ->action(function (\Filament\Forms\Set $set, \Filament\Forms\Get $get) {
                                        $tgl = $get('tgl_surat');
                                        
                                        if (!$tgl) {
                                            return;
                                        }

                                        $date = \Carbon\Carbon::parse($tgl); // Sekalian pakai \Carbon\Carbon agar aman
                                        
                                        $day = $date->format('d'); 
                                        
                                        $romanMonths = [
                                            1 => 'I', 2 => 'II', 3 => 'III', 4 => 'IV', 5 => 'V', 6 => 'VI',
                                            7 => 'VII', 8 => 'VIII', 9 => 'IX', 10 => 'X', 11 => 'XI', 12 => 'XII'
                                        ];
                                        $romanMonth = $romanMonths[(int)$date->format('m')]; 

                                        $count = \App\Models\SuratKeluar::whereDate('tgl_surat', $date->toDateString())->count();
                                        $urutan = str_pad($count + 1, 3, '0', STR_PAD_LEFT);
                                        $generatedNumber = "{$date->format('m')}-{$day}.{$urutan}";

                                        $set('no_surat', $generatedNumber);
                                    })
                            ),
                        Forms\Components\Select::make('kode_klasifikasi')
                            ->label('Kode Klasifikasi')
                            ->options(function () {
                                // Mengambil semua data dan merangkainya menjadi "005 - Undangan"
                                return \App\Models\KodeKlasifikasi::all()
                                    ->mapWithKeys(function ($item) {
                                        return [$item->kode => $item->kode . ' - ' . $item->nama];
                                    });
                            })
                            ->searchable()
                            ->preload()
                            ->required()
                            ->placeholder('Pilih atau cari kode klasifikasi...'),
                        Forms\Components\TextInput::make('tujuan')
                            ->label('Tujuan Surat')
                            ->required()
                            ->maxLength(255),
                        Forms\Components\TextInput::make('perihal')
                            ->label('Perihal / Hal')
                            ->required()
                            ->maxLength(255),
                        Forms\Components\Select::make('sifat')
                            ->label('Sifat Surat')
                            ->options([
                                'Biasa' => 'Biasa',
                                'Penting' => 'Penting',
                                'Segera' => 'Segera',
                                'Rahasia' => 'Rahasia',
                            ])
                            ->required()
                            ->native(false),
                        
                    ])->columns(2),

                Forms\Components\Section::make('Unit Pengolah & Lampiran')
                    ->schema([
                        Forms\Components\Select::make('department_id')
                            ->label('Unit Pengolah (Seksi/Subbag)')
                            ->relationship('department', 'name')
                            ->searchable()
                            ->preload()
                            ->required(),

                        // Form Dinamis Upload/URL yang sudah disempurnakan
                        Forms\Components\Radio::make('jenis_lampiran')
                            ->label('Metode Lampiran Dokumen')
                            ->options([
                                'upload' => 'Upload File PDF',
                                'url' => 'Gunakan Tautan / URL',
                            ])
                            ->default(fn ($record) => $record && $record->tautan ? 'url' : 'upload')
                            ->live() 
                            ->dehydrated(false) 
                            ->inline(),

                        Forms\Components\FileUpload::make('file')
                            ->label('File Scan Surat Keluar')
                            ->directory('surat-keluar')
                            ->acceptedFileTypes(['application/pdf'])
                            ->maxSize(5120) // Maksimal 5 MB
                            ->preserveFilenames()
                            ->helperText('Format dokumen wajib .pdf dengan ukuran maksimal 5 MB.')
                            ->visible(fn (\Filament\Forms\Get $get): bool => $get('jenis_lampiran') === 'upload'),

                        Forms\Components\TextInput::make('tautan')
                            ->label('Tautan Dokumen (Google Drive, dll)')
                            ->url()
                            ->placeholder('https://drive.google.com/...')
                            ->visible(fn (\Filament\Forms\Get $get): bool => $get('jenis_lampiran') === 'url'),
                    ])->columns(1),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('no_surat')
                    ->label('No. Surat')
                    ->searchable(),
                Tables\Columns\TextColumn::make('tujuan')
                    ->label('Tujuan')
                    ->searchable(),
                Tables\Columns\TextColumn::make('perihal')
                    ->label('Perihal')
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
                Tables\Columns\TextColumn::make('department.name')
                    ->label('Unit Pengolah')
                    ->sortable(),
                Tables\Columns\TextColumn::make('tgl_surat')
                    ->label('Tgl Surat')
                    ->date('d M Y')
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
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('department_id')
                    ->label('Filter Unit Pengolah')
                    ->relationship('department', 'name'),
            ])
            ->actions([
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
            'index' => Pages\ListSuratKeluars::route('/'),
            'create' => Pages\CreateSuratKeluar::route('/create'),
            'edit' => Pages\EditSuratKeluar::route('/{record}/edit'),
        ];
    }
}
