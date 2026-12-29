-- Run this once in Supabase Dashboard > SQL Editor.
create table if not exists public.learning_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  progress jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.learning_progress enable row level security;

create policy "Users can read their own learning progress"
on public.learning_progress for select
to authenticated
using (auth.uid() = user_id);

create policy "Users can insert their own learning progress"
on public.learning_progress for insert
to authenticated
with check (auth.uid() = user_id);

create policy "Users can update their own learning progress"
on public.learning_progress for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
