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
        Schema::create('product_variants', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id')->constrained()->cascadeOnDelete();
            $table->string('sku', 64)->unique();
            $table->string('name');
            $table->decimal('price', 15, 2);                      // base_price + sum(adjustments)
            $table->decimal('purchase_price', 15, 2)->nullable();  // base_price + sum (cost adjustments)
            $table->integer('stock')->default(0);
            $table->decimal('weight', 10, 2)->nullable();
            $table->decimal('length', 10, 2)->nullable();
            $table->decimal('width', 10, 2)->nullable();
            $table->decimal('height', 10, 2)->nullable();
            $table->string('barcode', 50)->nullable();
            $table->string('print_type')->nullable();
            $table->string('paper_size')->nullable();
            $table->boolean('is_active')->default(true);
            $table->integer('min_stock_threshold')->default(5);
            $table->timestamps();
            $table->index(['product_id', 'is_active']);
            $table->index(['sku', 'is_active']);
            $table->index(['stock', 'min_stock_threshold']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('product_variants');
    }
};
