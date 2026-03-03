<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SuratKeluar extends Model
{
    // Mengamankan nama tabel
    protected $table = 'surat_keluar';
    
    protected $guarded = [];

    // Ubah format tanggal otomatis
    protected $casts = [
        'tgl_surat' => 'date',
    ];

    // Relasi ke Unit Pengolah (Seksi/Subbag)
    public function department(): BelongsTo
    {
        return $this->belongsTo(Department::class, 'department_id');
    }
}