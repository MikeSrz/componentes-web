<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ClienteController;

//Una ruta a la página de visita default de Laravel (En el puerto 9999)
Route::get('/', function () {
    return view('welcome');
});


//Una ruta a la página /get/clientes que tendrá el contenido obtenido por getClientes
Route::get("/get/clientes", [ClienteController::class, 'getClientes']);

//Una ruta random sería
//Route::get("/paginalol", function () { return view('nombre')})