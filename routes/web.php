<?php

use App\Http\Controllers\Admin\ProductController as AdminProductController;
use App\Http\Controllers\CartController;
use App\Http\Controllers\StoreController;
use Illuminate\Support\Facades\Route;


Route::get('/', [StoreController::class, 'home'])->name('home');
Route::get('/books', [StoreController::class, 'catalog'])->name('catalog');
Route::get('/books/{product}', [StoreController::class, 'show'])->name('products.show');


Route::get('/cart', [CartController::class, 'index'])->name('cart.index');
Route::post('/cart/{product}', [CartController::class, 'add'])->name('cart.add');
Route::patch('/cart/{product}', [CartController::class, 'update'])->name('cart.update');
Route::delete('/cart/{product}', [CartController::class, 'remove'])->name('cart.remove');


Route::prefix('admin')->name('admin.')->group(function () {
    Route::resource('products', AdminProductController::class)->except('show');
});
