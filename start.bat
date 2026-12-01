@echo off
REM Start SURAJ.OS in dev mode on http://localhost:3000
if not exist node_modules (
  echo Dependencies missing - running setup first...
  call setup.bat
)
echo Starting SURAJ.OS at http://localhost:3000  (Ctrl+C to stop)
call npm run dev
