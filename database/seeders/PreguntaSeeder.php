<?php

namespace Database\Seeders;

use App\Models\Pregunta;
use Illuminate\Database\Seeder;

class PreguntaSeeder extends Seeder
{
    public function run(): void
    {
        Pregunta::truncate();

        $preguntas = json_decode(
            file_get_contents(
                database_path('data/preguntas.json')
            ),
            true
        );

        Pregunta::insert($preguntas);
    }
}