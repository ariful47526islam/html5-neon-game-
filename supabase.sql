-- Neon Breaker global leaderboard (Supabase / Postgres)
-- Anyone may read the board and add one well-formed score.
-- Nobody may edit or delete scores through the public API.

create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 20),
  score integer not null check (score > 0 and score <= 100000),
  level integer not null check (level >= 1 and level <= 100),
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;

drop policy if exists "scores are readable by everyone" on public.scores;
create policy "scores are readable by everyone"
  on public.scores
  for select
  to anon, authenticated
  using (true);

drop policy if exists "anyone can add a valid score" on public.scores;
create policy "anyone can add a valid score"
  on public.scores
  for insert
  to anon, authenticated
  with check (
    char_length(name) between 1 and 20
    and score > 0 and score <= 100000
    and level >= 1 and level <= 100
  );

grant select, insert on public.scores to anon, authenticated;
