<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Department;
use App\Models\Employee;
use App\Models\SuratMasuk;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class KecamatanSeeder extends Seeder
{
    public function run(): void
    {
        // 1. BUAT DEPARTEMEN (SEKSI & SUBBAG) TERLEBIH DAHULU
        // Kita kosongkan head_id (Kepala) dulu karena data pegawainya belum ada
        $sekPemerintahan = Department::create(['name' => 'Seksi Pemerintahan']);
        $sekTrantib = Department::create(['name' => 'Seksi Ketenteraman dan Ketertiban']);
        $subUmum = Department::create(['name' => 'Subbagian Umum dan Kepegawaian']);

        // 2. BUAT AKUN USER SEKALIGUS DATA PEGAWAI
        // Akun Sekcam
        $userSekcam = User::firstOrCreate(
            ['email' => 'sekcam@buleleng.go.id'],
            ['name' => 'Dewa Wira', 'password' => Hash::make('password')]
        );
        $empSekcam = Employee::create([
            'nip' => '198001012005011001',
            'name' => 'Dewa Wira',
            'position' => 'Sekretaris Camat',
            'department_id' => null, // Sekcam menaungi semua, jadi tidak terikat 1 seksi spesifik
            'user_id' => $userSekcam->id,
        ]);

        // Akun Kasi Pemerintahan
        $userKasiPem = User::firstOrCreate(
            ['email' => 'kasipem@buleleng.go.id'],
            ['name' => 'Putu Agus', 'password' => Hash::make('password')]
        );
        $empKasiPem = Employee::create([
            'nip' => '198202022008011002',
            'name' => 'Putu Agus',
            'position' => 'Kasi Pemerintahan',
            'department_id' => $sekPemerintahan->id,
            'user_id' => $userKasiPem->id,
        ]);

        // Akun Kasubag Umum
        $userSubUmum = User::firstOrCreate(
            ['email' => 'umum@buleleng.go.id'],
            ['name' => 'Kadek Ayu', 'password' => Hash::make('password')]
        );
        $empSubUmum = Employee::create([
            'nip' => '198503032010012003',
            'name' => 'Kadek Ayu',
            'position' => 'Kasubag Umum dan Kepegawaian',
            'department_id' => $subUmum->id,
            'user_id' => $userSubUmum->id,
        ]);

        // 3. UPDATE DEPARTEMEN DENGAN KEPALANYA MASING-MASING
        $sekPemerintahan->update(['head_id' => $empKasiPem->id]);
        $subUmum->update(['head_id' => $empSubUmum->id]);

        // 4. BUAT DATA SURAT MASUK
        SuratMasuk::create([
            'pengirim' => 'Dinas Kependudukan dan Pencatatan Sipil',
            'no_surat' => '470/125/Disdukcapil/2026',
            'perihal' => 'Undangan Sosialisasi Pembaruan Data SIAK',
            'sifat' => 'Penting',
            'tgl_surat' => '2026-02-28',
            'tgl_masuk' => '2026-03-02',
            'tgl_kegiatan' => '2026-03-05',
            'department_id' => $sekPemerintahan->id, // Didisposisikan ke Seksi Pemerintahan
            'tautan' => 'https://drive.google.com/file/d/contoh-link-undangan-siak',
        ]);

        SuratMasuk::create([
            'pengirim' => 'Bupati Buleleng',
            'no_surat' => '005/342/Setda/2026',
            'perihal' => 'Undangan Rapat Koordinasi Trantibum',
            'sifat' => 'Segera',
            'tgl_surat' => '2026-03-01',
            'tgl_masuk' => '2026-03-02',
            'tgl_kegiatan' => '2026-03-10',
            'department_id' => $sekTrantib->id, // Didisposisikan ke Seksi Trantib
            'tautan' => 'https://drive.google.com/file/d/contoh-link-rapat-trantib',
        ]);

        SuratMasuk::create([
            'pengirim' => 'Badan Kepegawaian dan Pengembangan SDM',
            'no_surat' => '800/102/BKPSDM/2026',
            'perihal' => 'Edaran Pemutakhiran Data ASN',
            'sifat' => 'Biasa',
            'tgl_surat' => '2026-02-25',
            'tgl_masuk' => '2026-03-01',
            'tgl_kegiatan' => null, // Bukan undangan, jadi kosong
            'department_id' => $subUmum->id, // Didisposisikan ke Subbag Umum
            'file' => null, // Menggunakan dokumen fisik/belum diunggah
        ]);
    }
}