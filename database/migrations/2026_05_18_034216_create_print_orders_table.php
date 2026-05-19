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
        Schema::create('print_orders', function (Blueprint $table) {
            $table->id();
            $table->string('order_code')->unique();
            $table->string('customer_phone', 20);
            $table->string('customer_name');
            $table->longText('file_data'); // JSON
            $table->foreignId('paper_product_id')->constrained('products')->cascadeOnDelete();
            $table->foreignId('paper_variant_id')->constrained('product_variants')->cascadeOnDelete();
            $table->string('print_type')->nullable();
            $table->integer('quantity');
            $table->integer('total_pages');
            $table->decimal('unit_price', 10, 2);
            $table->decimal('total_price', 10, 2);
            $table->enum('status', [
                'pending_upload', 'uploaded', 'payment_pending', 'payment_confirmed',
                'ready_to_print', 'printing', 'printed', 'completed', 'cancelled'
            ])->default('pending_upload');
            $table->string('payment_method', 50);
            $table->enum('payment_status', ['unpaid', 'waiting', 'paid'])->default('unpaid');
            $table->string('payment_proof')->nullable();
            $table->string('payment_token')->nullable();
            $table->string('payment_url')->nullable();
            $table->foreignId('session_id')->constrained('print_sessions')->cascadeOnDelete();
            $table->timestamp('uploaded_at')->nullable();
            $table->timestamp('printed_at')->nullable();
            $table->timestamp('completed_at')->nullable();
            $table->timestamps();
            $table->softDeletes();
            $table->index(['status', 'payment_status']);
            $table->index(['session_id', 'status']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('print_orders');
    }
};
