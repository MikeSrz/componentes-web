<?php

namespace App\Http\Controllers;

use App\Models\Cliente;

//INTERMEDIARIO ENTRE EL ROUTER WEB DE LARAVEL Y EL MODELO 
class ClienteController extends Controller{
    public function getClientes(){
        return response()->json(Cliente::get()); // Indica el tipo de respuesta en el que vamos a trabajar
    }
}
