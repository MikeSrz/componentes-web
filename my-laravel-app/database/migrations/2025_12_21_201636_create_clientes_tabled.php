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
    if (!Schema::hasTable('clientes')) {
        Schema::create('clientes', function (Blueprint $table) {
            $table->integer('id')->primary(); // Usamos integer y primary como en tu SQL
            $table->string('dni', 9)->unique();
            $table->string('nombre', 20)->nullable();
            $table->string('apellido1', 40)->nullable();
            $table->string('direccion', 50)->nullable();
            $table->string('tlf', 9)->nullable();
            $table->float('precio')->nullable();
            // $table->timestamps(); // Tu SQL no tenía timestamps, así que lo comento
        });
    }
}

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('clientes_tabled');
    }
};
