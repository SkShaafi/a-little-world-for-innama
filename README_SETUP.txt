A LITTLE WORLD FOR INNAMA — UPGRADE PACK

Files
- index.html: original surprise page, updated with optional consent-based private answer submission.
- admin.html: private dashboard with email/password sign-in, answer list and read status.
- supabase_setup.sql: database table and row-level security policies.

IMPORTANT: The website and dashboard are not connected until you configure Supabase.

Setup
1. Create a Supabase project.
2. In Authentication > Users, create your own admin email/password account. Disable public sign-ups if you do not need them.
3. Copy the admin user's UUID.
4. Replace ADMIN_UUID in supabase_setup.sql with that UUID, then run the SQL in Supabase SQL Editor.
5. In Project Settings > API, copy the Project URL and anon/public key.
6. In both index.html and admin.html, replace:
   - PASTE_SUPABASE_PROJECT_URL
   - PASTE_SUPABASE_ANON_KEY
   - PASTE_ADMIN_AUTH_USER_UUID
7. Deploy index.html and admin.html to your static host. Keep admin.html URL private; authentication and database RLS are the actual protection, not the hidden URL.
8. Test with a sample submission, then sign in at /admin.html.

Security notes
- NEVER use the Supabase service_role/secret key in browser code.
- The SQL policies let visitors submit only; visitors cannot read submissions.
- Only the configured admin account can read or mark submissions as read.
- Answers are optional. The page explains the submission and requires a consent checkbox before saving.
- Avoid asking for passwords, addresses, phone numbers, or other sensitive personal information.
- Public static pages can be opened by anyone with the link. Only publish media both people are comfortable sharing.

Current source page was a single self-contained HTML file with embedded photos. It did not contain the earlier video clips, so this upgrade preserves its existing embedded imagery and content. If you want the two clips included, add them separately as local assets and update the gallery section.
