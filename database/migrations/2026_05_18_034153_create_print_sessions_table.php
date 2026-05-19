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
        Schema::create('print_sessions', function (Blueprint $table) {
            $table->id();
            $table->string('session_token', 32)->unique();
            $table->string('barcode_token', 32)->unique();
            $table->boolean('is_active')->default(true);
            $table->enum('current_step', ['upload', 'select', 'payment', 'print', 'complete'])->default('upload');
            $table->timestamp('started_at')->nullable();
            $table->timestamp('expires_at');
            $table->timestamps();
            $table->index(['is_active', 'expires_at']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('print_sessions');
    }
};
