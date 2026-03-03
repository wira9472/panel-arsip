<?php

namespace App\Filament\Resources;

use App\Filament\Resources\EmployeeResource\Pages;
use App\Filament\Resources\EmployeeResource\RelationManagers;
use App\Models\Employee;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use Spatie\Permission\Models\Role;
class EmployeeResource extends Resource
{
    protected static ?string $model = Employee::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';
    protected static ?string $navigationGroup = 'Master Data';
    
    // Urutan menu di dalam grup
    protected static ?int $navigationSort = 2;
    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make('Data Kepegawaian')
                    ->schema([
                        Forms\Components\TextInput::make('nip')
                            ->numeric()
                            ->unique(ignoreRecord: true),
                        Forms\Components\TextInput::make('name')
                            ->required(),
                        Forms\Components\TextInput::make('position')
                            ->required(),
                        Forms\Components\Select::make('department_id')
                            ->relationship('department', 'name')
                            ->searchable()
                            ->preload(),
                    ])->columns(2),

                Forms\Components\Section::make('Akun Login (Otomatis Dibuat)')
                    ->schema([
                        Forms\Components\TextInput::make('email')
                            ->email()
                            ->required()
                            // Validasi agar email tidak ganda di tabel users
                            ->unique(
                                table: 'users', 
                                column: 'email', 
                                ignorable: fn ($record) => $record?->user
                            ),
                        Forms\Components\TextInput::make('password')
                            ->password()
                            ->revealable()
                            // Wajib diisi hanya saat membuat pegawai baru
                            ->required(fn (string $context): bool => $context === 'create'),
                        Forms\Components\Select::make('roles')
                            ->label('Hak Akses (Role)')
                            ->options(Role::pluck('name', 'name'))
                            ->multiple()
                            ->searchable(),
                    ])->columns(2),
            ]);
    }

    public static function table(Table $table): Table
{
    return $table
        ->columns([
            Tables\Columns\TextColumn::make('nip')->label('NIP')->searchable(),
            Tables\Columns\TextColumn::make('name')->label('Nama')->searchable(),
            Tables\Columns\TextColumn::make('position')->label('Jabatan')->searchable(),
            Tables\Columns\TextColumn::make('department.name')->label('Seksi/Subbag')->sortable(),
            Tables\Columns\TextColumn::make('user.email')
                ->label('Email Login')
                ->searchable()
                ->toggleable(isToggledHiddenByDefault: false),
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
            'index' => Pages\ListEmployees::route('/'),
            'create' => Pages\CreateEmployee::route('/create'),
            'edit' => Pages\EditEmployee::route('/{record}/edit'),
        ];
    }
}
