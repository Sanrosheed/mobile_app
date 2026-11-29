<?php

namespace Database\Seeders;

use App\Models\Item;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        Item::create([
            'title' => 'Learn Flutter widgets',
            'description' => 'Go through StatelessWidget, StatefulWidget and basic layouts.',
            'category' => 'Flutter',
        ]);

        Item::create([
            'title' => 'Laravel migrations',
            'description' => 'Practice creating tables and running migrations.',
            'category' => 'Laravel',
        ]);

        Item::create([
            'title' => 'REST API basics',
            'description' => 'Understand GET and POST requests and HTTP status codes.',
            'category' => 'API',
        ]);
    }
}
