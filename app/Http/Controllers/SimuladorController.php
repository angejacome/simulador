<?php

namespace App\Http\Controllers;

use App\Models\Pregunta;
use Inertia\Inertia;

class SimuladorController extends Controller
{
    public function index()
    {
        return Inertia::render('Simulador/Index', [
            'preguntas' => Pregunta::inRandomOrder()
                ->limit(20)
                ->get(),
        ]);
    }
}