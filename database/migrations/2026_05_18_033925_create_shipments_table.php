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
        Schema::create('shipments', function (Blueprint $table) {
            $table->id();
            $table->string('track_number', 50)->nullable();
            $table->string('status', 20);
            $table->integer('total_qty');
            $table->integer('total_weight');
            $table->dateTime('shipped_at')->nullable();
            $table->foreignId('address_id')->constrained();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('order_id')->constrained()->cascadeOnDelete();
            $table->foreignId('shipped_by')->nullable()->constrained('users');
            $table->softDeletes();
            $table->timestamps();
            $table->index('track_number');
            $table->index('status');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('shipments');
    }
};
