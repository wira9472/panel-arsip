<?php

namespace App\Filament\Resources;

use App\Filament\Resources\KodeKlasifikasiResource\Pages;
use App\Filament\Resources\KodeKlasifikasiResource\RelationManagers;
use App\Models\KodeKlasifikasi;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class KodeKlasifikasiResource extends Resource
{
    protected static ?string $model = KodeKlasifikasi::class;

    //protected static ?string $model = KodeKlasifikasi::class;
protected static ?string $navigationGroup = 'Pengaturan Sistem';
protected static ?string $navigationLabel = 'Kode Klasifikasi';
protected static ?string $pluralModelLabel = 'Master Kode Klasifikasi';
protected static ?string $navigationIcon = 'heroicon-o-bookmark-square';
    public static function form(Form $form): Form
{
    return $form
        ->schema([
            Forms\Components\TextInput::make('kode')
                ->label('Kode Surat')
                ->required()
                ->unique(ignoreRecord: true)
                ->placeholder('Contoh: 005')
                ->maxLength(50),
            Forms\Components\TextInput::make('nama')
                ->label('Nama / Kategori Klasifikasi')
                ->required()
                ->placeholder('Contoh: Undangan')
                ->maxLength(255),
            Forms\Components\Textarea::make('deskripsi')
                ->label('Keterangan / Deskripsi')
                ->columnSpanFull(),
        ]);
}

public static function table(Table $table): Table
{
    return $table
        ->columns([
            Tables\Columns\TextColumn::make('kode')
                ->label('Kode')
                ->searchable()
                ->sortable()
                ->badge()
                ->color('primary'),
            Tables\Columns\TextColumn::make('nama')
                ->label('Kategori')
                ->searchable(),
            Tables\Columns\TextColumn::make('deskripsi')
                ->limit(50),
        ])
        ->actions([
            Tables\Actions\EditAction::make(),
            Tables\Actions\DeleteAction::make(),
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
            'index' => Pages\ListKodeKlasifikasis::route('/'),
            'create' => Pages\CreateKodeKlasifikasi::route('/create'),
            'edit' => Pages\EditKodeKlasifikasi::route('/{record}/edit'),
        ];
    }
}
