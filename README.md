# Matrubhumi Krishi Seva Kendra Website

Bilingual starter website for Matrubhumi Krishi Seva Kendra, Tambve, Solapur.

## Included
- Responsive Marathi + English public website
- Click-to-call, email and WhatsApp links
- Business details and product/service sections

## Publish with GitHub Pages
1. Open this repository on GitHub.
2. Go to Settings → Pages.
3. Under Build and deployment, choose Deploy from a branch.
4. Select branch `main` and folder `/(root)`, then Save.
5. Wait for GitHub Pages to publish; the site URL will appear on that page.

You can alternatively import the repository into Vercel for deployment and a custom domain.

## Admin dashboard status
A secure admin dashboard is not enabled yet. It requires authentication plus database access policies; a browser-only password check is not secure. The next implementation step is to connect a Supabase project, configure email/password sign-in, apply reviewed Row Level Security policies, create your admin account, and connect editable content to the website. Never put a Supabase service-role key or admin password in public website code.
