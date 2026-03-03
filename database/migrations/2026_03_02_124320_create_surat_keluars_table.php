<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('surat_keluar', function (Blueprint $table) {
            $table->id(); // Bertindak sebagai Nomor Urut di database
            $table->string('no_surat');
            $table->date('tgl_surat');
            $table->string('tujuan');
            $table->string('perihal');
            $table->enum('sifat', ['Biasa', 'Penting', 'Segera', 'Rahasia'])->default('Biasa');
            $table->string('kode_klasifikasi')->nullable(); // Contoh: 005 untuk Undangan, 800 untuk Kepegawaian
            
            // Unit Pengolah (Seksi/Subbag yang mengeluarkan surat)
            $table->foreignId('department_id')->nullable()->constrained('departments')->nullOnDelete();
            
            // Lampiran
            $table->string('file')->nullable();
            $table->string('tautan')->nullable();
            
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('surat_keluar');
    }
};
