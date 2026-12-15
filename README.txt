BRIGHT STARS SCHOOL - SETUP GUIDE

PACKAGE CONTENTS
- index.html: teacher dashboard, data entry and PDF generation.
- supabase.js: project connection configuration.
- database_setup.sql: required database tables, trigger and starter RLS policies.
- README.txt: this guide.

SETUP
1. Create a Supabase project.
2. Open SQL Editor -> New query. Paste all contents of database_setup.sql and Run.
3. In Supabase Dashboard, open Authentication -> Providers (sometimes shown as Sign In / Providers).
4. Enable Anonymous Sign-Ins / Anonymous provider.
5. In Project Settings -> API, copy Project URL and publishable key (or legacy anon key).
6. Open supabase.js in a text editor. Replace YOUR_SUPABASE_PROJECT_URL and YOUR_SUPABASE_PUBLISHABLE_KEY.
7. Keep index.html and supabase.js in the same folder.
8. Host the folder on a static web host (or use a local web server) and open index.html.
9. The dashboard starts automatically without asking for teacher email or password.

IMPORTANT LOGIN / SECURITY
This version uses Supabase anonymous authentication. The teacher does not enter an email or password, but Supabase creates a temporary anonymous account/session behind the scenes.
Anyone who can open the website can obtain an anonymous session. The included prototype RLS policies allow authenticated sessions to access shared school records. This is NOT safe for a public production school system. Before using real student data, implement teacher identity verification, role-based access, restricted approvals, and audit logging.
Never put a Supabase service_role/secret key in browser files. Only use the publishable key (or legacy anon key).

FEATURES IN THIS STARTER
- Left-side navigation and responsive dashboard.
- Teacher profile and school profile forms.
- Classes, subjects, academic years, terms and statuses.
- Student registration and Excel import (columns: name, class).
- Mark entry and Excel import (columns: name, class, marks obtained, maximum).
- Submission list, class/year/term filters and approve action.
- Conduct marks stored separately from lesson marks.
- Student register, marks submission, report cards and performance PDFs.
- Report-card PDF styling follows the uploaded example: Rwanda/Ministry heading, school name/address, framed student details, blue-bordered tables, grade remarks, conduct section, teacher/headteacher signature lines and jury decision.

PLEASE VERIFY BEFORE OFFICIAL USE
- Confirm the school's official grading thresholds and grade comments. Current starter scale: A >=80, B >=70, C >=60, S >=50, E >=40, F below 40.
- Confirm which assessment types should appear in midterm and end-of-term reports. Current midterm includes quizzes/CAT/midterm; end-of-term includes exam assessments.
- The current class rank is a placeholder and should be implemented against the school's approved ranking rules.
- The report's registration number field displays a dash until registration numbers are added to the student database.
- The logo URL must be publicly fetchable for inclusion in the PDF; configure CORS/public storage as needed.
- The report uses typed teacher/class-teacher names and signature lines; uploaded signature images and approval workflow can be added.
