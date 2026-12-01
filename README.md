# SURAJ.OS — a portfolio that demonstrates instead of describes

Rebuild of `yaarsuraj-surajprotfolio.vercel.app` as a **live platform**: Next.js App Router + PostgreSQL (Drizzle),
with an AI twin, an interactive project lab, cached GitHub telemetry, a command terminal and a private admin console.

## Routes

| Route | What it is |
| --- | --- |
| `/` | Cinematic hero (canvas orbit field + boot log), skill universe, work, live system telemetry, timeline, contact console |
| `/projects/[slug]` | Full case studies: problem → approach → architecture → results → what went wrong |
| `/lab` | Working demos: ForgeFit planning engine (with explainability trace) + browser vision lab (skin segmentation → descriptors → live-trained k-NN) |
| `/roadmap` | Public audit scorecard, from→to improvements, impact ranking, 90-day learning plan, executable checklist |
| `/resume` | Print-optimised resume (Save as PDF) |
| `/admin` | Token-gated console: contact triage, analytics, uptime history, availability state, checklist |

## API surface

| Method | Endpoint | Purpose |
| --- | --- | --- |
| POST | `/api/contact` | validate → rate limit (3 / 10 min per hashed email+IP) → AI triage → persist → acknowledge with ticket id |
| POST/GET | `/api/assistant` | grounded answers from the knowledge base (LLM when `OPENAI_API_KEY` exists, deterministic retrieval otherwise), logged to `assistant_turns` |
| GET | `/api/github` | live GitHub telemetry, cached 15 min in `github_snapshots`, offline fallback payload |
| POST | `/api/track` | page views + named interaction events → `site_visits` |
| GET/POST | `/api/monitor` | self-ping health + DB latency → `uptime_checks` |
| GET | `/api/health` | database status, latency, assistant engine, traffic summary |
| POST/DELETE | `/api/admin/login` | token → signed httpOnly cookie (12 h), 8 attempts / 15 min |
| GET/POST | `/api/admin/contacts` | inbox + status transitions |
| GET/POST | `/api/admin/checklist` | roadmap progress |
| GET/POST | `/api/admin/state` | live availability flag (public read, admin write) |
| GET | `/api/admin/stats` | traffic, top paths, events, uptime history, assistant log |

## Database (PostgreSQL + Drizzle)

`contacts` · `site_visits` · `github_snapshots` · `assistant_turns` · `checklist_items` · `uptime_checks` · `system_state`

```bash
npx drizzle-kit push   # apply src/db/schema.ts
```

## Environment

| Variable | Purpose |
| --- | --- |
| `DATABASE_URL` | PostgreSQL connection string (required) |
| `ADMIN_TOKEN` | Admin console access token (defaults to `suraj-os-console` — change it) |
| `OPENAI_API_KEY` | Upgrades the AI twin from the local knowledge engine to a grounded LLM |
| `OPENAI_MODEL` / `OPENAI_BASE_URL` | Optional model / provider override |
| `GITHUB_USERNAME` / `GITHUB_TOKEN` | Telemetry target + higher rate limits |
| `NEXT_PUBLIC_SITE_URL` | Canonical URLs, sitemap, robots |

## Teaching the AI twin

Every answer is grounded in `src/lib/knowledge.ts`. Add a chunk (title, tags, text, optional `href`) and the twin can
answer it with a citation; anything outside the knowledge base is refused explicitly. Swap `retrieve()` for pgvector
embeddings when you want semantic search instead of keyword scoring.

## Design system

`src/app/globals.css` holds the tokens: ink/void/panel surfaces, solar `#ff8a1f` + ion `#38e8c6` accents, Syne display /
DM Mono / Inter body, plus the signature motifs — notched corner brackets, grain, scanlines, orbit rings, marquee,
cursor light. All motion is disabled under `prefers-reduced-motion`, and canvas effects pause off-screen.

## Next steps (the honest remaining 25%)

1. `wireframes` — design pass before the next visual iteration.
2. `contact-auto` — n8n workflow: acknowledgement email + weekly digest.
3. `project-sync` — publish a project card from a tagged GitHub release webhook.
4. `security-tests` — Playwright smoke tests + Lighthouse CI budget in GitHub Actions.
5. `deploy` — production deploy on a custom domain with `ADMIN_TOKEN`, `OPENAI_API_KEY` and `GITHUB_TOKEN` set.
