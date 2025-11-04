# Instruções Rápidas de Setup

## Passo 1: Instalar Dependências
```bash
npm install
```

## Passo 2: Configurar Supabase Self-hosted

### 2.1 Inicializar Supabase (já está configurado)
```bash
npx supabase init
```

### 2.2 Iniciar Supabase (requer Docker Desktop instalado)
```bash
npx supabase start
```

Este comando irá:
- Iniciar todos os serviços do Supabase localmente
- Aplicar automaticamente a migração em `supabase/migrations/001_create_registros_table.sql`
- Exibir as credenciais necessárias (URL e Key)

### 2.3 Configurar Variáveis de Ambiente

Copie as credenciais exibidas após `npx supabase start` e crie um arquivo `.env` na raiz:

```env
SUPABASE_URL=http://localhost:54321
SUPABASE_KEY=<sua-chave-anon>
```

Você também pode encontrar essas credenciais em:
- Supabase Studio: http://localhost:54323
- Settings > API > anon public key

## Passo 3: Iniciar o Projeto Nuxt
```bash
npm run dev
```

Acesse: http://localhost:3000

## Funcionalidades Implementadas

✅ **Formulário com Vuetify**
- Componentes: v-form, v-text-field, v-textarea, v-btn, v-alert
- Layout responsivo com v-container, v-row, v-col

✅ **Validação com Zod**
- Validação em tempo real em cada campo
- Validação final antes do submit
- Mensagens de erro personalizadas

✅ **Integração Supabase**
- Criação de registros via POST
- Listagem de registros existentes
- Atualização automática após criar novo registro

✅ **Estrutura de Dados**
- Nome (obrigatório, 2-100 caracteres)
- Email (obrigatório, formato válido)
- Telefone (obrigatório, mínimo 10 caracteres)
- Descrição (opcional, máximo 500 caracteres)

## Comandos Úteis

```bash
# Parar Supabase
npx supabase stop

# Ver status do Supabase
npx supabase status

# Resetar banco de dados
npx supabase db reset

# Acessar Supabase Studio
# Abra: http://localhost:54323
```

## Troubleshooting

### Erro: "Cannot connect to Supabase"
- Verifique se o Docker Desktop está rodando
- Execute `npx supabase start` novamente
- Verifique se as portas 54321, 54322, 54323 estão livres

### Erro: "Table 'registros' does not exist"
- Execute `npx supabase db reset` para aplicar as migrações
- Ou execute manualmente o SQL em `supabase/migrations/001_create_registros_table.sql` no Supabase Studio

### Erro de validação Zod
- Verifique os campos obrigatórios estão preenchidos
- Email deve estar em formato válido
- Telefone deve ter pelo menos 10 caracteres

