<?php

use App\Http\Controllers\Controller;
use Cliente;

//INTERMEDIARIO ENTRE EL ROUTER WEB DE LARAVEL Y EL MODELO 
class ClienteController extends Controller{
    public function getClientes(){
        return response()->json(Cliente::get()); // Indica el tipo de respuesta en el que vamos a trabajar
    }
}
