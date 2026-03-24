<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('properties', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('user_id'); // صاحب العقار
            $table->string('type');
            $table->integer('rooms')->nullable();
            $table->integer('price')->nullable();
            $table->string('location');
            $table->integer('area')->nullable();
            $table->string('property_for'); // للبيع أو للإيجار
            $table->timestamps();

            // مفتاح يربط بـ users
            $table->foreign('user_id')->references('id')->on('users')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('properties');
    }
};
