<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Portal Informasi Kecamatan</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans antialiased text-gray-900 p-6 md:p-12 min-h-screen">

    <div class="max-w-4xl mx-auto">
        
        <div class="flex justify-between items-center mb-8">
            
            <div class="flex items-center gap-4">
                @if($instansi && $instansi->logo)
                    <img src="{{ asset('storage/' . $instansi->logo) }}" 
                         alt="Logo Instansi" 
                         class="h-16 w-auto object-contain drop-shadow-sm">
                @else
                    <div class="h-16 w-16 bg-blue-100 rounded-full flex items-center justify-center text-blue-600">
                        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                        </svg>
                    </div>
                @endif
                
                <div>
                    <h1 class="text-2xl md:text-3xl font-bold text-gray-800">
                        {{ $instansi ? $instansi->nama_instansi : 'Satu Data Kecamatan' }}
                    </h1>
                    <p class="text-sm md:text-base text-gray-600">
                        {{ $instansi && $instansi->alamat ? $instansi->alamat : 'Portal Informasi & Arsip Digital' }}
                    </p>
                </div>
            </div>

            <a href="/admin" class="hidden md:inline-block bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-6 rounded-lg shadow transition">
                Login Admin
            </a>
        </div>

        <div class="bg-white rounded-xl shadow-lg overflow-hidden border border-gray-100">
            <div class="bg-gradient-to-r from-blue-600 to-blue-500 px-6 py-4">
                <h2 class="text-xl font-bold text-white flex items-center">
                    <svg class="w-6 h-6 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                    </svg>
                    Jadwal Kegiatan Mendatang
                </h2>
            </div>

            <div class="p-0 sm:p-2">
                @if($kegiatan->isEmpty())
                    <div class="p-8 text-center text-gray-500">
                        <p>Belum ada jadwal kegiatan dalam waktu dekat.</p>
                    </div>
                @else
                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse">
                            <thead>
                                <tr class="bg-gray-50 text-gray-600 text-sm uppercase tracking-wider">
                                    <th class="py-4 px-6 font-semibold">Tanggal</th>
                                    <th class="py-4 px-6 font-semibold">Kegiatan / Acara</th>
                                    <th class="py-4 px-6 font-semibold">Penyelenggara</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-gray-100">
                                @foreach($kegiatan as $item)
                                    <tr class="hover:bg-blue-50 transition duration-150">
                                        <td class="py-4 px-6 whitespace-nowrap">
                                            @if($item->tgl_kegiatan->isToday())
                                                <span class="inline-block bg-red-100 text-red-700 text-xs px-3 py-1 rounded-full font-bold animate-pulse">
                                                    Hari Ini
                                                </span>
                                            @else
                                                <span class="text-gray-800 font-medium">
                                                    {{ $item->tgl_kegiatan->format('d M Y') }}
                                                </span>
                                            @endif
                                        </td>
                                        <td class="py-4 px-6 text-gray-800 font-medium">
                                            {{ $item->perihal }}
                                        </td>
                                        <td class="py-4 px-6 text-gray-600">
                                            {{ $item->pengirim }}
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                @endif
            </div>
        </div>

    </div>

</body>
</html>