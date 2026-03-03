<?php

namespace App\Filament\Resources;

use App\Filament\Resources\InstansiResource\Pages;
use App\Filament\Resources\InstansiResource\RelationManagers;
use App\Models\Instansi;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class InstansiResource extends Resource
{
    protected static ?string $model = Instansi::class;
    //protected static ?string $model = Instansi::class;
    protected static ?string $navigationGroup = 'Pengaturan Sistem';
    protected static ?string $navigationLabel = 'Profil Instansi';
    protected static ?string $pluralModelLabel = 'Profil Instansi';
    protected static ?string $navigationIcon = 'heroicon-o-building-library';
    //protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';

    public static function form(Form $form): Form
{
    return $form
        ->schema([
            Forms\Components\Section::make('Identitas Utama')
                ->schema([
                    Forms\Components\TextInput::make('nama_instansi')
                        ->label('Nama Lengkap Instansi')
                        ->placeholder('Contoh: Pemerintah Kecamatan Sukasada')
                        ->required()
                        ->maxLength(255),
                    Forms\Components\TextInput::make('singkatan')
                        ->label('Nama Singkat / Singkatan')
                        ->placeholder('Contoh: Kec. Sukasada')
                        ->maxLength(255),
                    Forms\Components\FileUpload::make('logo')
                        ->label('Logo Resmi')
                        ->image()
                        ->directory('logo-instansi')
                        ->maxSize(2048) // Maksimal 2MB
                        ->helperText('Gunakan format PNG transparan untuk hasil terbaik di kop surat.'),
                ])->columns(2),

            Forms\Components\Section::make('Informasi Kontak & Lokasi')
                ->schema([
                    Forms\Components\Textarea::make('alamat')
                        ->label('Alamat Lengkap')
                        ->placeholder('Jalan ... Kab. Buleleng, Bali')
                        ->columnSpanFull(),
                    Forms\Components\TextInput::make('email')
                        ->label('Email Resmi')
                        ->email()
                        ->maxLength(255),
                    Forms\Components\TextInput::make('telepon')
                        ->label('Nomor Telepon')
                        ->tel()
                        ->maxLength(255),
                    Forms\Components\TextInput::make('website')
                        ->label('Website')
                        ->url()
                        ->placeholder('https://...')
                        ->maxLength(255),
                ])->columns(2),
                Forms\Components\Section::make('Pejabat Penandatangan (Pimpinan)')
                ->schema([
                    Forms\Components\TextInput::make('nama_camat')
                        ->label('Nama Lengkap Camat (beserta gelar)')
                        ->placeholder('Contoh: Drs. I Nyoman ...')
                        ->maxLength(255),
                    Forms\Components\TextInput::make('nip_camat')
                        ->label('NIP Camat')
                        ->placeholder('Contoh: 19700101 199803 1 005')
                        ->maxLength(255),
                ])->columns(2),
        ]);
}

public static function table(Table $table): Table
{
    return $table
        ->columns([
            Tables\Columns\ImageColumn::make('logo')
                ->label('Logo')
                ->circular(), // Membuat logo tampil membulat di tabel
            Tables\Columns\TextColumn::make('nama_instansi')
                ->label('Nama Instansi')
                ->searchable(),
            Tables\Columns\TextColumn::make('telepon')
                ->label('Telepon'),
            Tables\Columns\TextColumn::make('email')
                ->label('Email'),
        ])
        ->actions([
            Tables\Actions\EditAction::make(),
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
            'index' => Pages\ListInstansis::route('/'),
            'create' => Pages\CreateInstansi::route('/create'),
            'edit' => Pages\EditInstansi::route('/{record}/edit'),
        ];
    }
}
