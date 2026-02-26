@echo off
chcp 65001 >nul
title Upload to GitHub
color 0A
cls

echo.
echo ============================================================
echo   Smart Meter LCM - GitHub Upload Tool
echo ============================================================
echo.

cd /d d:\graduate-work\software


echo [Step 2/7] Initializing Git repository...
if exist .git (
    echo [INFO] Git repository already exists
) else (
    git init
    echo [OK] Git repository initialized
)
echo.

echo [Step 3/7] Adding all files...
git add .
if %errorlevel% neq 0 (
    echo [ERROR] Failed to add files
    pause
    exit /b 1
)
echo [OK] All files added
echo.

echo [Step 4/7] Committing to local repository...
git commit -m "Initial commit: Smart Meter LCM System v1.0.0"
if %errorlevel% neq 0 (
    echo [WARNING] Nothing to commit or commit failed
    echo This might be because files are already committed
)
echo.

echo [Step 5/7] Setting up remote repository...
echo.
echo Please enter your GitHub repository URL:
echo Example: https://github.com/username/smart-meter-lcm.git
echo.
set /p GITHUB_URL="GitHub URL: "

if "%GITHUB_URL%"=="" (
    echo [ERROR] GitHub URL cannot be empty!
    pause
    exit /b 1
)

git remote remove origin >nul 2>&1
git remote add origin %GITHUB_URL%
if %errorlevel% neq 0 (
    echo [ERROR] Failed to add remote repository
    pause
    exit /b 1
)
echo [OK] Remote repository added
echo.

echo [Step 6/7] Setting main branch...
git branch -M main
echo [OK] Main branch set
echo.

echo [Step 7/7] Pushing to GitHub...
echo.
echo This may take a few minutes...
echo You may need to enter your GitHub credentials:
echo - Username: your GitHub username
echo - Password: your Personal Access Token (NOT your GitHub password)
echo.
echo If you don't have a token, create one at:
echo https://github.com/settings/tokens
echo.
pause

git push -u origin main
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Failed to push to GitHub
    echo.
    echo Common issues:
    echo 1. Wrong credentials - Use Personal Access Token as password
    echo 2. Repository already has content - Try: git pull origin main --allow-unrelated-histories
    echo 3. Network issues - Check your internet connection
    echo.
    pause
    exit /b 1
)

cls
echo.
echo ============================================================
echo   Upload Completed Successfully!
echo ============================================================
echo.
echo Your repository is now available at:
echo %GITHUB_URL%
echo.
echo Next steps:
echo 1. Visit your repository on GitHub
echo 2. Add a LICENSE file (recommended: MIT)
echo 3. Add topics/tags to your repository
echo 4. Update README.md with your information
echo.
echo To update code in the future:
echo   git add .
echo   git commit -m "your message"
echo   git push
echo.
echo ============================================================
echo.

set /p OPEN="Open repository in browser? (y/n): "
if /i "%OPEN%"=="y" (
    start %GITHUB_URL%
)

echo.
pause

