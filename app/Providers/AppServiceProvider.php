<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
// 1. Tambahkan dua baris use ini di bagian atas
use Filament\Http\Responses\Auth\Contracts\LogoutResponse;
use Illuminate\Http\RedirectResponse;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        // 2. Tambahkan blok kode ini di dalam fungsi register()
        $this->app->bind(LogoutResponse::class, function () {
            return new class implements LogoutResponse {
                public function toResponse($request): RedirectResponse
                {
                    // Mengarahkan (redirect) ke halaman utama frontend
                    return redirect()->to('/'); 
                }
            };
        });
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        //
    }
}
