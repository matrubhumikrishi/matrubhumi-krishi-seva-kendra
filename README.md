# Matrubhumi Krishi Seva Kendra Website

Bilingual Marathi + English website for Matrubhumi Krishi Seva Kendra, Tambve, Solapur.

## Included
- Responsive public website with phone, email and WhatsApp links
- Supabase-backed editable website text
- Private admin login page at `/admin.html`
- Supabase Row Level Security: only the explicitly enrolled admin user can change site content

## 1. Apply the Supabase database schema
1. Open the Supabase project dashboard.
2. Choose **SQL Editor → New query**.
3. Open `supabase/schema.sql` in this repository, copy its complete contents into the editor, and click **Run**.

## 2. Create your private admin login
1. In Supabase, open **Authentication → Users → Add user**.
2. Create a user with your own email and a strong password. Do not enable public sign-ups.
3. Copy that user's **UID**.
4. In Supabase **SQL Editor**, run this statement, replacing the placeholder with the copied UID:
   ```sql
   insert into public.admin_users (user_id) values ('YOUR-USER-UUID');
   ```
   This step is essential: having an Auth account alone does not grant admin permissions.

## 3. Publish with GitHub Pages
1. Open this repository on GitHub.
2. Go to **Settings → Pages**.
3. Under Build and deployment, choose **Deploy from a branch**.
4. Select branch `main` and folder `/(root)`, then Save.
5. Wait for GitHub Pages to publish; the site URL will appear on that page.

You can alternatively import the repository into Vercel for deployment and a custom domain.

## Admin usage
Open `/admin.html`, sign in with the Supabase admin email/password, edit the text fields and save. Refresh the public website to see the updates.

## Security notes
- The publishable key in browser code is designed to be public; database access is protected by Row Level Security.
- Never put a Supabase secret key, service-role key, database password, or admin password in this repository.
- Do not grant admin membership to anyone else's Auth UID.
