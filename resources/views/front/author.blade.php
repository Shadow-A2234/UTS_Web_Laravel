@extends('front.master')

@section('content')

    <section id="author" class="max-w-[1130px] mx-auto flex items-center flex-col gap-[30px] mt-[70px]">
        <div id="title" class="flex items-center gap-[30px]">
            {{-- Judul dan Teks Utama mendukung Dark Mode --}}
            <h1 class="text-4xl leading-[45px] font-bold dark:text-white">Author News</h1>
            <h1 class="text-4xl leading-[45px] font-bold dark:text-white">/</h1>
            
            <div class="flex items-center gap-3">
                <div class="w-[60px] h-[60px] flex shrink-0 rounded-full overflow-hidden">
                    {{-- Pastikan author->avatar ada sebelum diakses --}}
                    @isset($author->avatar)
                        <img src="{{ Storage::url($author->avatar) }}" alt="profile photo" class="object-cover w-full h-full" />
                    @else
                        {{-- Placeholder jika avatar tidak ada --}}
                        <div class="w-full h-full bg-gray-300 dark:bg-gray-700 flex items-center justify-center text-xs font-bold text-gray-700">NA</div>
                    @endisset
                </div>
                <div class="flex flex-col">
                    {{-- Nama Penulis (mendukung Dark Mode) --}}
                    <p class="text-lg leading-[27px] font-semibold dark:text-white">{{ $author->name }}</p>
                    {{-- Pekerjaan Penulis (mendukung Dark Mode) --}}
                    <span class="text-[#A3A6AE] dark:text-gray-400">{{ $author->occopation }}</span>
                </div>
            </div>
        </div>
        
        <div id="content-cards" class="grid grid-cols-3 gap-[30px]">

            {{-- PERBAIKAN: Menggunakan ?? [] untuk mencegah error jika $author->articles adalah null --}}
            @forelse ($author->articles ?? [] as $article)
            <a href="{{ route('front.details', $article->slug) }}" class="card">
                <div
                    {{-- Kartu Artikel: Latar Belakang dan Border Dark Mode --}}
                    class="flex flex-col gap-4 p-[26px_20px] transition-all duration-300 ring-1 ring-[#EEF0F7] hover:ring-2 hover:ring-[#FF6B18] rounded-[20px] overflow-hidden bg-white dark:bg-gray-800 dark:ring-gray-700 dark:hover:ring-[#FF6B18]">
                    
                    <div class="thumbnail-container h-[200px] relative rounded-[20px] overflow-hidden">
                        <div
                            class="badge absolute left-5 top-5 bottom-auto right-auto flex p-[8px_18px] bg-white rounded-[50px]">
                            {{-- Teks badge di mode gelap tetap gelap --}}
                            <p class="text-xs leading-[18px] font-bold uppercase dark:text-gray-900">{{ $article->category->name }}</p>
                        </div>
                        <img src="{{ Storage::url($article->thumbnail) }}" alt="thumbnail photo"
                            class="object-cover w-full h-full" />
                    </div>
                    
                    <div class="flex flex-col gap-[6px]">
                        {{-- Judul Artikel (mendukung Dark Mode) --}}
                        <h3 class="text-lg leading-[27px] font-bold dark:text-white">
                            {{ substr($article->name, 0, 55) }}{{ strlen($article->name) > 55 ? '...':''}}
                        </h3>
                        {{-- Tanggal (mendukung Dark Mode) --}}
                        <p class="text-sm leading-[21px] text-[#A3A6AE] dark:text-gray-400">
                            {{ $article->created_at->format('M d, Y') }}
                        </p>
                    </div>
                </div>
            </a>
            @empty
                {{-- PESAN KOSONG DAN TOMBOL KEMBALI (Perbaikan Logika & Teks) --}}
                <div class="col-span-3 text-center flex flex-col items-center gap-4 py-12">
                    {{-- Perbaikan Teks: Menghilangkan salah ketik --}}
                    <p class="text-xl font-semibold dark:text-gray-400">Penulis ini belum mempublikasikan artikel.</p>
                    
                    {{-- Tambahan: Tombol kembali ke Beranda --}}
                    <a href="{{ route('front.index') }}" 
                        class="rounded-full p-[12px_22px] flex gap-[10px] font-bold transition-all duration-300 bg-[#FF6B18] text-white hover:shadow-[0_10px_20px_0_#FF6B1880] dark:bg-orange-600">
                        Kembali ke Beranda
                    </a>
                </div>
            @endforelse
        </div>
    </section>

    {{-- SECTION ADVERTISEMENT --}}
    <section id="Advertisement" class="max-w-[1130px] mx-auto flex justify-center mt-[70px]">
        {{-- PERBAIKAN UTAMA: Tambahkan @isset untuk menghindari error 'Attempt to read property "link" on null' --}}
        @isset($bannerads)
            <div class="flex flex-col gap-3 shrink-0 w-fit">
                <a href="{{ $bannerads->link }}">
                    <div class="w-[900px] h-[120px] flex shrink-0 border border-[#EEF0F7] rounded-2xl overflow-hidden dark:border-gray-700">
                        <img src="{{ Storage::url($bannerads->thumbnail) }}" class="object-cover w-full h-full" alt="ads" />
                    </div>
                </a>
                {{-- Teks Iklan (mendukung Dark Mode) --}}
                <p class="font-medium text-sm leading-[21px] text-[#A3A6AE] flex gap-1 dark:text-gray-400">
                    Our Advertisement <a href="#" class="w-[18px] h-[18px]"><img src="{{ asset('assets/images/icons/message-question.svg') }} " alt="icon" /></a>
                </p>
            </div>
        @endisset
    </section>

@endsection