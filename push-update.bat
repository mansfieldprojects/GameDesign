@echo off
cd /d "%~dp0"
echo.
echo ========================================
echo   Game Hub - Push to GitHub
echo ========================================
echo.

set /p MSG=Commit message (or press Enter for default):
if "%MSG%"=="" set MSG=Update games %DATE%

git add .
git commit -m "%MSG%"
git push

echo.
if %errorlevel%==0 (
  echo SUCCESS - Changes pushed to GitHub!
) else (
  echo Something went wrong. Check the output above.
)
echo.
pause
