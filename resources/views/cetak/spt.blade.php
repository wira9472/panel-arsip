<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cetak Surat Tugas - {{ $spt->no_surat }}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        /* Pengaturan khusus saat di-print (Kertas A4) */
        @media print {
            @page { margin: 0; size: A4; }
            body { margin: 1.5cm; }
            .no-print { display: none !important; }
        }
        body { font-family: 'Times New Roman', Times, serif; background-color: #f3f4f6; }
        .kertas-a4 { background-color: white; max-width: 21cm; min-height: 29.7cm; margin: 2rem auto; padding: 2cm; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1); }
    </style>
</head>
<body>

    <div class="max-w-4xl mx-auto mt-5 mb-2 text-right no-print">
        <button onclick="window.print()" class="bg-blue-600 text-white px-6 py-2 rounded-lg font-bold shadow hover:bg-blue-700">
            🖨️ Cetak Dokumen
        </button>
    </div>

    <div class="kertas-a4">
        
        <div class="flex items-center border-b-4 border-black pb-4 mb-6">
            <div class="w-1/6 text-center">
                @if($instansi && $instansi->logo)
                    <img src="{{ asset('storage/' . $instansi->logo) }}" alt="Logo" class="h-24 mx-auto object-contain">
                @endif
            </div>
            <div class="w-4/6 text-center">
                <h1 class="text-xl font-bold uppercase tracking-wide">Pemerintah Kabupaten Buleleng</h1>
                <h2 class="text-2xl font-extrabold uppercase tracking-wider">
                    {{ $instansi ? $instansi->nama_instansi : 'Kecamatan' }}
                </h2>
                <p class="text-sm mt-1">
                    {{ $instansi ? $instansi->alamat : 'Jalan ...' }}
                </p>
                <p class="text-xs">
                    Telepon: {{ $instansi ? $instansi->telepon : '-' }} | Email: {{ $instansi ? $instansi->email : '-' }}
                </p>
            </div>
            <div class="w-1/6"></div> </div>

        <div class="text-center mb-8">
            <h3 class="text-xl font-bold underline mb-1">SURAT TUGAS</h3>
            <p class="text-md">Nomor : {{ $spt->no_surat }}</p>
        </div>

        <div class="mb-6 leading-relaxed text-justify">
            <div class="flex mb-2">
                <div class="w-1/4 font-semibold">Dasar</div>
                <div class="w-4 text-center">:</div>
                <div class="w-3/4">{{ $spt->dasar_penugasan }}</div>
            </div>
        </div>

        <div class="text-center font-bold mb-4">MEMERINTAHKAN :</div>

        <div class="mb-6 leading-relaxed text-justify">
            <div class="flex mb-2">
                <div class="w-1/4 font-semibold">Kepada</div>
                <div class="w-4 text-center">:</div>
                <div class="w-3/4">
                    <table class="w-full text-left mb-2">
                        @foreach($spt->employees as $index => $pegawai)
                        <tr class="align-top">
                            <td class="w-6">{{ $index + 1 }}.</td>
                            <td class="w-24">Nama</td>
                            <td>: <b>{{ $pegawai->name }}</b></td>
                        </tr>
                        <tr class="align-top">
                            <td></td>
                            <td>NIP</td>
                            <td>: {{ $pegawai->nip ?? '-' }}</td>
                        </tr>
                        <tr class="align-top mb-2">
                            <td class="pb-2"></td>
                            <td class="pb-2">Jabatan</td>
                            <td class="pb-2">: {{ $pegawai->jabatan ?? '-' }}</td>
                        </tr>
                        @endforeach
                    </table>
                </div>
            </div>

            <div class="flex mb-2 mt-4">
                <div class="w-1/4 font-semibold">Untuk</div>
                <div class="w-4 text-center">:</div>
                <div class="w-3/4">{{ $spt->maksud_tujuan }}</div>
            </div>
            
            <div class="flex mb-2">
                <div class="w-1/4 font-semibold">Tempat</div>
                <div class="w-4 text-center">:</div>
                <div class="w-3/4">{{ $spt->tempat_tujuan }}</div>
            </div>
            
            <div class="flex mb-2">
                <div class="w-1/4 font-semibold">Waktu</div>
                <div class="w-4 text-center">:</div>
                <div class="w-3/4">
                    {{ \Carbon\Carbon::parse($spt->tgl_mulai)->translatedFormat('d F Y') }}
                    @if($spt->tgl_mulai != $spt->tgl_selesai)
                        s.d. {{ \Carbon\Carbon::parse($spt->tgl_selesai)->translatedFormat('d F Y') }}
                    @endif
                </div>
            </div>
        </div>

        <div class="mt-12 flex justify-end">
            <div class="w-64 text-center">
                <p class="mb-1">Ditetapkan di : Singaraja</p>
                <p class="mb-20">Pada Tanggal : {{ \Carbon\Carbon::now()->translatedFormat('d F Y') }}</p>
                
                <p class="font-bold underline mb-1">
                    {{ $instansi && $instansi->nama_camat ? $instansi->nama_camat : '( Nama Camat Belum Diatur )' }}
                </p>
                <p>NIP. {{ $instansi && $instansi->nip_camat ? $instansi->nip_camat : '..............................' }}</p>
            </div>
        </div>

    </div>

</body>
</html>