-- Matrubhumi Krishi Seva Kendra CMS schema
-- Run this entire file in Supabase Dashboard -> SQL Editor -> New query.
create table if not exists public.site_content (
  content_key text primary key,
  content_value text not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.site_content enable row level security;
alter table public.admin_users enable row level security;
grant select on public.site_content to anon, authenticated;
grant insert, update, delete on public.site_content to authenticated;
grant select on public.admin_users to authenticated;
drop policy if exists "Public can read site content" on public.site_content;
create policy "Public can read site content" on public.site_content for select to anon, authenticated using (true);
drop policy if exists "Admins can insert site content" on public.site_content;
create policy "Admins can insert site content" on public.site_content for insert to authenticated
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins can update site content" on public.site_content;
create policy "Admins can update site content" on public.site_content for update to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins can delete site content" on public.site_content;
create policy "Admins can delete site content" on public.site_content for delete to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins can read own membership" on public.admin_users;
create policy "Admins can read own membership" on public.admin_users for select to authenticated
using (user_id = auth.uid());

-- After creating your admin user under Authentication -> Users, copy their User UID.
-- Then run this separately in SQL Editor, replacing YOUR-USER-UUID:
-- insert into public.admin_users (user_id) values ('YOUR-USER-UUID');
