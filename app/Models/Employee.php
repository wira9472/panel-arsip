<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Employee extends Model
{
    protected $guarded = [];

    // Relasi: Pegawai bekerja di satu departemen
    public function department(): BelongsTo
    {
        return $this->belongsTo(Department::class);
    }
        public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }
    public function suratTugas()
    {
        return $this->belongsToMany(SuratTugas::class, 'employee_surat_tugas');
    }
    protected static function booted()
    {
        // Event 'saved' akan berjalan otomatis setiap kali data Employee DIBUAT atau DIUPDATE
        static::saved(function ($employee) {
            // Cek apakah pegawai ini punya akun User (user_id tidak kosong) dan punya NIP
            if ($employee->user_id && $employee->nip) {
                // Update otomatis NIP di tabel users
                \App\Models\User::where('id', $employee->user_id)->update([
                    'nip' => $employee->nip,
                ]);
            }
        });
    }
}