# Project context: lawtonpittenger.com rebuild

Long-running log for this project. Read this at the start of any new
session — the goal is to never have to re-explain the "why" from scratch.
See `CLAUDE.md` for the practical "how to work in this repo" side.

## Why this project exists

Lawton's old portfolio (`lawtonpittenger.com`) was outdated WordPress on an
EC2 instance. Motivation to rebuild, in his own words (2026-07-19):

- He recently attended SANS SEC549 (Cloud Security Architecture) in person
  and met a lot of new people. When he mentioned working at AWS, most people
  had no idea what that actually entails day to day, and he had to
  re-explain it repeatedly. He wants a site he can just hand people.
- More importantly: he plans to apply to become a SANS course facilitator —
  a selective application/interview process — and most of what he does at
  AWS day-to-day is exactly the kind of experience that application looks
  for, but he currently has no good way to showcase it.
- Things he wants to document/showcase: public conference talks (re:Invent,
  AWS Summits, third-party conferences), public 1:many training he's
  delivered (workshops at those conferences, AWS Activation Days), the large
  amount of open-source hands-on training content he builds and publishes
  at AWS.
- Longer-term motivation: he expects to eventually leave AWS one day, and
  wants to make sure he's tracked/documented the work he's done there while
  he can. Customer-specific engagement details are off-limits, but public
  work (talks, published workshops, aws-samples repos) is fair game.

## Site structure and design intent

Inspired by (not copied from): https://voraci0.us/ and https://enscribe.dev/
(liked enscribe's page breakdown specifically). Pages:

- **Home** — minimal, links out (GitHub; LinkedIn TODO, see Open TODOs)
- **Blog** — for actual writing
- **Work** — public AWS work: re:Invent/Summit/3P-conference talks,
  workshops delivered, published training content, aws-samples repos
- **About** — career story: how he got into IT, cybersecurity competition
  background, what he does at AWS day to day

Visual direction: dark mode, terminal/hacker-ish but minimal. Favorite
colors: black, dark grey, light blue. Explicitly referenced VS Code's
"Dark+ 2026" default dark theme as the palette inspiration — implemented in
`assets/css/main.css` as CSS custom properties (`--bg`, `--accent` etc.),
values pulled from VS Code Dark+'s actual syntax colors (keyword blue
`#569cd6`, variable light-blue `#9cdcfe`, comment green `#6a9955` used
sparingly for the `$` prompt glyph).

Hosting: GitHub Pages, custom domain, Jekyll (see `CLAUDE.md` for why
Jekyll and the Ruby version gotchas). Explicitly **not** using a hosted
preview service (e.g. Cloudflare Pages) — local `./bin/serve` only, by
Lawton's preference, to keep the toolchain as simple as possible.

## AWS teardown (2026-07-19)

Account `769465632790` also hosted the old site. Full inventory and
teardown happened this session; AWS CLI was not previously installed on
this machine, and there was no existing `~/.aws` config.

**Auth**: not IAM Identity Center — Lawton has a single IAM user (`lawtie`,
admin) in this account. Set up via **Agent Toolkit for AWS**
(`https://raw.githubusercontent.com/aws/agent-toolkit-for-aws/`, provided
directly from the AWS console) — installs AWS CLI v2, `aws login
--region us-east-1` (browser-based login, credentials good for 12h,
renewable up to 90 days without re-auth), then
`aws configure agent-toolkit` to install the AWS MCP server + skills for
Claude Code. Region: **us-east-1**.

**Deleted** (all tied to the old WordPress hosting):
- EC2 instance `i-0b23f07cb9ad0072e` ("WordPress Server", t3.small)
- Its EBS volume (auto-deleted on termination), Elastic IP
  `23.20.188.205`, security groups `launch-wizard-1`/`launch-wizard-2`
- Key pairs `wpServer` and `lawtieAWS` (the latter was ambiguous — Lawton
  confirmed deletion)
- IAM role/instance profile `AmazonSSMRoleForInstancesQuickSetup`
- Also deleted, per Lawton's explicit go-ahead: leftover AWS training-lab
  artifacts unrelated to the blog — CloudWatch log groups
  `/aws/lambda/pissRocket`, `/aws/lambda/testy`, `NetworkImmersionDayFlowLog`;
  CloudWatch alarms `Lab3-VPNAlarm`, `NetworkImmersionDay-VPNAlarm`; SNS
  topic `Lab3-VPNAlarm`.

**Explicitly preserved / never touched**:
- Route53 hosted zone `lawtonpittenger.com` (`Z07969093VADHOGI0RXGH`) — kept
  the zone, only repointed the `A` records (see DNS section below). Left
  the Brevo verification TXT record and the `mail._domainkey` DKIM TXT
  record alone (email-related, unrelated to web hosting).
- **`stauglinestriping.com`** — a completely separate, unrelated site
  sharing this AWS account (its own Route53 hosted zone, an S3 bucket
  named `stauglinestriping`, and a CloudFront distribution
  `E2O6FFCCGLLQVR`). Found during inventory, flagged to Lawton, confirmed
  off-limits. **Do not touch anything related to this in future sessions.**
- SNS topic `Default_CloudWatch_Alarms_Topic` — ambiguous, didn't clearly
  read as training-lab debris, left alone rather than assuming.
- IAM user `lawtie`.

**Content backup**: before any deletion, mirrored the live public site
(`wget --mirror --page-requisites`) into `_legacy-site-backup/` (gitignored,
local only, ~8.8MB) — old resume/blog/about copy and images available for
reference while writing the new About/Work pages.

## DNS / hosting cutover

Decision: skip any temporary AWS placeholder entirely. Point Route53
straight at GitHub Pages and let the "site under development" state live on
the real new repo/site from day one — avoids building throwaway
infrastructure.

- [ ] Push this repo's `main` branch to `origin`
- [ ] In GitHub repo Settings → Pages: set custom domain to
      `lawtonpittenger.com`, wait for DNS check, enable "Enforce HTTPS"
      once the cert provisions (can take minutes to a couple hours)
- [ ] Update Route53 `A` records for `lawtonpittenger.com` and
      `www.lawtonpittenger.com` from `23.20.188.205` to GitHub Pages' four
      IPs: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`,
      `185.199.111.153`
- [ ] Verify: `dig lawtonpittenger.com`, `curl -I https://lawtonpittenger.com/`

(Check this file's checkboxes off as each happens, or note if the plan
changed.)

## Open TODOs / content roadmap

- LinkedIn URL — not provided yet, footer has a placeholder comment in
  `_includes/footer.html`. Add once Lawton provides it.
- About page — real copy needed: career path, how he got into IT and
  cybersecurity competitions, what he does at AWS day to day. Draw from
  `_legacy-site-backup/lawtonpittenger.com/index.php/resume/` for source
  material.
- Work page — populate `_work/` with: re:Invent sessions hosted, AWS Summit
  talks, third-party conference talks, workshops/Activation Days delivered,
  published aws-samples repos and open-source training content. Use the
  `new-work-item` skill.
- Blog — decide whether any of the old WordPress posts
  (`_legacy-site-backup/lawtonpittenger.com/index.php/blog/`) are worth
  porting forward, or start fresh. Use the `new-blog-post` skill for new
  posts.
- Consider a favicon/simple logo at some point (not started).
