@php
    // Memanggil data instansi secara aman
    $instansi = \App\Models\Instansi::first();
@endphp

<div class="flex items-center gap-2">
    @if($instansi && $instansi->logo)
        <img src="{{ asset('storage/' . $instansi->logo) }}" alt="Logo" class="h-10 w-auto object-contain">
    @endif
    
    <span class="text-xl font-bold leading-tight tracking-tight text-gray-950 dark:text-white">
        {{ $instansi ? $instansi->singkatan : 'Satu Data' }}
    </span>
</div>