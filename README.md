# Spring Boot Learning Tracker

A static GitHub Pages tracker for the 46-video Coder Army Spring Boot playlist and its 46 companion notes/project folders.

## Included
- `index.html` — responsive checklist and dashboard.
- `course-data.json` — 46 lecture titles and 46 notes/project entries.
- `supabase-schema.sql` — table and row-level security setup for cross-device sync.

## Starting progress
- Lectures 1–16 marked complete.
- Notes 1–5 marked complete.
- Overall: 21/92 (22.8%).

## Publish on GitHub Pages
1. Create a **public** GitHub repository named `spring-boot-learning-tracker`.
2. Upload `index.html`, `course-data.json`, `supabase-schema.sql`, and this README to the repository root.
3. In the repository, open **Settings → Pages**.
4. Under Build and deployment, select **Deploy from a branch**, choose `main` and `/ (root)`, then Save.
5. Wait for GitHub Pages to publish the site.

## Enable cross-device cloud sync (Supabase)
1. Create a free project at https://supabase.com/.
2. In Supabase, open **SQL Editor**, paste and run `supabase-schema.sql`.
3. Open **Project Settings → API** (or API Keys). Copy the Project URL and the **anon / publishable** key. Never use the `service_role` key in a browser.
4. Open your published tracker and click **Cloud sync settings**.
5. Paste the URL and anon/publishable key, enter your email and click **Save & send sign-in link**.
6. Open the email sign-in link. On your phone and laptop, open the same tracker URL, enter the same Supabase URL/key and sign in with the same email.

The tracker uses Supabase Auth email OTP and a row-level-security-protected table so each signed-in user can access only their own progress. The Supabase URL and anon/publishable key are public client configuration; RLS is what protects the data.

## Local preview
Open `index.html` in a modern browser. Without Supabase configuration, progress is stored in that browser only. Cross-device sync requires the Supabase setup above.
