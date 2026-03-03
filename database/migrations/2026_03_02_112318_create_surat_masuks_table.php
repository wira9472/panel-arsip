<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('surat_masuk', function (Blueprint $table) {
            $table->id(); // Akan menjadi No otomatis
            $table->string('pengirim');
            $table->string('no_surat');
            $table->string('perihal');
            $table->enum('sifat', ['Biasa', 'Penting', 'Segera', 'Rahasia'])->default('Biasa');
            $table->date('tgl_surat');
            $table->date('tgl_masuk');
            $table->date('tgl_kegiatan')->nullable();
            $table->string('file')->nullable();
            
            // Tetap menggunakan department_id agar relasi ke tabel departments yang sudah ada tidak rusak
            $table->foreignId('department_id')->nullable()->constrained('departments')->nullOnDelete();
            
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('surat_masuk');
    }
};