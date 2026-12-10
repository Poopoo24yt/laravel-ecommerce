<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        
        foreach ([
            'Fiction', 'Non-Fiction', 'Fantasy', 'Romance',
            'Mystery & Thriller', 'Science & Tech', 'Self-Help', "Children's",
        ] as $name) {
            Category::firstOrCreate(['name' => $name]);
        }
    }
}
