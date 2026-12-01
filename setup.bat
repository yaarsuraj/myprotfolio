@echo off
REM ============================================================
REM  SURAJ.OS - Windows setup (run inside the unzipped project)
REM ============================================================
where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed. Get the LTS from https://nodejs.org and re-run.
  pause
  exit /b 1
)

if not exist package.json (
  echo [ERROR] No package.json here. cd into the unzipped suraj-os folder first.
  pause
  exit /b 1
)

if not exist .env (
  echo DATABASE_URL=postgresql://postgres:postgres@localhost:5432/app_db> .env
  echo ADMIN_TOKEN=change-me>> .env
  echo GITHUB_USERNAME=yaarsuraj>> .env
  echo NEXT_PUBLIC_SITE_URL=http://localhost:3000>> .env
  echo [OK] Created .env - open it with: notepad .env
)

echo Installing dependencies (this can take a few minutes)...
call npm install
if errorlevel 1 (
  echo [ERROR] npm install failed. Check your internet connection and retry.
  pause
  exit /b 1
)

echo.
echo ============================================================
echo  Setup done. Next steps:
echo   1. notepad .env   - point DATABASE_URL at your Postgres
echo      (easiest: free Neon database, see WINDOWS-SETUP.md)
echo   2. npx drizzle-kit push   - creates the 7 tables
echo   3. start.bat              - runs http://localhost:3000
echo  No database yet? You can still run start.bat and browse
echo  the whole site - only contact/admin storage needs Postgres.
echo ============================================================
pause
