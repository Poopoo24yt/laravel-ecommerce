<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Category extends Model
{
    protected $fillable = ['name'];

    public function products(): HasMany
    {
        return $this->hasMany(Product::class);
    }

    /** Newest product that has a cover image (used for the homepage category tiles). */
    public function coverProduct(): HasOne
    {
        return $this->hasOne(Product::class)->whereNotNull('image')->latestOfMany();
    }
}
