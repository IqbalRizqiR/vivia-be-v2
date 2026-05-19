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
        Schema::create('orders', function (Blueprint $table) {
            $table->id();
            $table->string('code')->unique();
            $table->enum('order_type', ['print_service', 'online', 'offline']);
            $table->enum('status', ['pending', 'confirmed', 'processing', 'ship', 'delivered', 'completed', 'cancelled'])->default('pending');
            $table->timesatmp('order_date')->useCurrent();
            $table->timesatmp('payment_due')->useCurrent();
            $table->enum('payment_status', ['unpaid', 'pending', 'paid', 'failed', 'refunded'])->default('unpaid');
            $table->decimal('base_total_price', 16, 2)->default(0);
            $table->decimal('tax_amount', 16, 2)->default(0);
            $table->decimal('discount_amount', 16, 2)->default(0);
            $table->decimal('shipping_cost', 16, 2)->default(0);
            $table->decimal('grand_total', 16, 2)->default(0);
            $table->string('note')->nullable();
            $table->string('shipping_courier')->nullable();
            $table->string('shipping_service_name')->nullable();
            $table->foreign('shipping_address_id')->nullable()->constrained('addresses')->nullOnDelete();
            $table->foreign('user_id')->nullable()->constrained('users')->nullOnDelete();
            $table->foreign('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreign('cancelled_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('cancelled_at')->nullable();
            $table->foreign('handled_by_id')->nullable()->constrained('users')->nullOnDelete();
            $table->string('payment_method')->nullable();
            $table->string('payment_slip')->nullable();
            $table->string('payment_attachments')->nullable();
            $table->string('cancellation_reason')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->index('status');
            $table->index('payment_status');
            $table->index('order_type');
            $table->index('order_date');
            $table->index(['code', 'order_date']);
            $table->index('payment_token');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('orders');
    }
};
