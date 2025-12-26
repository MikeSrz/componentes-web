<?php
namespace App\Http\Controllers;
use Illuminate\Http\Request;
use App\Models\Cliente;
//Me traigo las clases Cliente, Request y Controllers
/*
    Clientes:
        `id` int NOT NULL,
        `dni` varchar(9) NOT NULL,
        `nombre` varchar(20) DEFAULT NULL,
        `apellido1` varchar(40) DEFAULT NULL,
        `direccion` varchar(50) DEFAULT NULL,
        `tlf` varchar(9) DEFAULT NULL,
        `precio` float DEFAULT NULL,
*/
//INTERMEDIARIO ENTRE EL ROUTER WEB DE LARAVEL Y EL MODELO 
class ClienteController extends Controller{
    public function getClientes(){
        return response()->json(Cliente::get()); // Indica el tipo de respuesta en el que vamos a trabajar
    }

    //Consulta para Insert, He usado el método validate de la instanciación de la clase Request.
    public function storeClientes(Request $request){
        $data = $request->validate([
            'id' => 'required|integer|unique:clientes,id',
            'dni' => 'required|string|max:9|unique:clientes,dni',
            'nombre' => 'required|string|max:20',
            'apellido1' => 'required|string|max:40',
            'direccion' => 'nullable|max:50',
            'tlf' => 'nullable',
            'precio' => 'nullable|numeric'
        ]);
        return Cliente::create($data);
    }
}
