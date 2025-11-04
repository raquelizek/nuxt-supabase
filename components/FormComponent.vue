<template>
  <v-form ref="formRef" v-model="valid" @submit.prevent="handleSubmit">
    <v-text-field
      v-model="formData.nome"
      label="Nome"
      :rules="nomeRules"
      :error-messages="errors.nome"
      required
      prepend-inner-icon="mdi-account"
      placeholder="Digite seu nome"
      variant="outlined"
      density="comfortable"
      class="mb-4"
      bg-color="#f5f5f5"
    />
    
    <v-text-field
      v-model="formData.email"
      label="Email"
      type="email"
      :rules="emailRules"
      :error-messages="errors.email"
      required
      prepend-inner-icon="mdi-email"
      placeholder="seu@email.com"
      variant="outlined"
      density="comfortable"
      class="mb-4"
      bg-color="#f5f5f5"
    />
    
    <v-text-field
      v-model="formData.telefone"
      label="Telefone"
      :rules="telefoneRules"
      :error-messages="errors.telefone"
      required
      prepend-inner-icon="mdi-phone"
      variant="outlined"
      density="comfortable"
      class="mb-4"
      bg-color="#f5f5f5"
      @input="filterPhoneNumbers"
    />
    
    <v-textarea
      v-model="formData.descricao"
      label="Descrição"
      :rules="descricaoRules"
      :error-messages="errors.descricao"
      placeholder="Digite uma descrição (opcional)"
      variant="outlined"
      density="comfortable"
      rows="3"
      class="mb-4"
      bg-color="#f5f5f5"
    />
    
    <v-alert
      v-if="submitError"
      type="error"
      class="mb-4"
      variant="tonal"
    >
      {{ submitError }}
    </v-alert>
    
    <v-btn
      type="submit"
      color="primary"
      :loading="loading"
      :disabled="!valid"
      size="large"
      block
      rounded="lg"
      class="mt-2"
      style="background-color: #1976d2; color: white; font-weight: 500;"
    >
      Enviar
    </v-btn>
  </v-form>
</template>

<script setup lang="ts">
import { ref, computed, nextTick } from 'vue'
import { z } from 'zod'

const emit = defineEmits(['submitted', 'success'])

const supabase = useSupabaseClient()
const formRef = ref()
const valid = ref(false)
const loading = ref(false)
const submitError = ref('')

const formData = ref({
  nome: '',
  email: '',
  telefone: '',
  descricao: ''
})

const errors = ref<{
  nome: string[]
  email: string[]
  telefone: string[]
  descricao: string[]
  [key: string]: string[]
}>({
  nome: [],
  email: [],
  telefone: [],
  descricao: []
})

const formSchema = z.object({
  nome: z.string()
    .min(2, 'Nome deve ter pelo menos 2 caracteres')
    .max(100, 'Nome deve ter no máximo 100 caracteres'),
  email: z.string()
    .email('Email inválido')
    .min(1, 'Email é obrigatório'),
  telefone: z.string()
    .min(10, 'Telefone deve ter pelo menos 10 dígitos')
    .regex(/^\d+$/, 'Telefone deve conter apenas números')
    .refine((val) => val.length >= 10 && val.length <= 11, {
      message: "Telefone deve ter 10 ou 11 dígitos",
    }),
  descricao: z.string()
    .max(500, 'Descrição deve ter no máximo 500 caracteres')
    .optional()
})

const createFieldRule = (field: z.ZodTypeAny) => {
  return computed(() => [
    (v: string) => {
      if (!v || v.trim() === '') return true
      const result = field.safeParse(v)
      return result.success ? true : result.error.errors[0].message
    }
  ])
}

const nomeRules = createFieldRule(formSchema.shape.nome)
const emailRules = createFieldRule(formSchema.shape.email)
const telefoneRules = createFieldRule(formSchema.shape.telefone)
const descricaoRules = createFieldRule(formSchema.shape.descricao)

const filterPhoneNumbers = () => {
  formData.value.telefone = formData.value.telefone.replace(/\D/g, '')
}

const clearErrors = () => {
  Object.keys(errors.value).forEach(key => {
    errors.value[key] = []
  })
}

const resetForm = () => {
  formData.value = {
    nome: '',
    email: '',
    telefone: '',
    descricao: ''
  }
}

const handleValidationErrors = (zodErrors: z.ZodError) => {
  zodErrors.errors.forEach((error) => {
    const path = error.path[0] as string
    if (errors.value[path]) {
      errors.value[path] = [error.message]
    }
  })
}

type RegistroInsert = {
  nome: string
  email: string
  telefone: string
  descricao?: string | null
}

const createRegistro = async (data: z.infer<typeof formSchema>) => {
  const registroData: RegistroInsert = {
    nome: data.nome,
    email: data.email,
    telefone: data.telefone,
    descricao: data.descricao || null
  }
  
  const { error } = await supabase
    .from('registros')
    .insert(registroData as any)
    .select()
  
  if (error) throw error
}

const handleSubmit = async () => {
  submitError.value = ''
  
  const { valid: formValid } = await formRef.value.validate()
  if (!formValid) return
  
  const validationResult = formSchema.safeParse(formData.value)
  
  if (!validationResult.success) {
    handleValidationErrors(validationResult.error)
    return
  }
  
  clearErrors()
  loading.value = true
  
  try {
    await createRegistro(validationResult.data)
    
    clearErrors()
    resetForm()
    
    await nextTick()
    formRef.value?.resetValidation()
    
    emit('submitted')
    emit('success')
    
  } catch (error: any) {
    submitError.value = error.message || 'Erro ao criar registro'
  } finally {
    loading.value = false
  }
}
</script>

