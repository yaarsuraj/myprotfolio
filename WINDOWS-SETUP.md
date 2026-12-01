# SURAJ.OS on Windows — the corrected, copy-paste-safe guide

> Everything below is for **cmd.exe**. Lines starting with `REM` in .bat files are comments.
> Do **not** paste lines starting with `#` into cmd — that was the first error you hit.

## 0. Clean up the earlier attempt

Those commands ran in your home folder (`C:\Users\suru3`), which has no project in it.
Delete the stray file that was created there:

```
del C:\Users\suru3\.env
```

## 1. Get the project folder

The code lives in the cloud sandbox, not on your PC. Download it:

- Open the site preview, scroll to the **footer → System → "Download source (.zip)"**.
- Save `suraj-os.zip`, right-click → **Extract All** → e.g. `C:\Users\suru3\suraj-os`.

(If your platform has an Export/Download project button, that works too.)

## 2. Install

Open **cmd** and run these one at a time (no `#` lines):

```
cd C:\Users\suru3\suraj-os
setup.bat
```

`setup.bat` checks Node, creates `.env`, and runs `npm install` for you.
Node.js missing? Install the LTS from https://nodejs.org first.

## 3. Choose your database (pick ONE)

### Option A — Neon (easiest, free, nothing to install) ★ recommended
1. Sign up at https://neon.tech → create a project.
2. Copy the connection string (looks like `postgresql://user:pass@ep-xxx.neon.tech/neondb?sslmode=require`).
3. `notepad .env` → replace the `DATABASE_URL=` line with it → save.

### Option B — PostgreSQL on your PC
1. Installer: https://www.postgresql.org/download/windows/ (EDB installer).
2. During setup: password `postgres`, port `5432` (defaults).
3. Create the database (adjust `17` to your installed version):
   ```
   "C:\Program Files\PostgreSQL\17\bin\createdb.exe" -U postgres app_db
   ```
   (it asks for the password you chose; or create `app_db` via pgAdmin)
4. `.env` already points at `postgresql://postgres:postgres@localhost:5432/app_db`.

### Option C — no database right now
Skip step 4 and just run `start.bat`. The entire site renders — hero, skill universe,
lab demos, case studies, terminal, AI twin. Only saving contacts / admin edits /
telemetry history need Postgres; the app degrades gracefully without it.

## 4. Create the tables (only if you did A or B)

```
npx drizzle-kit push
```

## 5. Run it

```
start.bat
```

Open **http://localhost:3000** — now it genuinely is your machine, so it works.

- Admin console: http://localhost:3000/admin — token is whatever you set as `ADMIN_TOKEN` in `.env`.
- Stop the server: `Ctrl+C` in the cmd window.
- Production mode instead of dev: `npm run build` then `npm run start`.

## Gotchas that bit you the first time

| What happened | Why | Fix |
| --- | --- | --- |
| `'#' is not recognized...` | `#` comments are for bash, not cmd | Only paste actual commands |
| `Could not read package.json` | You were in `C:\Users\suru3`, not a project folder | `cd` into the unzipped project first |
| `drizzle.config.json does not exist` | Same reason — no project files there | Same fix |
| `echo '...' > .env` | cmd writes the quote marks literally into the file | Use `notepad .env`, or let `setup.bat` create it |
