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
        Schema::create('attribute_options', function (Blueprint $table) {
            $table->id();
            $table->foreignId('attribute_id')->constrained()->cascadeOnDelete();
            $table->string('name', 100);                           // Merah, XL, 32GB
            $table->decimal('price_adjustment', 15, 2)->default(0); // 0 = included, >0 = upgrade
            $table->decimal('cost_adjustment', 15, 2)->default(0);
            $table->boolean('is_default')->default(false);          // the "included" option
            $table->boolean('is_premium')->default(false);          // premium badge in UI
            $table->integer('sort_order')->default(0);
            $table->timestamps();
            $table->index(['attribute_id', 'sort_order']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('attribute_options');
    }
};
