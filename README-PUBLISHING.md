# OUTR MCA Department Website — Question 8

This is a static HTML/CSS/JavaScript website. Student account registration and login use Supabase Auth. Student profile rows are created by a database trigger in the existing `public.profiles` table.

## 1. Configure Supabase

1. In Supabase, keep **Authentication → Sign In / Providers → Allow new users to sign up** enabled.
2. Keep the Email provider enabled and email confirmation enabled if you want students to verify their email addresses.
3. Open **Project Settings → API Keys** and copy the **Publishable key** (not a secret/service-role key).
4. Open `supabase-config.js` and replace `PASTE_YOUR_SUPABASE_PUBLISHABLE_KEY_HERE` with that publishable key. The project URL is already filled in.
5. Never put the database password, secret key, or service-role key in this website or commit them to GitHub.

### Profile trigger

The website sends the student's full name as Supabase Auth user metadata. The existing `on_auth_user_created` trigger should copy that metadata into `public.profiles`.

The file `supabase-profile-trigger.sql` contains the matching trigger function. In Supabase SQL Editor, run it if the existing `public.create_user_profile()` function does not correctly insert `id`, `full_name`, and `email`. The trigger itself is already present in the database setup described during the project walkthrough; do not create a second trigger with a different name.

The frontend deliberately does **not** insert profile rows directly. This avoids duplicate rows and lets the database trigger create the profile securely. Keep Row Level Security enabled. Users should only be able to read/update their own profile.

## 2. Configure authentication redirect URLs

In Supabase, open **Authentication → URL Configuration**.

- Set **Site URL** to the final production Vercel URL after the first deployment, for example `https://your-project.vercel.app` (use your actual URL).
- Add the local development URL to **Redirect URLs**, such as `http://127.0.0.1:5500/**` when using VS Code Live Server.
- Add the exact production URL and a wildcard path, for example `https://your-project.vercel.app/**`.
- If you use a custom domain later, add that domain too.

Do not use the example domain literally. The website passes its current origin/path as the email confirmation redirect.

## 3. Test locally before deployment

1. Extract this project folder.
2. Confirm `index.html`, `supabase-config.js`, `robots.txt`, and `sitemap.xml` are together in the project root.
3. Add the publishable key to `supabase-config.js`.
4. Run the folder using VS Code Live Server or another local HTTP server. Do not rely on opening `index.html` as a `file://` URL.
5. Add the local server URL to Supabase Redirect URLs.
6. Register with an email inbox you can access. Confirm the email if confirmation is enabled.
7. In Supabase **Authentication → Users**, confirm the user exists.
8. In **Table Editor → public → profiles**, confirm the matching profile row exists with the same user UUID, full name, and email.
9. Log out, then log in with the same credentials. Refresh the page and verify the session is retained; use Logout and verify the header returns to Login / Sign Up.

A profile row is created by the database trigger when the Auth user is created. If Auth Users contains the user but `profiles` remains empty, inspect the trigger/function and the SQL Editor logs before trying another signup.

## 4. Deploy on Vercel (not GitHub Pages)

GitHub remains the source-code repository; Vercel hosts the public website.

1. Push the updated project files to the root of your existing GitHub repository `outr-mca-department`.
2. Sign in to Vercel and choose **Add New → Project**.
3. Import the `Shibaprasadbsc/outr-mca-department` GitHub repository (choose the exact repository you own).
4. For Framework Preset, choose **Other** if Vercel does not detect one.
5. Leave Build Command empty and set Output Directory to `.` / the repository root. This is a plain static HTML project; no build command is required.
6. Click Deploy and wait for the deployment to finish.
7. Open the Vercel-generated URL and test the home page and auth modal.
8. Add the Vercel URL to Supabase **Authentication → URL Configuration** as described above.

You do not need GitHub Pages for this assignment if the instructor has disallowed it. You may turn GitHub Pages off under GitHub repository **Settings → Pages**. Keep the GitHub repository; Vercel deploys from it.

## 5. Basic SEO after deployment

Before submitting the sitemap:

1. Replace `YOUR-VERCEL-DOMAIN` in `sitemap.xml` with the real Vercel hostname, keeping the trailing slash on the home page URL.
2. Replace the same placeholder in `robots.txt` so the Sitemap line points to the real `/sitemap.xml` URL.
3. Commit and push those two changes; Vercel will redeploy.
4. Open Google Search Console, add the deployed URL as a URL-prefix property, and complete the verification method Google provides. The existing `google739605133d96d42d.html` file can be used only if Search Console gives you that exact verification filename/content; otherwise upload the newly supplied verification file or use its meta-tag method.
5. In Search Console, submit `https://YOUR-VERCEL-DOMAIN/sitemap.xml` using your actual hostname, then inspect the home page URL and request indexing.

Sitemap submission helps search engines discover the page but does not guarantee indexing or ranking. Keep page titles/descriptions accurate and publish only department information and images you are permitted to use.

## 6. Security and scope notes

- The Supabase publishable key is intended for browser use; database access must be controlled by RLS policies.
- Never expose a Supabase secret/service-role key or database password in frontend code.
- Supabase Auth handles password storage and verification. This website does not store raw passwords in `public.profiles`.
- The contact form and event-registration controls remain demonstration-only and do not send email or store submissions. Do not describe those as live backend features unless a separate backend is implemented.
- The website is an academic project and should not be presented as the university's official website unless authorized.
