# EverythingHelper Supabase setup

This repository stays hosted on GitHub Pages. Supabase will provide online sign-in and shared website settings.

## Database setup

1. Create a Supabase project.
2. Open **SQL Editor → New query**.
3. Paste and run the contents of [schema.sql](./schema.sql).
4. Create your owner account in **Authentication → Users**.
5. Copy that user's **UID** and run the owner-role insert shown at the bottom of `schema.sql`, replacing the placeholder UUID.

Do not put a service-role key, database password, or other secret in this repository or in browser code. The website will use only the project's public publishable/anon key. The owner role is assigned from the trusted Supabase SQL Editor, never from the public website.

The website's Supabase URL and public key still need to be connected in `index.html`. The in-site editor and shared settings will be completed after the project URL and public key are available.
