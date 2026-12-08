-- Run this once in Supabase: SQL Editor > New query > paste > Run
create table mechanics (
  id uuid primary key references auth.users(id) on delete cascade,
  name text not null, phone text not null, city text not null,
  skills text[] default '{}', years int default 0, rate int default 0,
  bio text default '', avail boolean default true,
  created_at timestamptz default now()
);
create table reviews (
  id uuid primary key default gen_random_uuid(),
  mechanic_id uuid not null references mechanics(id) on delete cascade,
  author_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  who text not null, stars int not null check (stars between 1 and 5),
  text text default '', created_at timestamptz default now(),
  unique (mechanic_id, author_id),
  check (mechanic_id <> author_id)
);
alter table mechanics enable row level security;
alter table reviews enable row level security;
-- Anyone (even logged out) can browse, so Google can see the content
create policy "public read mechanics" on mechanics for select using (true);
create policy "public read reviews" on reviews for select using (true);
-- A mechanic can only create/edit/delete their own profile
create policy "own mechanic insert" on mechanics for insert with check (id = auth.uid());
create policy "own mechanic update" on mechanics for update using (id = auth.uid());
create policy "own mechanic delete" on mechanics for delete using (id = auth.uid());
-- Logged-in users can review once per mechanic, never themselves
create policy "logged in review" on reviews for insert with check (author_id = auth.uid());
create policy "own review delete" on reviews for delete using (author_id = auth.uid());
