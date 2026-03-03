<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class SuratTugas extends Model
{
    protected $table = 'surat_tugas';
    
    protected $guarded = [];

    protected $casts = [
        'tgl_mulai' => 'date',
        'tgl_selesai' => 'date',
    ];

    // Relasi Many-to-Many ke tabel Pegawai
    public function employees(): BelongsToMany
    {
        return $this->belongsToMany(Employee::class, 'employee_surat_tugas');
    }
    public function department()
    {
        return $this->belongsTo(Department::class);
    }
}
