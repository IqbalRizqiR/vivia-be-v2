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
        Schema::create('product_attribute_values', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id')->constrained()->cascadeOnDelete();
            $table->foreignId('attribute_id')->constrained();
            $table->foreignId('attribute_option_id')->nullable()->constrained(); // for select type
            $table->text('text_value')->nullable();            // for type = text
            $table->integer('integer_value')->nullable();       // for type = number
            $table->boolean('boolean_value')->nullable();       // for type = boolean
            $table->decimal('float_value', 8, 2)->nullable();   // for type = decimal
            $table->dateTime('datetime_value')->nullable();     // for type = date
            $table->timestamps();
            $table->unique(['product_id', 'attribute_id']); // one value per attribute per product
            $table->index('attribute_id');
            $table->index('attribute_option_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('product_attribute_values');
    }
};
