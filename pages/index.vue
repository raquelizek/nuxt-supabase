<template>
  <v-app>
    <v-main>
      <v-container class="d-flex align-center justify-center" style="min-height: 100vh; padding: 2rem;">
        <div class="w-100">
          <div class="text-center mb-8">
            <h1 class="text-h3 font-weight-bold mb-2" style="color: #1a1a1a;">
              Projeto Nuxt3 + Vuetify + Supabase
            </h1>
            <p class="text-body-1" style="color: #666;">
              Sistema de cadastro e gerenciamento de dados
            </p>
          </div>
          
          <v-row>
            <v-col cols="12" md="6">
              <v-card elevation="2" rounded="lg" class="h-100">
                <v-card-title class="text-h6 font-weight-bold pa-4 pb-2" style="color: #1a1a1a;">
                  Formulário de Cadastro
                </v-card-title>
                <v-card-subtitle class="pa-4 pt-0 pb-3" style="color: #666; font-size: 0.875rem;">
                  Preencha os campos abaixo para adicionar um novo registro
                </v-card-subtitle>
                <v-card-text class="pa-4">
                  <FormComponent @submitted="loadData" @success="showSuccessToast" />
                </v-card-text>
              </v-card>
            </v-col>
            
            <v-col cols="12" md="6">
              <v-card elevation="2" rounded="lg" class="d-flex flex-column h-100" style="min-height: 500px;">
                <v-card-title class="d-flex justify-space-between align-center pa-4 pb-2">
                  <span class="text-h6 font-weight-bold" style="color: #1a1a1a;">Dados Registrados</span>
                  <v-btn
                    v-if="items.length > 0"
                    variant="outlined"
                    size="small"
                    prepend-icon="mdi-refresh"
                    @click="loadData"
                    style="border-color: #ddd; color: #1a1a1a; text-transform: none;"
                    rounded="lg"
                  >
                    Atualizar
                  </v-btn>
                </v-card-title>
                <v-card-subtitle class="pa-4 pt-0 pb-3" style="color: #666; font-size: 0.875rem;">
                  Lista de todos os registros cadastrados
                </v-card-subtitle>
                <v-card-text class="flex-grow-1 d-flex flex-column pa-4" style="min-height: 0;">
                  <DataList :items="items" @refresh="loadData" />
                </v-card-text>
              </v-card>
            </v-col>
          </v-row>
        </div>
      </v-container>
      
      <v-snackbar
        v-model="showToast"
        :timeout="3000"
        color="success"
        location="top"
        rounded="lg"
      >
        <div class="d-flex align-center">
          <v-icon class="mr-2">mdi-check-circle</v-icon>
          <span>Registro criado com sucesso!</span>
        </div>
        <template v-slot:actions>
          <v-btn
            variant="text"
            @click="showToast = false"
          >
            Fechar
          </v-btn>
        </template>
      </v-snackbar>
    </v-main>
  </v-app>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

const supabase = useSupabaseClient()
const items = ref([])
const showToast = ref(false)

const loadData = async () => {
  const { data, error } = await supabase
    .from('registros')
    .select('*')
    .order('created_at', { ascending: false })
  
  if (error) {
    console.error('Erro ao carregar dados:', error)
  } else {
    items.value = data || []
  }
}

const showSuccessToast = () => {
  showToast.value = true
}

onMounted(() => {
  loadData()
})
</script>

