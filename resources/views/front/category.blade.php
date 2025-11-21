@extends('front.master') 

@section('content')

    {{-- NAVIGASI UTAMA (Navbar) --}}
    <nav id="Navbar" class="max-w-[1130px] mx-auto flex justify-between items-center mt-[30px]">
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
            
            {{-- TOMBOL DARK MODE TOGGLE --}}
            <button id="theme-toggle" type="button" class="w-10 h-10 flex items-center justify-center rounded-full ring-1 ring-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] transition-all duration-300 dark:ring-gray-700 dark:hover:ring-orange-500">
                
                {{-- Ikon Bulan (Default terlihat di mode Light) --}}
                <img id="theme-toggle-dark-icon" class="w-5 h-5 hidden" src="{{ asset('assets/images/icons/moon.svg') }}" alt="Dark Mode">
                
                {{-- Ikon Matahari (Default tersembunyi di mode Dark) --}}
                <img id="theme-toggle-light-icon" class="w-5 h-5 hidden" src="{{ asset('assets/images/icons/sun.svg') }}" alt="Light Mode">
            </button>
            
            {{-- Tombol Upgrade Pro --}}
            <a href=""
                class="rounded-full p-[12px_22px] flex gap-[10px] font-semibold transition-all duration-300 border border-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] dark:border-gray-700 dark:text-white">Upgrade
                Pro</a>
            
            {{-- Tombol Post Ads --}}
            <a href=""
                class="rounded-full p-[12px_22px] flex gap-[10px] font-bold transition-all duration-300 bg-[#FF6B18] text-white hover:shadow-[0_10px_20px_0_#FF6B1880]">
                <div class="flex w-6 h-6 shrink-0">
                    <img src="{{ asset('assets/images/icons/favorite-chart.svg') }}" alt="icon" />
                </div>
                <span>Post Ads</span>
            </a>
        </div>
    </nav>
    
    {{-- NAVIGASI KATEGORI --}}
    <nav id="Category" class="max-w-[1130px] mx-auto flex justify-center items-center gap-4 mt-[30px]">
        @foreach ($categories as $item_category)
            <a href="{{ route('front.category', $item_category->slug) }}" 
                class="rounded-full p-[12px_22px] flex gap-[10px] font-semibold transition-all duration-300 border border-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] dark:border-gray-700 dark:text-white">
                <div class="flex w-6 h-6 shrink-0">
                    <img src="{{ Storage::url($item_category->icon) }}" alt="icon" />
                </div>
                <span>{{ $item_category->name }}</span>
            </a>
        @endforeach
    </nav>

    {{-- SECTION HASIL KATEGORI --}}
    <section id="Category-result" class="max-w-[1130px] mx-auto flex items-center flex-col gap-[30px] mt-[70px]">
        <h1 class="text-4xl leading-[45px] font-bold text-center dark:text-white">
            Explore Our <br />
            {{ $category->name }} News
        </h1>
        
        <div id="search-cards" class="grid grid-cols-3 gap-[30px]">
            @forelse ($articles as $article)
                <a href="{{ route('front.details', $article->slug) }}" class="card">
                    <div
                        class="flex flex-col gap-4 p-[26px_20px] transition-all duration-300 ring-1 ring-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] rounded-[20px] overflow-hidden bg-white dark:bg-gray-800 dark:ring-gray-700 dark:hover:ring-[#FF6B18]">
                        
                        <div class="thumbnail-container h-[200px] relative rounded-[20px] overflow-hidden">
                            <div
                                class="badge absolute left-5 top-5 bottom-auto right-auto flex p-[8px_18px] bg-white rounded-[50px]">
                                <p class="text-xs leading-[18px] font-bold uppercase dark:text-gray-900">{{ $article->category->name }}</p>
                            </div>
                            <img src="{{ Storage::url($article->thumbnail) }}" alt="thumbnail photo"
                                class="object-cover w-full h-full" />
                        </div>
                        
                        <div class="flex flex-col gap-[6px]">
                            <h3 class="text-lg leading-[27px] font-bold dark:text-white">
                                {{ substr($article->name, 0, 55) }}{{ strlen($article->name) > 55 ? '...':''}}
                            </h3>
                            <p class="text-sm leading-[21px] text-[#A3A6AE]">
                                {{ $article->created_at->format('M d,Y') }}
                            </p>
                        </div>
                    </div>
                </a>
            @empty
                <p class="col-span-3 text-center dark:text-gray-400">belum ada berita kategori {{ $category->name }}</p>
            @endforelse
        </div>

        {{-- TAUTAN PAGINATION --}}
        <div class="mt-12">
            {{ $articles->links() }} 
        </div>
    </section>
    
    {{-- SECTION ADVERTISEMENT --}}
    <section id="Advertisement" class="max-w-[1130px] mx-auto flex justify-center mt-[70px]">
        @isset($bannerads)
            <div class="flex flex-col gap-3 shrink-0 w-fit">
                <a href="{{ $bannerads->link }}">
                    <div class="w-[900px] h-[120px] flex shrink-0 border border-[#EEF0F7] rounded-2xl overflow-hidden dark:border-gray-700">
                        <img src="{{ Storage::url($bannerads->thumbnail) }}" class="object-cover w-full h-full" alt="ads" />
                    </div>
                </a>
                <p class="font-medium text-sm leading-[21px] text-[#A3A6AE] flex gap-1">
                    Our Advertisement <a href="#" class="w-[18px] h-[18px]"><img src="{{ asset('assets/images/icons/message-question.svg') }} " alt="icon" /></a>
                </p>
            </div>
        @endisset
    </section>

@endsection