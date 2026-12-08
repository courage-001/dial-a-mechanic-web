-- Run once in Supabase: SQL Editor > New query > paste > Run
create table requests (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null, phone text not null, city text not null,
  car text not null, year int, category text not null,
  urgency text not null default 'Soon', description text not null,
  status text not null default 'open',
  created_at timestamptz default now()
);
alter table requests enable row level security;
-- Only the owner and registered mechanics can see requests (phone numbers stay private from the public)
create policy "owner or mechanic read" on requests for select
  using (owner_id = auth.uid() or exists (select 1 from mechanics m where m.id = auth.uid()));
create policy "own insert" on requests for insert with check (owner_id = auth.uid());
create policy "own update" on requests for update using (owner_id = auth.uid());
create policy "own delete" on requests for delete using (owner_id = auth.uid());
