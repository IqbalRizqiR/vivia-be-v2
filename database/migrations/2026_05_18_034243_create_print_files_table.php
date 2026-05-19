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
        Schema::create('print_files', function (Blueprint $table) {
            $table->id();
            $table->foreignId('print_session_id')->nullable()->constrained()->cascadeOnDelete();
            $table->foreignId('print_order_id')->nullable()->constrained()->cascadeOnDelete();
            $table->string('file_path');
            $table->string('file_name');
            $table->string('file_type', 10);
            $table->bigInteger('file_size');
            $table->integer('pages_count');
            $table->boolean('is_processed')->default(false);
            $table->timestamps();
            $table->index(['print_order_id', 'is_processed']);
            $table->index(['print_session_id', 'is_processed']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('print_files');
    }
};
