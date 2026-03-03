<?php

namespace App\Filament\Resources\EmployeeResource\Pages;

use App\Filament\Resources\EmployeeResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;
use Illuminate\Support\Facades\Hash;

class EditEmployee extends EditRecord
{
    protected static string $resource = EmployeeResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\DeleteAction::make(),
        ];
    }

    // Mengisi form dengan data user yang sudah ada
    protected function mutateFormDataBeforeFill(array $data): array
    {
        $employee = $this->record;
        
        if ($employee->user) {
            $data['email'] = $employee->user->email;
            $data['roles'] = $employee->user->roles->pluck('name')->toArray();
        }

        return $data;
    }

    // Mengupdate tabel users sebelum menyimpan tabel employees
    protected function mutateFormDataBeforeSave(array $data): array
    {
        $employee = $this->record;

        if ($employee->user) {
            // Siapkan data update user
            $userData = [
                'name' => $data['name'],
                'email' => $data['email'],
            ];

            // Update password hanya jika kolom password diisi
            if (!empty($data['password'])) {
                $userData['password'] = Hash::make($data['password']);
            }

            $employee->user->update($userData);
            
            // Sinkronisasi Role
            if (isset($data['roles'])) {
                $employee->user->syncRoles($data['roles']);
            }
        }

        // Buang data virtual agar tidak error saat update tabel employees
        unset($data['email'], $data['password'], $data['roles']);

        return $data;
    }
}
