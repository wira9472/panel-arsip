<?php

namespace App\Filament\Resources;

use App\Filament\Resources\SuratTugasResource\Pages;
use App\Filament\Resources\SuratTugasResource\RelationManagers;
use App\Models\SuratTugas;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class SuratTugasResource extends Resource
{
    protected static ?string $model = SuratTugas::class;

    protected static ?string $navigationGroup = 'Manajemen Surat';
    protected static ?string $navigationLabel = 'Surat Tugas (SPT)';
    protected static ?string $pluralModelLabel = 'Surat Tugas';
    protected static ?string $navigationIcon = 'heroicon-o-briefcase';
    protected static ?int $navigationSort = 3;

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make('Detail Penugasan')
                    ->schema([
                        Forms\Components\Textarea::make('dasar_penugasan')
                            ->label('Dasar / Menimbang')
                            ->required()
                            ->placeholder('Contoh: Surat Undangan dari Bupati Buleleng Nomor... / DPA Kecamatan...')
                            ->rows(3)
                            ->columnSpanFull(),
                            
                        Forms\Components\Textarea::make('maksud_tujuan')
                            ->label('Maksud Penugasan')
                            ->required()
                            ->placeholder('Contoh: Untuk menghadiri Rapat Koordinasi...')
                            ->rows(2)
                            ->columnSpanFull(),
                            
                        Forms\Components\TextInput::make('tempat_tujuan')
                            ->label('Tempat Tujuan')
                            ->required()
                            ->maxLength(255),
                        Forms\Components\Select::make('department_id')
                            ->label('Unit Pengusul (Seksi/Subbag)')
                            ->relationship('department', 'name')
                            ->searchable()
                            ->preload()
                            ->required(),    
                        Forms\Components\Select::make('status')
                            ->label('Status Dokumen')
                            ->options([
                                'Draft' => 'Draft',
                                'Menunggu Kasi' => 'Menunggu Kasi',
                                'Menunggu Sekcam' => 'Menunggu Sekcam',
                                'Disetujui' => 'Disetujui',
                                'Ditolak' => 'Ditolak',
                            ])
                            ->default('Draft')
                            ->disabled() // Tidak bisa diubah manual, harus lewat tombol Approval di tabel
                            ->dehydrated(false), // Mencegah form menimpa status yang sudah ada saat mode edit
                    ])->columns(2),

                Forms\Components\Section::make('Jadwal & Personil')
                    ->schema([
                        Forms\Components\DatePicker::make('tgl_mulai')
                            ->label('Tanggal Mulai')
                            ->required(),
                        Forms\Components\DatePicker::make('tgl_selesai')
                            ->label('Tanggal Selesai')
                            ->required(),
                            
                        // Menggunakan relasi Many-to-Many ke tabel pegawai
                        Forms\Components\Select::make('employees')
                            ->relationship('employees', 'name')
                            ->label('Pegawai yang Ditugaskan')
                            ->multiple() // Bisa pilih lebih dari 1 orang
                            ->preload()
                            ->searchable()
                            ->required()
                            ->columnSpanFull(),
                    ])->columns(2),

                Forms\Components\Section::make('Dokumen Final (Diisi setelah ditandatangani)')
                    ->schema([
                        Forms\Components\TextInput::make('no_surat')
                            ->label('Nomor Surat Resmi')
                            ->disabled() // Hanya bisa diisi saat proses Approval Sekcam
                            ->dehydrated(false)
                            ->helperText('Nomor surat akan diisi secara otomatis pada tahap persetujuan akhir.'),
                            
                        Forms\Components\Radio::make('jenis_lampiran')
                            ->label('Upload File / Tautan Scan SPT')
                            ->options([
                                'upload' => 'Upload File PDF',
                                'url' => 'Gunakan Tautan / URL',
                            ])
                            ->default(fn ($record) => $record && $record->tautan ? 'url' : 'upload')
                            ->live() 
                            ->dehydrated(false) 
                            ->inline(),

                        Forms\Components\FileUpload::make('file')
                            ->label('File Scan SPT (Sudah TTD)')
                            ->directory('surat-tugas')
                            ->acceptedFileTypes(['application/pdf'])
                            ->maxSize(5120)
                            ->visible(fn (\Filament\Forms\Get $get): bool => $get('jenis_lampiran') === 'upload'),

                        Forms\Components\TextInput::make('tautan')
                            ->label('Tautan Dokumen')
                            ->url()
                            ->visible(fn (\Filament\Forms\Get $get): bool => $get('jenis_lampiran') === 'url'),
                    ])
                    // Hanya muncul jika statusnya sudah Disetujui
                    ->visible(fn ($record) => $record && $record->status === 'Disetujui'),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('no_surat')
                    ->label('No. Surat')
                    ->default('Menunggu Approval')
                    ->searchable(),
                Tables\Columns\TextColumn::make('maksud_tujuan')
                    ->label('Tujuan Penugasan')
                    ->limit(40)
                    ->searchable(),
                Tables\Columns\TextColumn::make('employees.name')
                    ->label('Pegawai')
                    ->badge() // Menampilkan nama-nama pegawai dalam bentuk badge
                    ->separator(','),
                Tables\Columns\TextColumn::make('tgl_mulai')
                    ->label('Tgl Pelaksanaan')
                    ->date('d M Y')
                    ->sortable(),
                Tables\Columns\TextColumn::make('status')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'Draft' => 'gray',
                        'Menunggu Kasi' => 'warning',
                        'Menunggu Sekcam' => 'info',
                        'Disetujui' => 'success',
                        'Ditolak' => 'danger',
                    }),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->options([
                        'Draft' => 'Draft',
                        'Menunggu Kasi' => 'Menunggu Kasi',
                        'Menunggu Sekcam' => 'Menunggu Sekcam',
                        'Disetujui' => 'Disetujui',
                    ]),
            ])
            ->actions([
                Tables\Actions\EditAction::make(),

                // 1. Tombol Ajukan (Dari Staf ke Kasi)
                Tables\Actions\Action::make('ajukan')
                    ->label('Ajukan')
                    ->icon('heroicon-o-paper-airplane')
                    ->color('info')
                    ->requiresConfirmation()
                    ->visible(fn ($record) => $record->status === 'Draft')
                    ->action(fn ($record) => $record->update(['status' => 'Menunggu Kasi'])),

                // 2. Tombol Persetujuan Kasi
                // Tombol Persetujuan Kasi Terintegrasi Hierarki
                Tables\Actions\Action::make('setujui_kasi')
                    ->label('Paraf Kasi')
                    ->icon('heroicon-o-pencil-square')
                    ->color('success')
                    ->requiresConfirmation()
                    ->visible(function ($record) {
                        // 1. Tombol tidak muncul jika statusnya bukan "Menunggu Kasi"
                        if ($record->status !== 'Menunggu Kasi') {
                            return false;
                        }

                        // 2. Ambil profil pegawai dari user yang sedang login
                        $userPegawai = auth()->user()->employee;
                        
                        // 3. Jika user ini bukan pegawai (misal Super Admin), sembunyikan
                        if (!$userPegawai) {
                            return false;
                        }

                        // 4. LOGIKA UTAMA: Tampilkan HANYA JIKA ID user sama dengan ID Kepala Seksi Pengusul
                        return $userPegawai->id === $record->department?->head_id;
                    })
                    ->action(fn ($record) => $record->update(['status' => 'Menunggu Sekcam'])),
                // 3. Tombol Persetujuan Akhir (Sekcam)
                Tables\Actions\Action::make('setujui_sekcam')
                    ->label('Approve Sekcam')
                    ->icon('heroicon-o-check-badge')
                    ->color('success')
                    ->visible(fn ($record) => $record->status === 'Menunggu Sekcam')
                    ->mountUsing(function (\Filament\Forms\ComponentContainer $form) {
                        $date = \Carbon\Carbon::now();
                        
                        // Menghitung urutan SPT yang sudah disetujui di tahun ini
                        $count = \App\Models\SuratTugas::whereYear('updated_at', $date->year)
                            ->where('status', 'Disetujui')
                            ->count();
                        
                        // Membuat format 3 digit (Contoh: 1 menjadi 001)
                        $urutan = str_pad($count + 1, 3, '0', STR_PAD_LEFT);

                        // Konversi bulan angka ke Romawi
                        $romanMonths = [
                            1 => 'I', 2 => 'II', 3 => 'III', 4 => 'IV', 5 => 'V', 6 => 'VI',
                            7 => 'VII', 8 => 'VIII', 9 => 'IX', 10 => 'X', 11 => 'XI', 12 => 'XII'
                        ];
                        $romanMonth = $romanMonths[(int)$date->format('m')];

                        // Mengisi nilai bawaan ke dalam form
                        $form->fill([
                            // kode_klasifikasi dibiarkan kosong agar wajib dipilih dari dropdown
                            'no_urut' => $urutan,
                            'bulan' => $romanMonth,
                            'tahun' => $date->format('Y'),
                        ]);
                    })
                    ->form([
                        Forms\Components\Grid::make(4)
                            ->schema([
                                // Mengubah input teks biasa menjadi Select Dropdown dari Master Klasifikasi
                                Forms\Components\Select::make('kode_klasifikasi')
                                    ->label('Kode Klasifikasi')
                                    ->options(function () {
                                        return \App\Models\KodeKlasifikasi::all()
                                            ->mapWithKeys(function ($item) {
                                                return [$item->kode => $item->kode . ' - ' . $item->nama];
                                            });
                                    })
                                    ->searchable()
                                    ->preload()
                                    ->required()
                                    ->placeholder('Pilih Kode...'),
                                    
                                Forms\Components\TextInput::make('no_urut')
                                    ->label('No. Urut')
                                    ->readOnly()
                                    ->extraInputAttributes(['class' => 'bg-gray-100 font-bold text-center']),
                                    
                                Forms\Components\TextInput::make('bulan')
                                    ->label('Bulan')
                                    ->readOnly()
                                    ->extraInputAttributes(['class' => 'bg-gray-100 font-bold text-center']),
                                    
                                Forms\Components\TextInput::make('tahun')
                                    ->label('Tahun')
                                    ->readOnly()
                                    ->extraInputAttributes(['class' => 'bg-gray-100 font-bold text-center']),
                            ]),
                    ])
                    ->action(function ($record, array $data) {
                        // Menggabungkan pilihan dropdown dengan kolom lainnya
                        $nomorResmi = "{$data['kode_klasifikasi']}/{$data['no_urut']}/{$data['bulan']}/{$data['tahun']}";

                        // Menyimpan nomor resmi dan mengubah status
                        $record->update([
                            'status' => 'Disetujui',
                            'no_surat' => $nomorResmi,
                        ]);
                    }),
                    Tables\Actions\Action::make('cetak')
                    ->label('Cetak SPT')
                    ->icon('heroicon-o-printer')
                    ->color('warning')
                    // Membuka tab baru untuk print
                    ->url(fn ($record) => route('cetak.spt', $record->id))
                    ->openUrlInNewTab()
                    // Hanya muncul jika statusnya Disetujui
                    ->visible(fn ($record) => $record->status === 'Disetujui'),

                // 4. Tombol Tolak / Revisi
                Tables\Actions\Action::make('tolak')
                    ->label('Tolak / Revisi')
                    ->icon('heroicon-o-x-circle')
                    ->color('danger')
                    ->requiresConfirmation()
                    ->visible(fn ($record) => in_array($record->status, ['Menunggu Kasi', 'Menunggu Sekcam']))
                    ->action(fn ($record) => $record->update(['status' => 'Ditolak'])),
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
            'index' => Pages\ListSuratTugas::route('/'),
            'create' => Pages\CreateSuratTugas::route('/create'),
            'edit' => Pages\EditSuratTugas::route('/{record}/edit'),
        ];
    }
}
