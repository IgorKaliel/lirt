# LIRT

LIRT é um sistema monolito criado para praticar Laravel, Inertia.js, React, TypeScript, PostgreSQL e Docker.

O objetivo do projeto é construir uma aplicação completa de organização de estudos e projetos pessoais, com autenticação, CRUDs, relacionamentos, dashboard gráfico, validações, autorizações e testes.

## Stack

- Laravel
- Inertia.js
- React
- TypeScript
- Tailwind CSS
- PostgreSQL
- Docker

## Objetivo De Aprendizado

Este projeto deve ajudar a praticar:

- Rotas web no Laravel
- Controllers
- Requests e validação
- Models e Eloquent ORM
- Migrations
- Relacionamentos entre tabelas
- Autenticação
- Autorização com policies
- Inertia props
- Formulários React com Inertia
- Dashboard com dados agregados
- Testes de feature
- Organização de regras de negócio

## Visão Geral

O LIRT será um painel onde cada usuário poderá organizar seus projetos, tarefas e sessões de estudo.

Cada usuário autenticado deve visualizar, criar, editar e excluir apenas seus próprios dados.

Estrutura principal:

```text
User
  -> Project
      -> Task
      -> StudySession
```

## Entidades

### User

Representa um usuário autenticado do sistema.

Campos principais:

- id
- name
- email
- password
- email_verified_at

Relacionamentos:

- um usuário possui muitos projetos

### Project

Representa um projeto de estudo ou trabalho.

Campos sugeridos:

- id
- user_id
- name
- description
- status
- deadline
- created_at
- updated_at

Status sugeridos:

- active
- paused
- completed
- canceled

Relacionamentos:

- pertence a um usuário
- possui muitas tarefas
- possui muitas sessões de estudo

### Task

Representa uma tarefa dentro de um projeto.

Campos sugeridos:

- id
- project_id
- title
- description
- status
- priority
- due_date
- completed_at
- created_at
- updated_at

Status sugeridos:

- pending
- in_progress
- completed
- canceled

Prioridades sugeridas:

- low
- medium
- high

Relacionamentos:

- pertence a um projeto

### StudySession

Representa uma sessão de estudo registrada em um projeto.

Campos sugeridos:

- id
- project_id
- title
- notes
- minutes
- studied_at
- created_at
- updated_at

Relacionamentos:

- pertence a um projeto

## Regras De Negócio

### Autenticação

- Somente usuários autenticados podem acessar o dashboard.
- Somente usuários autenticados podem acessar projetos, tarefas e sessões de estudo.
- O usuário pode criar conta, fazer login e logout.
- O usuário pode editar seu perfil.
- O usuário pode excluir sua própria conta.

### Isolamento De Dados

- Um usuário não pode visualizar dados de outro usuário.
- Um usuário não pode editar dados de outro usuário.
- Um usuário não pode excluir dados de outro usuário.
- Toda consulta de projetos deve ser filtrada pelo usuário autenticado.
- Tarefas e sessões de estudo só podem ser acessadas se pertencerem a um projeto do usuário autenticado.

### Projetos

- Um projeto deve pertencer obrigatoriamente a um usuário.
- Um projeto deve ter nome obrigatório.
- O nome do projeto deve ter no máximo 255 caracteres.
- A descrição do projeto pode ser opcional.
- Um projeto pode ter uma data limite opcional.
- Um projeto deve ter um status válido.
- Ao criar um projeto, o status padrão deve ser `active`.
- Um projeto concluído pode continuar visível no histórico.
- Ao excluir um projeto, suas tarefas e sessões de estudo relacionadas também devem ser removidas ou tratadas conforme decisão técnica do projeto.

### Tarefas

- Uma tarefa deve pertencer obrigatoriamente a um projeto.
- Uma tarefa deve ter título obrigatório.
- O título da tarefa deve ter no máximo 255 caracteres.
- A descrição da tarefa pode ser opcional.
- Uma tarefa deve ter um status válido.
- Uma tarefa deve ter uma prioridade válida.
- Ao criar uma tarefa, o status padrão deve ser `pending`.
- Ao marcar uma tarefa como concluída, o campo `completed_at` deve ser preenchido.
- Ao voltar uma tarefa concluída para outro status, o campo `completed_at` deve ser limpo.
- Uma tarefa não pode ser criada em projeto de outro usuário.
- Uma tarefa não pode ser editada se pertencer a projeto de outro usuário.

### Sessões De Estudo

- Uma sessão de estudo deve pertencer obrigatoriamente a um projeto.
- Uma sessão de estudo deve ter título obrigatório.
- O tempo de estudo deve ser informado em minutos.
- O tempo de estudo deve ser maior que zero.
- A data de estudo deve ser obrigatória.
- Uma sessão de estudo não pode ser criada em projeto de outro usuário.
- Uma sessão de estudo não pode ser editada se pertencer a projeto de outro usuário.

### Dashboard

- O dashboard deve mostrar apenas dados do usuário autenticado.
- O dashboard deve exibir total de projetos.
- O dashboard deve exibir total de tarefas.
- O dashboard deve exibir total de tarefas concluídas.
- O dashboard deve exibir total de minutos estudados.
- O dashboard deve exibir gráfico de tarefas por status.
- O dashboard deve exibir gráfico de minutos estudados por semana.
- O dashboard deve exibir projetos ativos recentes.
- O dashboard deve exibir tarefas próximas do vencimento.

## Requisitos Funcionais

### RF01 - Autenticação

O sistema deve permitir que o usuário:

- crie uma conta
- faça login
- faça logout
- recupere senha
- edite seu perfil
- exclua sua conta

### RF02 - Listar Projetos

O usuário deve conseguir visualizar uma lista com seus projetos.

A listagem deve exibir:

- nome
- status
- data limite
- quantidade de tarefas
- quantidade de tarefas concluídas

### RF03 - Criar Projeto

O usuário deve conseguir criar um projeto informando:

- nome
- descrição
- status
- data limite

### RF04 - Editar Projeto

O usuário deve conseguir editar um projeto existente.

### RF05 - Excluir Projeto

O usuário deve conseguir excluir um projeto existente.

Antes da exclusão, o sistema deve pedir confirmação.

### RF06 - Listar Tarefas

O usuário deve conseguir visualizar tarefas de seus projetos.

A listagem deve permitir filtros por:

- projeto
- status
- prioridade
- data de vencimento

### RF07 - Criar Tarefa

O usuário deve conseguir criar uma tarefa vinculada a um projeto.

### RF08 - Editar Tarefa

O usuário deve conseguir editar uma tarefa existente.

### RF09 - Alterar Status Da Tarefa

O usuário deve conseguir alterar o status de uma tarefa.

Ao concluir uma tarefa, o sistema deve registrar a data de conclusão.

### RF10 - Excluir Tarefa

O usuário deve conseguir excluir uma tarefa existente.

### RF11 - Listar Sessões De Estudo

O usuário deve conseguir visualizar suas sessões de estudo.

A listagem deve permitir filtros por:

- projeto
- período

### RF12 - Criar Sessão De Estudo

O usuário deve conseguir registrar uma sessão de estudo vinculada a um projeto.

### RF13 - Editar Sessão De Estudo

O usuário deve conseguir editar uma sessão de estudo existente.

### RF14 - Excluir Sessão De Estudo

O usuário deve conseguir excluir uma sessão de estudo existente.

### RF15 - Dashboard

O usuário deve conseguir visualizar um dashboard com indicadores e gráficos.

Indicadores esperados:

- projetos ativos
- tarefas pendentes
- tarefas concluídas
- minutos estudados no mês
- próxima tarefa a vencer

Gráficos esperados:

- tarefas por status
- tarefas por prioridade
- minutos estudados por semana
- minutos estudados por projeto

## Requisitos Não Funcionais

- O sistema deve usar PostgreSQL como banco de dados.
- O sistema deve rodar com Docker Compose.
- O frontend deve usar React com TypeScript.
- A comunicação entre Laravel e React deve ser feita com Inertia.js.
- As páginas devem usar Tailwind CSS.
- As regras de acesso devem ser protegidas no backend, não apenas no frontend.
- O sistema deve ter testes para os principais fluxos.
- O código deve seguir a organização padrão do Laravel.

## Fluxo Laravel + Inertia + React

Este projeto é um monolito. O React não consome uma API externa separada.

Fluxo principal:

```text
Navegador
  -> rota Laravel
  -> controller
  -> model / banco de dados
  -> Inertia::render()
  -> página React em resources/js/Pages
```

Exemplo:

```php
Route::get('/projects', [ProjectController::class, 'index'])
    ->name('projects.index');
```

Controller:

```php
public function index(Request $request)
{
    return Inertia::render('Projects/Index', [
        'projects' => $request->user()->projects()->latest()->get(),
    ]);
}
```

Página React:

```text
resources/js/Pages/Projects/Index.tsx
```

## Organização Esperada De Pastas

```text
app/
  Models/
  Http/
    Controllers/
    Requests/
  Policies/

database/
  migrations/
  factories/
  seeders/

resources/
  js/
    Components/
    Layouts/
    Pages/
      Projects/
      Tasks/
      StudySessions/
      Dashboard.tsx
  css/
  views/

routes/
  web.php

tests/
  Feature/
  Unit/
```

## Plano De Desenvolvimento

### Etapa 1 - Entender A Base

- Ler `routes/web.php`.
- Abrir `resources/js/Pages/Dashboard.tsx`.
- Abrir `app/Models/User.php`.
- Abrir migrations em `database/migrations`.
- Entender o fluxo de login já criado pelo Breeze.

### Etapa 2 - Criar Projetos

- Criar model `Project`.
- Criar migration `projects`.
- Criar relacionamento `User hasMany Project`.
- Criar relacionamento `Project belongsTo User`.
- Criar controller `ProjectController`.
- Criar rotas de projetos.
- Criar páginas React para listar, criar, editar e visualizar projetos.
- Criar validações.
- Criar policy de acesso.
- Criar testes.

### Etapa 3 - Criar Tarefas

- Criar model `Task`.
- Criar migration `tasks`.
- Criar relacionamento `Project hasMany Task`.
- Criar relacionamento `Task belongsTo Project`.
- Criar controller `TaskController`.
- Criar rotas de tarefas.
- Criar páginas React para CRUD de tarefas.
- Criar filtros por status e prioridade.
- Criar testes.

### Etapa 4 - Criar Sessões De Estudo

- Criar model `StudySession`.
- Criar migration `study_sessions`.
- Criar relacionamento `Project hasMany StudySession`.
- Criar relacionamento `StudySession belongsTo Project`.
- Criar controller `StudySessionController`.
- Criar rotas.
- Criar páginas React.
- Criar filtros por período.
- Criar testes.

### Etapa 5 - Criar Dashboard

- Criar consultas agregadas no controller do dashboard.
- Enviar dados para React via Inertia props.
- Criar cards de resumo.
- Instalar biblioteca de gráficos.
- Criar gráficos de tarefas e estudo.
- Criar testes para garantir que os dados pertencem ao usuário autenticado.

### Etapa 6 - Melhorias

- Adicionar busca.
- Adicionar paginação.
- Adicionar ordenação.
- Melhorar layout.
- Criar seeders para dados de exemplo.
- Criar factories para testes.

## Comandos Úteis

Subir o projeto:

```bash
docker compose up -d app vite
```

Parar o projeto:

```bash
docker compose down
```

Rodar migrations:

```bash
docker compose run --rm app php artisan migrate
```

Rodar testes:

```bash
docker compose run --rm app php artisan test
```

Rodar build do frontend:

```bash
docker compose run --rm app npm run build
```

Rodar typecheck:

```bash
docker compose run --rm app npm run typecheck
```

## Ideia Central Para Estudo

Sempre que criar uma funcionalidade, tente seguir esta ordem:

```text
Migration
  -> Model
  -> Relacionamentos
  -> Controller
  -> Request/validação
  -> Policy
  -> Route
  -> Page React
  -> Teste
```

Essa ordem ajuda a entender como o Laravel organiza a lógica da aplicação.
