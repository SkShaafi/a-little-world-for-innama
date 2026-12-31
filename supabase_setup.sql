-- A LITTLE WORLD FOR INNAMA — PRIVATE ANSWERS SETUP
-- 1) Create your own Supabase project.
-- 2) In Authentication > Users, create the admin login you will use for admin.html.
-- 3) Copy that user's UUID and replace ADMIN_UUID below before running this SQL.
-- 4) Never put the service_role key in either HTML file. Use only the anon/public key.

-- Replace this UUID in every occurrence below with your admin Auth user UUID.
create table if not exists public.innama_answers (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  answers jsonb not null default '{}'::jsonb,
  forever_answer text not null default 'Not answered',
  submitted_at timestamptz not null default now(),
  read_at timestamptz null
);

alter table public.innama_answers enable row level security;

-- Public visitors can INSERT only rows addressed to this exact admin account.
-- They cannot SELECT or UPDATE any rows.
drop policy if exists "visitor can submit answers" on public.innama_answers;
create policy "visitor can submit answers"
on public.innama_answers for insert to anon, authenticated
with check (
  owner_id = 'ADMIN_UUID'::uuid
  and jsonb_typeof(answers) = 'object'
  and length(forever_answer) <= 100
);

-- Only the admin account can read its submissions.
drop policy if exists "admin can read own answers" on public.innama_answers;
create policy "admin can read own answers"
on public.innama_answers for select to authenticated
using (auth.uid() = 'ADMIN_UUID'::uuid and owner_id = auth.uid());

-- Only the admin account can mark its submissions as read.
drop policy if exists "admin can update own answers" on public.innama_answers;
create policy "admin can update own answers"
on public.innama_answers for update to authenticated
using (auth.uid() = 'ADMIN_UUID'::uuid and owner_id = auth.uid())
with check (auth.uid() = 'ADMIN_UUID'::uuid and owner_id = auth.uid());

grant insert on public.innama_answers to anon, authenticated;
grant select, update on public.innama_answers to authenticated;
