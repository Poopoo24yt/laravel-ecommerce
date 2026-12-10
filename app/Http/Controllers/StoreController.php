<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Http\Request;

class StoreController extends Controller
{
    public function home()
    {
        $categories = Category::with('coverProduct')->orderBy('name')->take(4)->get();

        $featured = Product::orderByRaw("badge = 'Bestseller' desc")
            ->latest()
            ->take(4)
            ->get();

        return view('home', compact('categories', 'featured'));
    }

    public function catalog(Request $request)
    {
        $request->validate([
            'q'          => 'nullable|string|max:100',
            'category'   => 'nullable|array',
            'category.*' => 'integer',
            'min'        => 'nullable|numeric|min:0',
            'max'        => 'nullable|numeric|min:0',
            'sort'       => 'nullable|in:popular,newest,price_asc,price_desc,title',
        ]);

        $query = Product::with('category');

        if ($q = $request->q) {
            $query->where(function ($w) use ($q) {
                $w->where('name', 'like', "%{$q}%")
                  ->orWhere('author', 'like', "%{$q}%")
                  ->orWhere('isbn', 'like', "%{$q}%");
            });
        }
        if ($request->filled('category')) {
            $query->whereIn('category_id', $request->category);
        }
        if ($request->filled('min')) {
            $query->where('price', '>=', $request->min);
        }
        if ($request->filled('max')) {
            $query->where('price', '<=', $request->max);
        }

        match ($request->input('sort', 'popular')) {
            'newest'     => $query->latest(),
            'price_asc'  => $query->orderBy('price'),
            'price_desc' => $query->orderByDesc('price'),
            'title'      => $query->orderBy('name'),
            default      => $query->orderByRaw("badge = 'Bestseller' desc")->orderByDesc('reviews_count')->latest(),
        };

        $products   = $query->paginate(12)->withQueryString();
        $categories = Category::withCount('products')->orderBy('name')->get();
        $maxPrice   = (int) ceil((Product::max('price') ?? 1000) / 100) * 100;

        return view('catalog', [
            'products'   => $products,
            'categories' => $categories,
            'total'      => Product::count(),
            'maxPrice'   => $maxPrice,
        ]);
    }

    public function show(Product $product)
    {
        $related = Product::where('category_id', $product->category_id)
            ->whereKeyNot($product->id)
            ->inRandomOrder()
            ->take(4)
            ->get();

        return view('product', compact('product', 'related'));
    }
}
