---
name: new-work-item
description: Log a new public work item (talk, workshop, aws-samples repo, published training) on the Work page of lawtonpittenger.com.
---

# New work item

This repo is the Jekyll source for lawtonpittenger.com. Work items (talks,
workshops, published training content, open-source repos) live in
`_work/` (a Jekyll collection) and use `_layouts/work.html`. See
`CLAUDE.md` and `docs/CONTEXT.md` for full repo context if you haven't
already — in particular, this page exists to showcase the public-facing
side of Lawton's work at AWS (conference talks, workshops, published
training), which matters for his SANS facilitator application.

## Steps

1. Make sure you're on the `dev` branch (`git checkout dev`; create it from
   `main` if it doesn't exist yet), and pull latest.
2. Ask the user for whatever isn't given: title, date (month is usually
   enough), type, venue, and a link if there is one.
3. Create `_work/slug.md` with this front matter:

   ```yaml
   ---
   title: "Talk/Workshop/Repo Title Here"
   date: YYYY-MM-DD          # exact day not critical, sorts by this
   type: talk                 # aws-blog | workshop | talk | training | guide | sample-code
   venue: "AWS re:Invent 2026" # optional — conference/event name
   url: "https://..."          # optional — primary external link
   ---
   ```

4. Write a short description in the body (a couple sentences — what it was,
   what it covered). Keep customer-specific details out; public-facing
   content only (see `docs/CONTEXT.md` for why).
5. Preview locally: `./bin/serve`, check `http://localhost:4000/work/` and
   the item page itself.
6. Commit to `dev` (not `main`). Publish later via PR `dev` → `main`,
   squash-merged.

## Notes

- Item URLs are `/work/:path/` per the collection's `permalink` in
  `_config.yml`, where `:path` is the filename slug.
- `work/index.md` sorts items by `date` (newest first) — keep `date`
  reasonably accurate even for older things being backfilled.
- `type` drives the little tag badge next to the title — keep it one of
  the existing values above unless there's a good reason to add a new one
  (and if you do, update this list).
