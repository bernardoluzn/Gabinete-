-- e-Jud Sim v0.24 — persistência opcional na nuvem
-- Execute este arquivo no SQL Editor do seu projeto Supabase.

create table if not exists public.ejud_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null,
  app_version integer not null default 24,
  updated_at timestamptz not null default now()
);

alter table public.ejud_saves enable row level security;

-- Recria as políticas de forma idempotente.
drop policy if exists "ejud_select_own" on public.ejud_saves;
drop policy if exists "ejud_insert_own" on public.ejud_saves;
drop policy if exists "ejud_update_own" on public.ejud_saves;
drop policy if exists "ejud_delete_own" on public.ejud_saves;

create policy "ejud_select_own"
on public.ejud_saves
for select
to authenticated
using ((select auth.uid()) = user_id);

create policy "ejud_insert_own"
on public.ejud_saves
for insert
to authenticated
with check ((select auth.uid()) = user_id);

create policy "ejud_update_own"
on public.ejud_saves
for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "ejud_delete_own"
on public.ejud_saves
for delete
to authenticated
using ((select auth.uid()) = user_id);

create index if not exists ejud_saves_updated_at_idx on public.ejud_saves(updated_at desc);
