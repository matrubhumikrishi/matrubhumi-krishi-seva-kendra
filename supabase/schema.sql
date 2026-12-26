-- Starter database schema for a future Supabase CMS.
-- Review before applying in your own Supabase project.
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

create policy "Public can read site content"
on public.site_content for select to anon, authenticated using (true);

create policy "Admins can insert site content"
on public.site_content for insert to authenticated
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

create policy "Admins can update site content"
on public.site_content for update to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

create policy "Admins can delete site content"
on public.site_content for delete to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

create policy "Admins can read own membership"
on public.admin_users for select to authenticated
using (user_id = auth.uid());
