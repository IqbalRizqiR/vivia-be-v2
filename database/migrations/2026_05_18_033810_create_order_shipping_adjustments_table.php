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
        Schema::create('order_shipping_adjustments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('order_id')->constrained()->cascadeOnDelete();
            $table->string('original_courier', 100)->nullable();
            $table->string('new_courier', 100)->nullable();
            $table->string('original_service', 100)->nullable();
            $table->string('new_service', 100)->nullable();
            $table->decimal('original_cost', 16, 2);
            $table->decimal('new_cost', 16, 2);
            $table->text('note')->nullable();
            $table->foreignId('adjusted_by')->constrained('users');
            $table->timestamp('created_at')->useCurrent();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('order_shipping_adjustments');
    }
};
