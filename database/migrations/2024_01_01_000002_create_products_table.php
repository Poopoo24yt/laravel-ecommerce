<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('products', function (Blueprint $table) {
            $table->id();
            $table->foreignId('category_id')->nullable()->constrained()->nullOnDelete();
            $table->string('name');
            $table->string('author');
            $table->string('isbn', 20)->nullable();
            $table->string('format', 30)->default('Paperback');   // Paperback / Hardcover / eBook ...
            $table->unsignedSmallInteger('pages')->nullable();
            $table->decimal('price', 10, 2);
            $table->unsignedInteger('stock')->default(0);
            $table->string('badge', 30)->nullable();               // Bestseller / New arrival
            $table->decimal('rating', 2, 1)->nullable();           // optional, e.g. 4.8
            $table->unsignedInteger('reviews_count')->default(0);
            $table->text('description')->nullable();
            $table->string('image')->nullable();                   // path inside storage/app/public, e.g. products/abc.jpg
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('products');
    }
};
