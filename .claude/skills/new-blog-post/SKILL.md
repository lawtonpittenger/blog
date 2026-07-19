---
name: new-blog-post
description: Scaffold a new blog post on lawtonpittenger.com (Jekyll _posts file, correct filename/front matter), preview it locally, and get it onto the dev branch.
---

# New blog post

This repo is the Jekyll source for lawtonpittenger.com. Blog posts live in
`_posts/` and use `_layouts/post.html`. See `CLAUDE.md` and
`docs/CONTEXT.md` for full repo context if you haven't already.

## Steps

1. Make sure you're on the `dev` branch (`git checkout dev`; create it from
   `main` if it doesn't exist yet), and pull latest.
2. Ask the user for a title if not given. Slugify it for the filename.
3. Create `_posts/YYYY-MM-DD-slug.md` (today's date unless the user says
   otherwise) with this front matter:

   ```yaml
   ---
   title: "Post Title Here"
   date: YYYY-MM-DD
   tags: [tag-one, tag-two]   # optional, omit if none
   ---
   ```

   Layout doesn't need to be set — `_config.yml` defaults it to `post` for
   everything in `_posts/`.
4. Write the body in Markdown below the front matter.
5. Preview locally: `./bin/serve`, check `http://localhost:4000/blog/` and
   the post itself render correctly (dark theme, nav, tags if used).
6. Commit to `dev` (not `main` — see the Git workflow section in
   `CLAUDE.md`). When the user is ready to publish, that's a PR
   `dev` → `main`, squash-merged.

## Notes

- Post URLs are `/blog/:title/` per the `permalink` setting in
  `_config.yml` — don't add your own `permalink` in front matter unless you
  want to override that.
- `site.posts` (used by `blog/index.md`) is sorted newest-first
  automatically by Jekyll.
