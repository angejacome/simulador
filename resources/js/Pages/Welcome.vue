<script setup>
import { Head, Link } from "@inertiajs/vue3";
</script>

<template>
  <Head title="Simulador Policía Nacional" />

  <div
    class="min-h-screen bg-gradient-to-br from-blue-900 to-slate-900 flex items-center justify-center"
  >
    <div class="bg-white rounded-3xl shadow-2xl p-12 max-w-2xl w-full text-center">
      <h1 class="text-5xl font-bold text-slate-800 mb-4">Simulador Policía Nacional</h1>

      <p class="text-gray-600 text-lg mb-8">
        Practica con preguntas de selección múltiple, verdadero o falso, emparejamiento y
        conceptos.
      </p>

      <div class="bg-blue-50 rounded-xl p-6 mb-8">
        <p class="text-lg">📚 Banco de preguntas</p>

        <p class="text-3xl font-bold text-blue-700 mt-2">150+ Preguntas</p>
      </div>

      <Link
        href="/simulador"
        class="inline-block bg-blue-600 hover:bg-blue-700 text-white font-bold px-10 py-4 rounded-xl text-xl transition"
      >
        Iniciar Simulador
      </Link>
    </div>
  </div>
</template>