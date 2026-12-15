# Evenpath landing page + waitlist

Static landing page (no build step) for validating the GLP-1 companion tracker. Emails go to a Supabase table.

Files
- `index.html`: the page (English copy, US audience)
- `config.js`: Supabase URL + anon key (empty = preview mode, nothing saved)
- `supabase/waitlist.sql`: table + insert-only RLS policy

## Connect the waitlist (5 min)
1. Create a free project at supabase.com.
2. SQL Editor → paste `supabase/waitlist.sql` → Run.
3. Project Settings → API → copy the Project URL and the `anon public` key into `config.js`.

## Deploy
- GitHub Pages: public repo → Settings → Pages → Deploy from branch `main` / root.
- Or drag the folder into Netlify Drop / Vercel.

## Track the short-form test
Give each video its own link, e.g.
- `?utm_source=tiktok&utm_content=week1-side-effects`
- `?utm_source=tiktok&utm_content=site-rotation`
- `?utm_source=reels&utm_content=plateau`

Then in Supabase: `select utm_source, utm_content, count(*) from waitlist group by 1,2 order by 3 desc;`

## Copy rules kept
- No drug trademark in the product name; brand names only in FAQ/footer with ® and a non-affiliation note.
- No dosing advice, diagnosis or medical-device claims; "consult your doctor" notice in FAQ and footer.
