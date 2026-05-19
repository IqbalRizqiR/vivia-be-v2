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
        Schema::create('products', function (Blueprint $table) {
            $table->id();
            $table->string('sku')->unique();
            $table->string('name');
            $table->string('slug')->unique();
            $table->decimal('base_price', 15, 2)->nullable();
            $table->decimal('purchase_price', 15, 2)->nullable();
            $table->decimal('weight', 10, 2)->nullable();
            $table->decimal('length', 10, 2)->nullable();
            $table->decimal('width', 10, 2)->nullable();
            $table->decimal('height', 10, 2)->nullable();
            $table->string('barcode', 50)->unique()->nullable();
            $table->text('short_description')->nullable();
            $table->text('description')->nullable();
            $table->enum('status', ['draft', 'active', 'inactive', 'archived'])->default('draft');
            $table->boolean('is_print_service')->default(false);
            $table->boolean('is_smart_print_enabled')->default(false);
            $table->integer('sold_count')->default(0);
            $table->decimal('rating', 3, 2)->default(0);
            $table->foreignId('user_id')->constrained();
            $table->foreignId('brand_id')->nullable()->constrained()->nullOnDelete();
            $table->timestamps();
            $table->softDeletes();
            $table->index(['brand_id', 'status']);
            $table->index(['is_featured', 'status']);
            $table->index(['sold_count', 'rating']);
            $table->index('status');
            $table->index('is_print_service');
            $table->fullText(['name', 'slug', 'short_description', 'description'], 'search');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('products');
    }
};
