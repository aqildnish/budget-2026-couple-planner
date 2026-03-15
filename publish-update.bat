@echo off
setlocal

where git >nul 2>&1
if errorlevel 1 (
  echo Git is not installed or not in PATH.
  exit /b 1
)

if "%~1"=="" (
  set "MSG=Update budget planner"
) else (
  set "MSG=%*"
)

git add .
git commit -m "%MSG%"
if errorlevel 1 (
  echo Nothing to commit. Trying push anyway...
)

git push origin main
if errorlevel 1 (
  echo Push failed.
  exit /b 1
)

echo.
echo Update pushed successfully.
echo GitHub Pages will auto-deploy in about 1-2 minutes.
echo Live URL: https://aqildnish.github.io/budget-2026-couple-planner/

endlocal