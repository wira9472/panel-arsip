<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Department extends Model
{
    protected $guarded = [];

    // Relasi: Satu departemen memiliki banyak pegawai
    public function employees(): HasMany
    {
        return $this->hasMany(Employee::class);
    }

    // Relasi: Satu departemen dipimpin oleh satu pegawai
    public function head(): BelongsTo
    {
        return $this->belongsTo(Employee::class, 'head_id');
    }
}
