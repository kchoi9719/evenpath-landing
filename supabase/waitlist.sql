-- Run once in Supabase: SQL Editor > New query > paste > Run.
create extension if not exists citext;

create table if not exists public.waitlist (
  id           bigint generated always as identity primary key,
  email        citext not null unique check (char_length(email) <= 254 and email ~ '^[^\s@]+@[^\s@]+\.[^\s@]{2,}$'),
  medication   text check (medication in ('semaglutide','tirzepatide','other','not_started')),
  stage        text check (stage in ('starting_soon','0-4w','1-3m','3m+')),
  utm_source   text check (char_length(utm_source) <= 100),
  utm_medium   text check (char_length(utm_medium) <= 100),
  utm_campaign text check (char_length(utm_campaign) <= 100),
  utm_content  text check (char_length(utm_content) <= 100),
  referrer     text check (char_length(referrer) <= 500),
  created_at   timestamptz not null default now()
);

alter table public.waitlist enable row level security;

-- Visitors (anon) may only add a row. Nobody can read the list with the public key.
drop policy if exists "anon can join waitlist" on public.waitlist;
create policy "anon can join waitlist" on public.waitlist
  for insert to anon with check (true);

grant insert on public.waitlist to anon;

-- Handy views for the dashboard (run as needed):
-- select count(*) from waitlist;
-- select utm_source, utm_content, count(*) from waitlist group by 1,2 order by 3 desc;
-- select medication, stage, count(*) from waitlist group by 1,2 order by 3 desc;
