-- EverythingHelper: shared website settings and daily puzzles.
-- Run this in Supabase SQL Editor after creating your project.

create table if not exists public.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('admin'))
);

create table if not exists public.site_settings (
  setting_key text primary key,
  setting_value jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.daily_puzzles (
  puzzle_date date primary key,
  word text not null check (word = lower(word) and word ~ '^[a-z]{4,12}$'),
  math_answer text,
  updated_at timestamptz not null default now()
);

alter table public.user_roles enable row level security;
alter table public.site_settings enable row level security;
alter table public.daily_puzzles enable row level security;

-- This function checks the admin role without exposing the roles table.
create or replace function public.is_everythinghelper_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.user_roles
    where user_id = (select auth.uid())
      and role = 'admin'
  );
$$;

revoke all on function public.is_everythinghelper_admin() from public;
grant execute on function public.is_everythinghelper_admin() to authenticated;

-- Everyone can read published settings and puzzles.
grant select on public.site_settings, public.daily_puzzles to anon, authenticated;
-- Authenticated users may attempt writes, but RLS allows admins only.
grant insert, update, delete on public.site_settings, public.daily_puzzles to authenticated;

drop policy if exists "Public can read site settings" on public.site_settings;
create policy "Public can read site settings"
on public.site_settings for select
to anon, authenticated
using (true);

drop policy if exists "Admins manage site settings" on public.site_settings;
create policy "Admins manage site settings"
on public.site_settings for all
to authenticated
using ((select public.is_everythinghelper_admin()))
with check ((select public.is_everythinghelper_admin()));

drop policy if exists "Public can read daily puzzles" on public.daily_puzzles;
create policy "Public can read daily puzzles"
on public.daily_puzzles for select
to anon, authenticated
using (true);

drop policy if exists "Admins manage daily puzzles" on public.daily_puzzles;
create policy "Admins manage daily puzzles"
on public.daily_puzzles for all
to authenticated
using ((select public.is_everythinghelper_admin()))
with check ((select public.is_everythinghelper_admin()));

-- IMPORTANT: user_roles intentionally has no client-facing policies.
-- After creating your owner account in Supabase Authentication, run this
-- separately in SQL Editor, replacing the UUID with that user's Auth UID:
-- insert into public.user_roles (user_id, role)
-- values ('YOUR-OWNER-AUTH-USER-UUID', 'admin');
