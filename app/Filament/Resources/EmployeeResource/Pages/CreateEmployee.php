<?php

namespace App\Filament\Resources\EmployeeResource\Pages;

use App\Filament\Resources\EmployeeResource;
use Filament\Resources\Pages\CreateRecord;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class CreateEmployee extends CreateRecord
{
    protected static string $resource = EmployeeResource::class;

    protected function mutateFormDataBeforeCreate(array $data): array
    {
        // 1. Buat User baru terlebih dahulu
        $user = User::create([
            'name' => $data['name'], // Menggunakan nama pegawai
            'email' => $data['email'],
            'password' => Hash::make($data['password']),
        ]);

        // 2. Berikan Role jika ada yang dipilih
        if (!empty($data['roles'])) {
            $user->assignRole($data['roles']);
        }

        // 3. Masukkan ID user yang baru dibuat ke data pegawai
        $data['user_id'] = $user->id;

        // 4. Hapus array yang bukan milik tabel 'employees' agar tidak error SQL
        unset($data['email'], $data['password'], $data['roles']);

        return $data;
    }
}
