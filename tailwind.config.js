/** @type {import('tailwindcss').Config} */
export default {
    // PENTING: Untuk mengaktifkan Dark Mode berbasis class
    darkMode: 'class', 
    content: [
        './vendor/laravel/framework/src/Illuminate/Pagination/resources/views/*.blade.php',
        './storage/framework/views/*.php',
        // Harus ada untuk memproses file Blade Anda
        './resources/**/*.blade.php', 
        './resources/**/*.js',
        './resources/**/*.vue',
    ],
    theme: {
        extend: {},
    },
    plugins: [],
};