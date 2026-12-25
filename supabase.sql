-- À exécuter dans Supabase > SQL Editor
create table if not exists public.collections (
  user_id uuid primary key references auth.users(id) on delete cascade,
  cards jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.collections enable row level security;
create policy "Users can read their own collection"
on public.collections for select to authenticated
using (auth.uid() = user_id);
create policy "Users can insert their own collection"
on public.collections for insert to authenticated
with check (auth.uid() = user_id);
create policy "Users can update their own collection"
on public.collections for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);