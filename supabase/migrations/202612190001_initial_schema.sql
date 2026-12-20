-- Esquema inicial JCAO STUDY PRO
create table if not exists public.profiles(id uuid primary key references auth.users(id) on delete cascade, display_name text, created_at timestamptz not null default now(), updated_at timestamptz not null default now());
create table if not exists public.user_roles(user_id uuid primary key references auth.users(id) on delete cascade, role text not null check(role in ('admin','student')), created_at timestamptz not null default now());
create table if not exists public.study_progress(id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade, subject_id text not null, completed_units integer[] not null default '{}', updated_at timestamptz not null default now(), unique(user_id,subject_id));
alter table public.profiles enable row level security; alter table public.user_roles enable row level security; alter table public.study_progress enable row level security;
create or replace function public.is_admin() returns boolean language sql stable security definer set search_path='' as $$ select exists(select 1 from public.user_roles where user_id=(select auth.uid()) and role='admin'); $$;
create policy "profiles read own or admin" on public.profiles for select to authenticated using((select auth.uid())=id or (select public.is_admin()));
create policy "profiles insert own" on public.profiles for insert to authenticated with check((select auth.uid())=id);
create policy "profiles update own" on public.profiles for update to authenticated using((select auth.uid())=id) with check((select auth.uid())=id);
create policy "roles readable by self or admin" on public.user_roles for select to authenticated using((select auth.uid())=user_id or (select public.is_admin()));
create policy "progress read own or admin" on public.study_progress for select to authenticated using((select auth.uid())=user_id or (select public.is_admin()));
create policy "progress insert own" on public.study_progress for insert to authenticated with check((select auth.uid())=user_id);
create policy "progress update own" on public.study_progress for update to authenticated using((select auth.uid())=user_id) with check((select auth.uid())=user_id);
create policy "progress delete own" on public.study_progress for delete to authenticated using((select auth.uid())=user_id);
-- Crie/convide o administrador em Authentication > Users e depois execute:
-- insert into public.user_roles(user_id,role) select id,'admin' from auth.users where email='junior.oliveira.fm2c@gmail.com' on conflict(user_id) do update set role=excluded.role;
