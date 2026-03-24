<?php

namespace Database\Seeders;

use App\Models\Property;
use App\Models\User;
// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        Property::create([
            'type' => 'Villa',
            'rooms' => 7,
            'location' => 'location 1',
            'area' => 90,
            'property_for' => 'sale',
            'price' => 75000,
            'user_id' => 4,
        ]);

        Property::create([
            'type' => 'Villa',
            'rooms' => 8,
            'location' => 'location 2',
            'area' => 150,
            'property_for' => 'Rent',
            'price' => 23000,
            'user_id' => 5,
        ]);

        Property::create([
            'type' => 'Villa',
            'rooms' => 7,
            'location' => 'location 3',
            'area' => 160,
            'property_for' => 'Sale',
            'price' => 130000,
            'user_id' => 1,
        ]);

                Property::create([
            'type' => 'Villa',
            'rooms' => 6,
            'location' => 'location 4',
            'area' => 100,
            'property_for' => 'Sale',
            'price' => 103000,
            'user_id' => 2,
        ]);

                Property::create([
            'type' => 'Office',
            'rooms' => 1,
            'location' => 'location 3',
            'area' => 60,
            'property_for' => 'sale',
            'price' => 66000,
            'user_id' => 4,
        ]);

                Property::create([
            'type' => 'Office',
            'rooms' => 1,
            'location' => 'location 2',
            'area' => 50,
            'property_for' => 'Rent',
            'price' => 1500,
            'user_id' => 5,
        ]);

                Property::create([
            'type' => 'Office',
            'rooms' => 1,
            'location' => 'location 1',
            'area' => 50,
            'property_for' => 'Rent',
            'price' => 2500,
            'user_id' => 6,
        ]);

                Property::create([
            'type' => 'Office',
            'rooms' => 1,
            'location' => 'location 4',
            'area' => 42,
            'property_for' => 'Rent',
            'price' => 3000,
            'user_id' => 2,
        ]);


    }
}
