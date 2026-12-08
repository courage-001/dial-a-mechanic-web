# Dial a Mechanic: setup guide

Files: index.html (the site), schema.sql (database), robots.txt, sitemap.xml

## 1. Backend (Supabase, free tier)
1. Create an account and a new project at supabase.com.
2. SQL Editor > New query > paste schema.sql > Run.
3. Project Settings > API: copy the Project URL and the anon public key.
4. Open index.html and paste them into SUPABASE_URL and SUPABASE_KEY at the top of the script.
5. Authentication > Providers > Email: for testing you can turn off "Confirm email". Turn it back on when you go live.
6. Authentication > URL Configuration: set Site URL to your final domain.

## 2. Publish
Upload this whole folder to Netlify, Cloudflare Pages or any web host, then connect your domain.
Replace YOURDOMAIN.com in index.html (canonical link), robots.txt and sitemap.xml.

## 3. Google
1. Go to search.google.com/search-console and add your domain.
2. Submit https://YOURDOMAIN.com/sitemap.xml.
3. Expect days to weeks before it appears in search.

## Notes for the developer
- Mechanic phone numbers are public by design (customers dial them).
- The directory is readable without login; only reviews and mechanic profiles need login.
- index.html injects JSON-LD (AutoRepair + ratings) from live data. For stronger SEO, next step is a build script that generates one static page per mechanic and per city, and adds them to sitemap.xml.
