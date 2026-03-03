<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SuratMasuk extends Model
{
    // Mengamankan nama tabel dalam bahasa Indonesia
    protected $table = 'surat_masuk';
    
    protected $guarded = [];
    protected $casts = [
        'tgl_surat' => 'date',
        'tgl_masuk' => 'date',
        'tgl_kegiatan' => 'date', // Ini yang akan mengatasi error isToday()
    ];
    // Relasi ke tabel Department (Seksi/Subbag tujuan)
    public function department(): BelongsTo
    {
        return $this->belongsTo(Department::class, 'department_id');
    }
}
