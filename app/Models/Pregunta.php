<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Pregunta extends Model
{
    protected $fillable = [
        'tema',
        'tipo',
        'pregunta',
        'opciones',
        'respuesta',
        'extra'
    ];

    protected $casts = [
        'opciones' => 'array',
        'respuesta' => 'array',
        'extra' => 'array',
    ];
}