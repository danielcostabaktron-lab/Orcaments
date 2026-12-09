-- Rode este script no Supabase: SQL Editor > New query > Run.
-- Cria a tabela que guarda os orçamentos e libera acesso só para usuários logados.

create table if not exists public.registros (
  id         text primary key,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.registros enable row level security;

create policy "logados leem" on public.registros
  for select to authenticated using (true);

create policy "logados inserem" on public.registros
  for insert to authenticated with check (true);

create policy "logados atualizam" on public.registros
  for update to authenticated using (true) with check (true);

create policy "logados apagam" on public.registros
  for delete to authenticated using (true);
