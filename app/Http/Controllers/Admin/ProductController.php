<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProductController extends Controller
{
    private function rules(bool $imageRequired): array
    {
        return [
            'category_id' => 'required|exists:categories,id',
            'name'        => 'required|string|max:255',
            'author'      => 'required|string|max:255',
            'isbn'        => 'nullable|string|max:20',
            'format'      => 'required|string|max:30',
            'pages'       => 'nullable|integer|min:1|max:65000',
            'price'       => 'required|numeric|min:0|max:99999999',
            'stock'       => 'required|integer|min:0',
            'badge'       => 'nullable|in:Bestseller,New arrival',
            'description' => 'nullable|string|max:5000',
            'image'       => ($imageRequired ? 'required' : 'nullable') . '|image|mimes:jpg,jpeg,png,webp|max:4096',
        ];
    }

    /** READ (list) */
    public function index(Request $request)
    {
        $products = Product::with('category')
            ->when($request->q, fn ($q, $s) => $q->where('name', 'like', "%{$s}%")->orWhere('author', 'like', "%{$s}%"))
            ->latest()
            ->paginate(15)
            ->withQueryString();

        return view('admin.products.index', ['products' => $products, 'count' => Product::count()]);
    }

    /** CREATE (form) */
    public function create()
    {
        return view('admin.products.create', [
            'product'    => new Product(['format' => 'Paperback', 'stock' => 10]),
            'categories' => Category::orderBy('name')->get(),
        ]);
    }

    /** CREATE (save + image upload) */
    public function store(Request $request)
    {
        $data = $request->validate($this->rules(true));

        // stored in storage/app/public/products  ->  public/storage/products
        $data['image'] = $request->file('image')->store('products', 'public');

        Product::create($data);

        if ($request->has('another')) {
            return redirect()->route('admin.products.create')
                ->withInput($request->only('category_id', 'format'))
                ->with('status', 'Product added successfully.');
        }

        return redirect()->route('admin.products.index')->with('status', 'Product added successfully.');
    }

    /** UPDATE (form) */
    public function edit(Product $product)
    {
        return view('admin.products.edit', [
            'product'    => $product,
            'categories' => Category::orderBy('name')->get(),
        ]);
    }

    /** UPDATE (save, optional new image) */
    public function update(Request $request, Product $product)
    {
        $data = $request->validate($this->rules(false));

        if ($request->hasFile('image')) {
            if ($product->image) {
                Storage::disk('public')->delete($product->image);
            }
            $data['image'] = $request->file('image')->store('products', 'public');
        } else {
            unset($data['image']);
        }

        $product->update($data);

        return redirect()->route('admin.products.index')->with('status', 'Product updated successfully.');
    }

    /** DELETE (also removes the image file) */
    public function destroy(Product $product)
    {
        if ($product->image) {
            Storage::disk('public')->delete($product->image);
        }
        $product->delete();

        return redirect()->route('admin.products.index')->with('status', 'Product deleted successfully.');
    }
}
