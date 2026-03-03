<?php

namespace App\Filament\Resources\KodeKlasifikasiResource\Pages;

use App\Filament\Resources\KodeKlasifikasiResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListKodeKlasifikasis extends ListRecords
{
    protected static string $resource = KodeKlasifikasiResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
