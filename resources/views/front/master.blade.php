<!DOCTYPE html>
<html lang="en" class="light"> 
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>News Portal</title> 

        @stack('before-styles')
        
        {{-- PENTING: Gunakan @vite untuk memuat aset yang dikompilasi oleh NPM --}}
        @vite(['resources/css/app.css', 'resources/js/app.js'])

        {{-- Hapus atau komentari link CSS statis lama (output.css/main.css) --}}
        
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />
        @stack('after-styles')
        
        {{-- PENTING: Tambahkan transisi dan kelas dasar untuk Dark Mode pada BODY --}}
        <style>
            html {
                transition: background-color 300ms, color 300ms;
            }
            /* Menambahkan gaya default untuk body di mode terang dan gelap */
            body {
                @apply bg-white dark:bg-gray-900 text-gray-900 dark:text-gray-100;
            }
        </style>

    </head>

    <body>
        
        @yield('content')

        @stack('before-scripts')

        {{-- LOGIKA JAVASCRIPT DARK MODE (Dipastikan Benar) --}}
        <script>
            document.addEventListener('DOMContentLoaded', () => {
                const themeToggle = document.getElementById('theme-toggle');
                const themeToggleDarkIcon = document.getElementById('theme-toggle-dark-icon');
                const themeToggleLightIcon = document.getElementById('theme-toggle-light-icon');
                const htmlElement = document.documentElement;

                // --- Pengecekan Awal Saat Halaman Dimuat ---
                let theme = localStorage.getItem('color-theme');

                if (!theme) {
                    theme = window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
                }

                // Terapkan tema yang ditemukan
                if (theme === 'dark') {
                    htmlElement.classList.add('dark');
                    htmlElement.classList.remove('light');
                    themeToggleLightIcon?.classList.remove('hidden'); 
                    themeToggleDarkIcon?.classList.add('hidden');
                } else {
                    htmlElement.classList.remove('dark');
                    htmlElement.classList.add('light');
                    themeToggleDarkIcon?.classList.remove('hidden'); 
                    themeToggleLightIcon?.classList.add('hidden');
                }

                // --- Event Listener Tombol Toggle ---
                themeToggle?.addEventListener('click', function() {
                    // Toggle ikon
                    themeToggleDarkIcon?.classList.toggle('hidden');
                    themeToggleLightIcon?.classList.toggle('hidden');

                    // Ganti mode dan simpan preferensi
                    if (htmlElement.classList.contains('dark')) {
                        htmlElement.classList.remove('dark');
                        htmlElement.classList.add('light');
                        localStorage.setItem('color-theme', 'light');
                    } else {
                        htmlElement.classList.remove('light');
                        htmlElement.classList.add('dark');
                        localStorage.setItem('color-theme', 'dark');
                    }
                });
            });
        </script>

        @stack('after-scripts')

    </body>
</html>