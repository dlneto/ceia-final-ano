-- Ceia de Final de Ano 2026/2027 — YAH Church Campinas
-- Rode no SQL Editor do Supabase

create table public.inscricoes (
  id uuid primary key default gen_random_uuid(),
  nome text not null check (char_length(nome) between 3 and 120),
  data_nascimento date not null,
  sexo text not null check (sexo in ('Masculino','Feminino')),
  telefone text not null check (char_length(telefone) between 10 and 20),
  email text not null check (email like '%@%.%'),
  criado_em timestamptz not null default now()
);

create table public.acompanhantes (
  id uuid primary key default gen_random_uuid(),
  inscricao_id uuid not null references public.inscricoes(id) on delete cascade,
  nome text not null check (char_length(nome) between 3 and 120),
  sexo text not null check (sexo in ('Masculino','Feminino')),
  adulto boolean not null,
  criado_em timestamptz not null default now()
);

alter table public.inscricoes enable row level security;
alter table public.acompanhantes enable row level security;

-- Público só pode inserir (formulário). Leitura só pelo painel do Supabase.
create policy "publico insere inscricao" on public.inscricoes
  for insert to anon with check (true);

create policy "publico insere acompanhante" on public.acompanhantes
  for insert to anon with check (true);
