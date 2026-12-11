-- Ejecuta este script UNA VEZ en Supabase: SQL Editor > New query > Run
create table if not exists public.brews (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  deleted boolean not null default false,
  primary key (user_id, id)
);
create table if not exists public.coffees (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  deleted boolean not null default false,
  primary key (user_id, id)
);
alter table public.brews enable row level security;
alter table public.coffees enable row level security;
create policy "brews: solo el dueño" on public.brews for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "coffees: solo el dueño" on public.coffees for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
