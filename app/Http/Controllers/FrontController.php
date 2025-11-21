<?php

namespace App\Http\Controllers;

use App\Models\ArticleNews;
use App\Models\Author;
use App\Models\BannerAdvertisment;
use App\Models\Category;
use Illuminate\Http\Request;

class FrontController extends Controller
{
    // Mengambil data untuk Home Page
    public function index()
    {
        $categories = Category::all();

        // Mengambil 3 Artikel Terbaru Non-Featured (Up-to-date)
        $articles = ArticleNews::with('category')->where('is_featured', 'not_featured')->latest()->take(3)->get();

        // Mengambil 3 Artikel Featured secara Acak (Carousel Featured)
        $featured_articles = ArticleNews::with('category')->where('is_featured', 'featured')->inRandomOrder()->take(3)->get();

        // Mengambil semua Author dan menghitung jumlah artikel mereka
        $authors = Author::withCount('news')->get();

        // Mengambil 1 Banner Iklan Acak (Wide Banner)
        $bannerads = BannerAdvertisment::where('is_active', 'active')->where('type', 'banner')->inRandomOrder()->first();

        // --- QUERY UNTUK SECTION LATEST ENTERTAINMENT (SOLUSI MULTI-KATEGORI) ---
        // PENTING: Ganti dengan nama kategori yang benar di database Anda.
        $entertainmentCategoryNames = ['Anime', 'Gaming', 'Cyber']; 

        // 1. Dapatkan Objek Kategori untuk Link "Explore All" (Kita ambil yang pertama: Anime)
        $entertainmentCategory = Category::where('name', $entertainmentCategoryNames[0])->first();
        $entertainment_slug = $entertainmentCategory ? $entertainmentCategory->slug : '#';

        // 2. Mengambil 6 Artikel Entertainment Non-Featured Terbaru (Untuk Daftar Kanan)
        $entertainment_articles = collect();
        if ($entertainmentCategory) {
            $entertainment_articles = ArticleNews::with('category')
                ->whereHas('category', function ($query) use ($entertainmentCategoryNames) {
                    $query->whereIn('name', $entertainmentCategoryNames); 
                })
                ->where('is_featured', 'not_featured')
                ->latest()
                ->take(6)
                ->get();
        }

        // 3. Mengambil 1 Artikel Featured Entertainment Acak (Untuk Kotak Besar Kiri)
        $entertainment_featured_articles = null;
        if ($entertainmentCategory) {
            $entertainment_featured_articles = ArticleNews::with('category')
                ->whereHas('category', function ($query) use ($entertainmentCategoryNames) {
                    $query->whereIn('name', $entertainmentCategoryNames); 
                })
                ->where('is_featured', 'featured')
                ->inRandomOrder()
                ->first();
        }

        return view('front.index', compact(
            'entertainment_featured_articles', 
            'entertainment_articles', 
            'categories', 
            'articles', 
            'authors', 
            'featured_articles', 
            'bannerads',
            'entertainment_slug' // Variabel untuk link "Explore All"
        ));
    }

    // Mengambil data untuk Category Page (PERBAIKAN: Menambahkan Pagination)
    public function category(Category $category)
    {
        $categories = Category::all();
        $bannerads = BannerAdvertisment::where('is_active', 'active')->where('type', 'banner')->inRandomOrder()->first();

        // Memuat SEMUA artikel dalam kategori ini dengan pagination
        $articles = ArticleNews::with('category')
            ->where('category_id', $category->id)
            ->latest()
            ->paginate(9); 
        
        return view('front.category', compact('category', 'categories', 'bannerads', 'articles')); // Kirim variabel $articles
    }

    // Mengambil data untuk Author Page
    public function author(Author $author)
    {
        $categories = Category::all();
        $bannerads = BannerAdvertisment::where('is_active', 'active')->where('type', 'banner')->inRandomOrder()->first();
        return view('front.author', compact('categories', 'author', 'bannerads'));
    }

    // Mengambil data untuk Search Page
    public function search(Request $request)
    {
        $request->validate(['keyword' => ['required', 'string', 'max:255']]);
        $categories = Category::all();
        $keyword = $request->keyword;
        $articles = ArticleNews::with(['category', 'author'])->where('name', 'like', '%' . $keyword . '%')->paginate(6);
        return view('front.search', compact('articles', 'keyword', 'categories'));
    }

    // Mengambil data untuk Details Page
    public function details(ArticleNews $articleNews)
    {
        $categories = Category::all();
        $articles = ArticleNews::with('category')->where('is_featured', 'not_featured')->where('id', '!=', $articleNews->id)->latest()->take(3)->get();
        $bannerads = BannerAdvertisment::where('is_active', 'active')->where('type', 'banner')->inRandomOrder()->first();
        $square_ads = BannerAdvertisment::where('type', 'square')->where('is_active', 'active')->inRandomOrder()->take(2)->get();
        $square_ads_1 = $square_ads->get(0);
        $square_ads_2 = $square_ads->get(1);
        $author_news = ArticleNews::where('author_id', $articleNews->author_id)->where('id', '!=', $articleNews->id)->inRandomOrder()->get();
        return view('front.details', compact('author_news', 'square_ads_1', 'square_ads_2', 'articleNews', 'categories', 'articles', 'bannerads'));
    }
}