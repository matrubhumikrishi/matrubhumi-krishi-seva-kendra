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


-- Public category photo bucket. Images can be viewed by website visitors.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('category-photos', 'category-photos', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public = true, file_size_limit = 5242880,
  allowed_mime_types = array['image/jpeg','image/png','image/webp'];

drop policy if exists "Public can view category photos" on storage.objects;
create policy "Public can view category photos" on storage.objects
for select to anon, authenticated using (bucket_id = 'category-photos');

drop policy if exists "Admins can upload category photos" on storage.objects;
create policy "Admins can upload category photos" on storage.objects
for insert to authenticated with check (
  bucket_id = 'category-photos' and exists (
    select 1 from public.admin_users a where a.user_id = auth.uid()
  )
);

drop policy if exists "Admins can update category photos" on storage.objects;
create policy "Admins can update category photos" on storage.objects
for update to authenticated using (
  bucket_id = 'category-photos' and exists (
    select 1 from public.admin_users a where a.user_id = auth.uid()
  )
) with check (
  bucket_id = 'category-photos' and exists (
    select 1 from public.admin_users a where a.user_id = auth.uid()
  )
);

drop policy if exists "Admins can delete category photos" on storage.objects;
create policy "Admins can delete category photos" on storage.objects
for delete to authenticated using (
  bucket_id = 'category-photos' and exists (
    select 1 from public.admin_users a where a.user_id = auth.uid()
  )
);
