-- ScanGrade 50: one private JSON document per teacher.
-- Run this in Supabase Dashboard -> SQL Editor.
create table if not exists public.scangrade_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.scangrade_user_data enable row level security;

drop policy if exists "Teachers can read their own ScanGrade data" on public.scangrade_user_data;
create policy "Teachers can read their own ScanGrade data"
on public.scangrade_user_data for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Teachers can insert their own ScanGrade data" on public.scangrade_user_data;
create policy "Teachers can insert their own ScanGrade data"
on public.scangrade_user_data for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Teachers can update their own ScanGrade data" on public.scangrade_user_data;
create policy "Teachers can update their own ScanGrade data"
on public.scangrade_user_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

grant select, insert, update on public.scangrade_user_data to authenticated;
