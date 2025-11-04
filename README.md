# Nuxt3 + Vuetify + Supabase + Zod

Projeto exemplo com Nuxt3, Vuetify, Supabase self-hosted e validação com Zod.

## Instalação

1. Instale as dependências:
```bash
npm install
```

2. Configure o Supabase Self-hosted:
```bash
npx supabase init
```

3. Inicie o Supabase localmente (requer Docker):
```bash
npx supabase start
```

4. Configure as variáveis de ambiente:
Crie um arquivo `.env` na raiz do projeto com:
```
SUPABASE_URL=http://localhost:54321
SUPABASE_KEY=<sua-chave-anon-do-supabase>
```
Para obter a chave anônima, após iniciar o Supabase, acesse:
- Supabase Studio: http://localhost:54323
- Na página inicial:
- Connect > App Frameworks > .env.local
- Copie e cole o conteúdo no seu .env



5. Execute a migração do banco de dados:
O arquivo de migração já está criado em `supabase/migrations/001_create_registros_table.sql`.
Quando você executar `npx supabase start`, a migração será aplicada automaticamente.

6. Inicie o servidor de desenvolvimento:
```bash
npm run dev
```

## Funcionalidades

- ✅ Formulário com componentes Vuetify
- ✅ Validação em tempo real com Zod em cada campo
- ✅ Validação final com Zod antes do submit
- ✅ Integração com Supabase para criar registros
- ✅ Lista de dados registrados
- ✅ Atualização automática da lista após criar novo registro

## Tecnologias

- Nuxt 3
- Vue 3
- Vuetify 3
- Supabase (self-hosted)
- Zod

