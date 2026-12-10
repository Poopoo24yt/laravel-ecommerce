<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;

class CartController extends Controller
{
    public function index()
    {
        $cart  = session('cart', []);
        $items = Product::whereIn('id', array_keys($cart))->get()->map(function ($p) use ($cart) {
            $p->cart_qty = $cart[$p->id];
            return $p;
        });

        $subtotal = $items->sum(fn ($p) => $p->price * $p->cart_qty);

        return view('cart', compact('items', 'subtotal'));
    }

    public function add(Request $request, Product $product)
    {
        $qty  = max(1, (int) $request->input('quantity', 1));
        $cart = session('cart', []);
        $cart[$product->id] = min(($cart[$product->id] ?? 0) + $qty, max($product->stock, 1));
        session(['cart' => $cart]);

        if ($request->boolean('buy')) {
            return redirect()->route('cart.index');
        }

        return back()->with('status', "“{$product->name}” was added to your bag.");
    }

    public function update(Request $request, Product $product)
    {
        $qty  = max(1, (int) $request->input('quantity', 1));
        $cart = session('cart', []);

        if (isset($cart[$product->id])) {
            $cart[$product->id] = min($qty, max($product->stock, 1));
            session(['cart' => $cart]);
        }

        return back();
    }

    public function remove(Product $product)
    {
        $cart = session('cart', []);
        unset($cart[$product->id]);
        session(['cart' => $cart]);

        return back()->with('status', 'Item removed from your bag.');
    }
}
