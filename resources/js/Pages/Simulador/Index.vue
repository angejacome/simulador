<script setup>
import { ref, computed, watch } from "vue";

const props = defineProps({
  preguntas: {
    type: Array,
    required: true,
  },
});

const responderEmparejamiento = () => {
  if (!respuestas.value[actual.value.id]) {
    respuestas.value[actual.value.id] = {};
  }
};

const indice = ref(0);
const respuestas = ref({});
const mostrarResultado = ref(false);

const actual = computed(() => {
  return props.preguntas[indice.value];
});

const responder = (opcion) => {
  respuestas.value[actual.value.id] = opcion;
};

const siguiente = () => {
  if (indice.value < props.preguntas.length - 1) {
    indice.value++;
  }
};

const anterior = () => {
  if (indice.value > 0) {
    indice.value--;
  }
};

const irPregunta = (index) => {
  indice.value = index;
};

const finalizarExamen = () => {
  mostrarResultado.value = true;
};

const progreso = computed(() => {
  return Math.round(
    (Object.keys(respuestas.value).length / props.preguntas.length) * 100
  );
});

const puntaje = computed(() => {
  let correctas = 0;

  props.preguntas.forEach((pregunta) => {
    const respuestaUsuario = respuestas.value[pregunta.id];

    // Verdadero/Falso y Multiple
    if (pregunta.tipo === "vf" || pregunta.tipo === "multiple") {
      if (respuestaUsuario === pregunta.respuesta?.[0]) {
        correctas++;
      }
    }

    // Emparejamiento
    if (pregunta.tipo === "emparejamiento") {
      if (!respuestaUsuario) {
        return;
      }

      let bien = true;

      Object.entries(pregunta.respuesta).forEach(([clave, valor]) => {
        if (respuestaUsuario[clave] !== valor) {
          bien = false;
        }
      });

      if (bien) {
        correctas++;
      }
    }

    // Conceptos
    if (pregunta.tipo === "concepto") {
      // no calificamos conceptos
      // son solo para estudio
    }
  });

  return correctas;
});

const porcentaje = computed(() => {
  return Math.round((puntaje.value / totalCalificables.value) * 100);
});

const detalleResultados = computed(() => {
  return props.preguntas.map((pregunta) => {
    const respuestaUsuario = respuestas.value[pregunta.id];

    const respuestaCorrecta = pregunta.respuesta?.[0];

    return {
      pregunta: pregunta.pregunta,
      tema: pregunta.tema,
      respuestaUsuario,
      respuestaCorrecta,
      correcta: respuestaUsuario === respuestaCorrecta,
    };
  });
});

const totalCalificables = computed(() => {
  return props.preguntas.filter(
    (p) => p.tipo === "vf" || p.tipo === "multiple" || p.tipo === "emparejamiento"
  ).length;
});

const incorrectasTotal = computed(() => {
  return totalCalificables.value - puntaje.value;
});

const incorrectas = computed(() => {
  return detalleResultados.value.filter((item) => !item.correcta);
});

const correctas = computed(() => {
  return detalleResultados.value.filter((item) => item.correcta);
});

const tiempo = ref(60);

setInterval(() => {
  if (mostrarResultado.value) return;

  if (tiempo.value > 0) {
    tiempo.value--;
  }

  if (tiempo.value === 0) {
    mostrarResultado.value = true;
  }
}, 1000);

const tiempoFormateado = computed(() => {
  const minutos = Math.floor(tiempo.value / 60);
  const segundos = tiempo.value % 60;

  return `${String(minutos).padStart(2, "0")}:${String(segundos).padStart(2, "0")}`;
});

watch(actual, (pregunta) => {
  if (pregunta?.tipo === "emparejamiento" && !respuestas.value[pregunta.id]) {
    respuestas.value[pregunta.id] = {};
  }
});

const reiniciarExamen = () => {
  indice.value = 0;
  respuestas.value = {};
  mostrarResultado.value = false;
  tiempo.value = 60 * 60;
};
</script>

<template>
  <div class="max-w-7xl mx-auto p-6">
    <div v-if="!mostrarResultado">
      <div class="flex gap-6">
        <div class="w-3/4">
          <div class="mb-6">
            <h1 class="text-3xl font-bold">Simulador de Examen</h1>

            <p class="text-gray-500 mt-2">
              Pregunta {{ indice + 1 }} de {{ preguntas.length }}
            </p>

            <div class="text-red-600 font-bold text-xl">⏱ {{ tiempoFormateado }}</div>
          </div>

          <div class="mb-6">
            <div class="w-full h-4 bg-gray-200 rounded-full overflow-hidden">
              <div
                class="bg-blue-600 h-4 transition-all"
                :style="{
                  width: progreso + '%',
                }"
              />
            </div>

            <p class="text-sm text-gray-600 mt-2">{{ progreso }}% completado</p>
          </div>

          <div v-if="actual" class="bg-white border rounded-xl shadow-sm p-6">
            <div class="text-xs uppercase font-bold text-blue-600 mb-2">
              {{ actual.tema }}
            </div>

            <h2 class="text-xl font-semibold mb-6">
              {{ actual.pregunta }}
            </h2>
            <!-- MULTIPLE Y VERDADERO/FALSO -->
            <div v-if="actual.tipo === 'multiple' || actual.tipo === 'vf'">
              <div v-for="(opcion, index) in actual.opciones" :key="index" class="mb-3">
                <button
                  @click="responder(opcion)"
                  :class="[
                    'w-full text-left p-4 rounded-lg border transition',
                    respuestas[actual.id] === opcion
                      ? 'bg-blue-600 text-white border-blue-600'
                      : 'hover:bg-gray-50',
                  ]"
                >
                  {{ opcion }}
                </button>
              </div>
            </div>

            <!-- EMPAREJAMIENTO -->
            <div v-else-if="actual.tipo === 'emparejamiento'">
              <div v-for="item in actual.opciones" :key="item" class="mb-4">
                <label class="block font-medium mb-2">
                  {{ item }}
                </label>

                <select
                  v-model="respuestas[actual.id][item]"
                  class="w-full border rounded-lg p-3"
                >
                  <option value="">Seleccione...</option>

                  <option v-for="opcion in actual.extra" :key="opcion" :value="opcion">
                    {{ opcion }}
                  </option>
                </select>
              </div>
            </div>

            <!-- GLOSARIO -->
            <div v-else-if="actual.tipo === 'concepto'">
              <textarea
                v-model="respuestas[actual.id]"
                rows="5"
                class="w-full border rounded-lg p-4"
                placeholder="Escribe la definición..."
              />

              <button
                class="mt-4 px-4 py-2 bg-blue-600 text-white rounded"
                @click="respuestas[actual.id] = actual.respuesta[0]"
              >
                Mostrar respuesta
              </button>
            </div>
          </div>

          <div class="flex justify-between mt-6">
            <button
              @click="anterior"
              :disabled="indice === 0"
              class="px-5 py-2 bg-gray-600 text-white rounded disabled:opacity-50"
            >
              Anterior
            </button>

            <button
              v-if="indice < preguntas.length - 1"
              @click="siguiente"
              class="px-5 py-2 bg-blue-600 text-white rounded"
            >
              Siguiente
            </button>

            <button
              v-else
              @click="finalizarExamen"
              class="px-5 py-2 bg-green-600 text-white rounded"
            >
              Finalizar Examen
            </button>
          </div>
        </div>

        <div class="w-1/4">
          <div class="border rounded-xl p-4">
            <h3 class="font-bold mb-4">Navegación</h3>

            <div class="grid grid-cols-5 gap-2">
              <button
                v-for="(pregunta, index) in preguntas"
                :key="pregunta.id"
                @click="irPregunta(index)"
                :class="[
                  'h-10 rounded border text-sm',
                  respuestas[pregunta.id] ? 'bg-green-500 text-white' : 'bg-white',
                ]"
              >
                {{ index + 1 }}
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-if="mostrarResultado" class="space-y-8">
      <div class="border rounded-xl bg-green-50 p-6">
        <h2 class="text-3xl font-bold mb-4">Resultado Final</h2>

        <div class="space-y-2">
          <p>
            Correctas:
            <strong>
              {{ puntaje }}
            </strong>
          </p>

          <p>
            Incorrectas:
            <strong>
              {{ incorrectasTotal }}
            </strong>
          </p>

          <p>
            Total:
            <strong>
              {{ preguntas.length }}
            </strong>
          </p>

          <p>
            Nota:
            <strong> {{ porcentaje }}% </strong>
          </p>
        </div>
      </div>

      <div>
        <h3 class="text-xl font-bold mb-4 text-red-600">
          Incorrectas ({{ incorrectas.length }})
        </h3>

        <div
          v-for="(item, index) in incorrectas"
          :key="index"
          class="mb-4 p-4 rounded border border-red-300 bg-red-50"
        >
          <div class="font-semibold mb-2">
            {{ item.pregunta }}
          </div>

          <div>
            Tu respuesta:
            <strong>
              {{ item.respuestaUsuario }}
            </strong>
          </div>

          <div>
            Correcta:
            <strong>
              {{ item.respuestaCorrecta }}
            </strong>
          </div>
        </div>
      </div>

      <div>
        <h3 class="text-xl font-bold mb-4 text-green-600">
          Correctas ({{ correctas.length }})
        </h3>

        <div
          v-for="(item, index) in correctas"
          :key="index"
          class="mb-4 p-4 rounded border border-green-300 bg-green-50"
        >
          <div class="font-semibold">
            {{ item.pregunta }}
          </div>

          <div>
            Respuesta:
            <strong>
              {{ item.respuestaCorrecta }}
            </strong>
          </div>
        </div>
      </div>

      <button
        @click="reiniciarExamen"
        class="px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700"
      >
        🔄 Volver a iniciar
      </button>
    </div>
  </div>
  <div class="mt-8 flex gap-4"></div>
</template>
