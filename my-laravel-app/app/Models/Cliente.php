<?php 
namespace App\Models;
use Illuminate\Database\Eloquent\Model; 

class Cliente extends Model{

    protected $table = 'clientes';
    protected $connection = "mysql"; //en referencia a la configuracion de database.php
    protected $primaryKey = 'id'; //Clave primaria de la tabla en cuestión.
    public $timestamps = false;
    protected $fillable = ['id', 'dni', 'nombre', 'apellido1', 'direccion', 'tlf', 'precio'];
}