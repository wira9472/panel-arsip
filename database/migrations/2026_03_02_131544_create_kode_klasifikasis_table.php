<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('kode_klasifikasi', function (Blueprint $table) {
            $table->id();
            $table->string('kode')->unique(); // Contoh: 005, 800, 470
            $table->string('nama'); // Contoh: Undangan, Kepegawaian, Kependudukan
            $table->text('deskripsi')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('kode_klasifikasi');
    }
};
