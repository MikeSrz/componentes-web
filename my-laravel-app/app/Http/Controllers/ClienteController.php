<?php
namespace App\Http\Controllers;
use Illuminate\Http\Request;
use App\Models\Cliente;
//Me traigo las clases Cliente, Request y Controllers

//INTERMEDIARIO ENTRE EL ROUTER WEB DE LARAVEL Y EL MODELO 
class ClienteController extends Controller{
    public function getClientes(){
        return response()->json(Cliente::get()); // Indica el tipo de respuesta en el que vamos a trabajar
    }

    //Consulta para Insert, He usado el método validate de la instanciación de la clase Request.
    public function storeCliente(Request $request){
        $data = $request -> validate([
            'id' => 'unique|integer|required',
            'dni' => 'unique|string|required|max:8',
            'nombre' => 'required|string|max:45',
            'apellido1' => 'required|string|max:45',
            'direccion' => 'nullable|max:45',
            'tlf' => 'nullable',
            'precio' => 'nullable'
        ]);
        return Cliente::create($data);
    }
}
