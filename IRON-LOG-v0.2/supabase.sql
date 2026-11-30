create table if not exists public.iron_logs (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null);
alter table public.iron_logs enable row level security;
create policy "Own training data" on public.iron_logs for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
