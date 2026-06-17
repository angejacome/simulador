<?php

namespace App\Console\Commands;

use App\Models\Pregunta;
use Illuminate\Console\Command;

class ImportarPreguntas extends Command
{
    protected $signature = 'preguntas:import';

    protected $description = 'Importar preguntas desde todos los JSON';

    public function handle()
    {
        $archivos = glob(
            database_path('data/*.json')
        );

        if (empty($archivos)) {
            $this->error('No se encontraron archivos JSON');
            return self::FAILURE;
        }

        Pregunta::truncate();

        $total = 0;

        foreach ($archivos as $archivo) {

            $preguntas = json_decode(
                file_get_contents($archivo),
                true
            );

            if (! is_array($preguntas)) {

                $this->warn(
                    'Archivo inválido: ' . basename($archivo)
                );

                continue;
            }

            foreach ($preguntas as $pregunta) {

                Pregunta::create([
                    'tema' => $pregunta['tema'],
                    'tipo' => $pregunta['tipo'],
                    'pregunta' => $pregunta['pregunta'],
                    'opciones' => $pregunta['opciones'] ?? null,
                    'respuesta' => $pregunta['respuesta'] ?? null,
                    'extra' => $pregunta['extra'] ?? null,
                ]);

                $total++;
            }

            $this->info(
                'Importado: ' . basename($archivo)
            );
        }

        $this->info(
            "Total preguntas importadas: {$total}"
        );

        return self::SUCCESS;
    }
}