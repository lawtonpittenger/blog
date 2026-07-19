# lawtonpittenger.com

Jekyll source for Lawton's portfolio/blog, hosted on GitHub Pages at the
custom domain `lawtonpittenger.com`. For the full story (why this exists,
decisions made, AWS teardown history, content roadmap) see
`docs/CONTEXT.md` — read it at the start of any new session on this repo.

## Stack

- Jekyll 3.9 via the `github-pages` gem, which pins exact versions to match
  GitHub's actual server-side Pages build — don't bump gem versions by hand;
  if GitHub updates its build image, run `bundle update github-pages`.
- Ruby: use Homebrew's `ruby` (`/opt/homebrew/opt/ruby/bin`), not the system
  Ruby. Current Ruby (4.0.6 at time of writing) is *newer* than the pinned
  `liquid` gem (4.0.3) expects — `liquid` still calls the legacy
  `Object#tainted?`/`#untaint` API Ruby removed in 3.2. `bin/ruby_compat_shim.rb`
  no-ops those methods and is loaded via `RUBYOPT` by the scripts below. Don't
  remove it unless `github-pages` bumps to a `liquid` version that's dropped
  the taint calls.
- `theme: null` is set explicitly in `_config.yml` — the `github-pages` gem
  otherwise silently defaults to `jekyll-theme-primer` and leaks its unused
  CSS into the build.

## Local development

```sh
bundle install        # once, or after Gemfile changes
./bin/serve            # http://localhost:4000, live-reloads on change
./bin/build             # one-off build into _site/, no server
```

Always preview on the `dev` branch before merging to `main` — `main` is
what's actually live (see Git workflow below).

## Directory structure

- `_layouts/` — `default` (html shell + nav/footer), `page`, `post`,
  `work` (see `_includes/` for nav/head/footer partials)
- `assets/css/main.css` — the entire dark/terminal theme, one file on
  purpose. VS Code Dark+ inspired palette (see CSS custom properties at the
  top): black/dark-grey background, light-blue accents.
- `index.md`, `blog/index.md`, `work/index.md`, `about/index.md` — the four
  top-level pages (Home / Blog / Work / About)
- `_posts/` — blog posts (Jekyll posts collection). Use the `new-blog-post`
  skill to create one.
- `_work/` — work items: talks, workshops, aws-samples repos, published
  training (Jekyll custom collection, output to `/work/:path/`). Use the
  `new-work-item` skill to create one.
- `_legacy-site-backup/` — gitignored mirror of the old WordPress site, kept
  locally only, for pulling old copy/photos into new pages. Never committed.
- `prompt.md` — the original project brief; gitignored, contains the AWS
  account ID and personal notes, not meant to be public.

## Git workflow (dev/prod)

- `main` is production — it's the GitHub Pages source branch, so anything
  merged to `main` goes live at `lawtonpittenger.com` immediately.
- `dev` is the working branch. Commit freely there, as messy/iterative as
  needed.
- When ready to ship, open a PR `dev` → `main` and **squash-merge** it, so
  `main`'s history stays one clean commit per shipped change even though
  `dev` accumulated many. Don't delete `dev` after merging — keep using it.
- No hosted preview environment by design (kept intentionally simple) —
  local `./bin/serve` on the `dev` branch is the review step before merging.

## Content skills

- New blog post: use the `new-blog-post` skill.
- New work item (talk, workshop, aws-samples repo, published training):
  use the `new-work-item` skill.

## AWS guidance

This account is also where `lawtonpittenger.com`'s DNS (Route53) lives, and
Lawton works at AWS, so AWS CLI work may come up again in this repo's
context (e.g. future infra tweaks). Rules pulled from Agent Toolkit for AWS
setup (reviewed before saving):

- Prefer the AWS MCP Server for AWS interactions — it provides sandboxed
  execution, observability, and audit logging. If unavailable, use the
  AWS CLI directly.
- Before starting a task, check whether a relevant AWS skill is available.
  Load the skill with `retrieve_skill` and prefer its guidance over general
  knowledge.
- When uncertain about specific AWS details (API parameters, permissions,
  limits, error codes), verify against documentation rather than guessing.
  State uncertainty explicitly if you cannot confirm.
- When creating infrastructure, prefer infrastructure-as-code (AWS CDK or
  CloudFormation) over direct CLI commands.
- Follow AWS Well-Architected Framework principles.
- Do not use em dashes in AWS resource names or descriptions; use hyphens.
- For any secret/credential/API key/token/password task: load the
  `aws-secrets-manager` skill first. Never call `secretsmanager
  get-secret-value`/`batch-get-secret-value` directly, and never hit the
  Secrets Manager Agent daemon directly — use
  `{{resolve:secretsmanager:secret-id:SecretString:json-key}}` with
  `asm-exec` so secrets resolve at runtime without entering context.
- **This account also hosts an unrelated site, `stauglinestriping.com`**
  (its own Route53 zone, S3 bucket, CloudFront distribution) — never touch
  those resources when working in this account.
