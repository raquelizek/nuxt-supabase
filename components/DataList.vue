<template>
  <div class="d-flex flex-column" style="height: 100%;">
    <v-alert
      v-if="items.length === 0"
      type="info"
      class="mb-4"
      variant="tonal"
      :max-height="60"
    >
      Nenhum registro encontrado
    </v-alert>
    
    <div 
      v-if="items.length > 0"
      style="max-height: 400px; overflow-y: auto; flex: 1; min-height: 0;"
    >
      <div class="d-flex flex-column ga-3">
        <v-card
          v-for="item in items"
          :key="item.id"
          elevation="1"
          rounded="lg"
          style="background-color: #f9f9f9;"
        >
          <v-card-text class="pa-4">
            <div class="d-flex justify-space-between align-center mb-3">
              <strong class="text-h6" style="color: #1a1a1a;">{{ item.nome }}</strong>
              <v-chip 
                size="small" 
                color="primary"
                variant="flat"
                style="background-color: #2196f3; color: white; font-size: 0.75rem;"
              >
                {{ formatDate(item.created_at) }}
              </v-chip>
            </div>
            <v-divider class="mb-3" style="border-color: #e0e0e0;" />
            <div class="mb-2 d-flex align-center" style="color: #555;">
              <v-icon size="small" class="mr-2" style="color: #666;">mdi-email</v-icon>
              <span>{{ item.email }}</span>
            </div>
            <div class="mb-2 d-flex align-center" style="color: #555;">
              <v-icon size="small" class="mr-2" style="color: #666;">mdi-phone</v-icon>
              <span>{{ formatPhone(item.telefone) }}</span>
            </div>
            <div v-if="item.descricao" class="mt-3">
              <strong style="color: #1a1a1a;">Descrição:</strong>
              <p class="mt-1 mb-0" style="color: #555;">{{ item.descricao }}</p>
            </div>
          </v-card-text>
        </v-card>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  items: any[]
}

defineProps<Props>()

defineEmits(['refresh'])

const formatDate = (dateString: string) => {
  const date = new Date(dateString)
  return date.toLocaleString('pt-BR', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const formatPhone = (phone: string) => {
  const cleaned = phone.replace(/\D/g, '')
  if (cleaned.length === 11) {
    return cleaned.replace(/(\d{2})(\d{5})(\d{4})/, '($1) $2-$3')
  } else if (cleaned.length === 10) {
    return cleaned.replace(/(\d{2})(\d{4})(\d{4})/, '($1) $2-$3')
  }
  return phone
}
</script>

