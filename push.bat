@echo off
echo ===================================================
echo   Pushing Bakery (Static Site) to GitHub
echo ===================================================
echo.

echo [1/5] Initializing Git repository...
git init

echo.
echo [2/5] Adding all files...
git add .

echo.
echo [3/5] Committing changes...
git commit -m "Initial commit of static Bakery website"

echo.
echo [4/5] Setting main branch and remote...
git branch -M main
git remote remove origin >nul 2>&1
git remote add origin https://github.com/shadab7264/Bakery2.git

echo.
echo [5/5] Pushing to GitHub...
git push -u origin main -f

echo.
echo ===================================================
echo   Finished! Press any key to close.
echo ===================================================
pause
