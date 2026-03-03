<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('surat_tugas', function (Blueprint $table) {
            $table->id();
            $table->string('no_surat')->nullable(); // Dibuat nullable agar bisa di-generate setelah disetujui
            $table->text('dasar_penugasan');
            $table->text('maksud_tujuan');
            $table->string('tempat_tujuan');
            $table->date('tgl_mulai');
            $table->date('tgl_selesai');
            
            // Status Persetujuan Bertingkat
            $table->enum('status', [
                'Draft', 
                'Menunggu Kasi', 
                'Menunggu Sekcam', 
                'Disetujui', 
                'Ditolak'
            ])->default('Draft');
            
            $table->string('file')->nullable();
            $table->string('tautan')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('surat_tugas');
    }
};