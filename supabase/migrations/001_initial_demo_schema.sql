-- Roger's Barber: initial demo schema for Supabase Free.
-- Apply only to a fresh prototype project. Never expose service_role keys in apps.

create table if not exists public.app_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('owner', 'admin', 'barber', 'client')),
  created_at timestamptz not null default now()
);

alter table public.app_profiles enable row level security;

create policy "users can read their own profile"
  on public.app_profiles
  for select
  to authenticated
  using (user_id = auth.uid());

create or replace function public.current_user_has_admin_access()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.app_profiles
    where user_id = (select auth.uid())
      and role in ('owner', 'admin')
  );
$$;

revoke all on function public.current_user_has_admin_access() from public;
grant execute on function public.current_user_has_admin_access() to authenticated;

create table if not exists public.demo_clients (
  id text primary key,
  name text not null check (char_length(trim(name)) between 1 and 120),
  contact_label text not null default 'Contato fictício — não funcional',
  is_archived boolean not null default false,
  updated_at timestamptz not null default now()
);

alter table public.demo_clients enable row level security;

create policy "admins can read demo clients"
  on public.demo_clients
  for select
  to authenticated
  using ((select public.current_user_has_admin_access()));

create policy "admins can insert demo clients"
  on public.demo_clients
  for insert
  to authenticated
  with check ((select public.current_user_has_admin_access()));

create policy "admins can update demo clients"
  on public.demo_clients
  for update
  to authenticated
  using ((select public.current_user_has_admin_access()))
  with check ((select public.current_user_has_admin_access()));

create policy "admins can delete demo clients"
  on public.demo_clients
  for delete
  to authenticated
  using ((select public.current_user_has_admin_access()));

grant select, insert, update, delete on public.demo_clients to authenticated;
revoke all on public.demo_clients from anon;

-- No public self-registration into staff roles is provided by this schema.
-- Provision app_profiles roles from a trusted owner/admin workflow only.
