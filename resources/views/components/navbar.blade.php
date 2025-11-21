{{-- NAVIGASI UTAMA (Hanya ada di sini) --}}
<nav id="Navbar" class="max-w-[1130px] mx-auto flex justify-between items-center mt-[30px] p-4">
    <div class="logo-container flex gap-[30px] items-center">
        <a href="{{ route('front.index') }}" class="flex shrink-0">
            <img src="{{ asset('assets/images/logos/logo.png') }}" alt="logo" class="h-[60px] w-auto"/>
        </a>
        <div class="h-12 border border-[#E8EBF4] dark:border-gray-700"></div> 
        
        {{-- FORM PENCARIAN --}}
        <form action="{{ route('front.search') }}" method="GET"
            class="w-[450px] flex items-center rounded-full border border-[#E8EBF4] p-[12px_20px] gap-[10px] focus-within:ring-2 focus-within:ring-[#FF6B18] transition-all duration-300 dark:bg-gray-800 dark:border-gray-700">
            <button type="submit" class="flex w-5 h-5 shrink-0">
                <img src="{{ asset('assets/images/icons/search-normal.svg') }}" alt="icon" />
            </button>
            <input type="text" name="keyword" id="keyword"
                class="appearance-none outline-none w-full font-semibold placeholder:font-normal placeholder:text-[#A3A6AE] dark:bg-gray-800 dark:text-white"
                placeholder="Search hot trendy news today..." />
        </form>
    </div>
    
    <div class="flex items-center gap-3">
        
        {{-- TOMBOL DARK MODE TOGGLE (Satu-satunya tombol) --}}
        <button id="theme-toggle" type="button" class="w-10 h-10 flex items-center justify-center rounded-full ring-1 ring-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] transition-all duration-300 dark:ring-gray-700 dark:hover:ring-orange-500">
            
            {{-- Ikon Bulan --}}
            <img id="theme-toggle-dark-icon" class="w-5 h-5 hidden" src="{{ asset('assets/images/icons/moon.svg') }}" alt="Dark Mode">
            
            {{-- Ikon Matahari --}}
            <img id="theme-toggle-light-icon" class="w-5 h-5 hidden" src="{{ asset('assets/images/icons/sun.svg') }}" alt="Light Mode">
        </button>
        
        {{-- Tombol Upgrade Pro --}}
        <a href=""
            class="rounded-full p-[12px_22px] flex gap-[10px] font-semibold transition-all duration-300 border border-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] dark:bg-gray-800 dark:border-gray-700 dark:text-white">Upgrade
            Pro</a>
        
        {{-- Tombol Post Ads --}}
        <a href=""
            class="rounded-full p-[12px_22px] flex gap-[10px] font-bold transition-all duration-300 bg-[#FF6B18] text-white hover:shadow-[0_10px_20px_0_#FF6B1880] dark:bg-orange-600">
            <div class="flex w-6 h-6 shrink-0">
                <img src="{{ asset('assets/images/icons/favorite-chart.svg') }}" alt="icon" />
            </div>
            <span>Post Ads</span>
        </a>
    </div>
</nav>

{{-- NAVIGASI KATEGORI (Hanya muncul jika variabel $categories ada) --}}
@if(isset($categories))
    <nav id="Category" class="max-w-[1130px] mx-auto flex justify-center items-center gap-4 mt-[30px] pb-4">
        @foreach ($categories as $item_category)
            <a href="{{ route('front.category', $item_category->slug) }}" 
                class="rounded-full p-[12px_22px] flex gap-[10px] font-semibold transition-all duration-300 border border-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] dark:bg-gray-800 dark:border-gray-700 dark:text-white">
                <div class="flex w-6 h-6 shrink-0">
                    <img src="{{ Storage::url($item_category->icon) }}" alt="icon" /> 
                </div>
                <span>{{ $item_category->name }}</span>
            </a>
        @endforeach
    </nav>
@endif