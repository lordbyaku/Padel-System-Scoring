@echo off
REM ============================================
REM Sync.bat - Maple Padel Scoring SPA
REM Push to GitHub: lordbyaku/Padel-System-Scoring
REM ============================================

setlocal enabledelayedexpansion

set "REPO_URL=https://github.com/lordbyaku/Padel-System-Scoring.git"

echo ============================================
echo  Maple Padel Scoring SPA - Git Sync
echo ============================================
echo.

REM Check if git is installed
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed or not in PATH.
    echo Please install Git from: https://git-scm.com/
    pause
    exit /b 1
)

REM Initialize git if not already initialized
if not exist ".git" (
    echo [INFO] Initializing git repository...
    git init
    if !errorlevel! neq 0 (
        echo [ERROR] Failed to initialize git repository.
        pause
        exit /b 1
    )
)

REM Check if remote origin exists, if not add it
git remote get-url origin >nul 2>&1
if %errorlevel% neq 0 (
    echo [INFO] Adding remote origin...
    git remote add origin %REPO_URL%
) else (
    echo [INFO] Remote origin already configured.
)

REM Auto-detect current branch name
for /f "tokens=*" %%i in ('git rev-parse --abbrev-ref HEAD') do set "CUR_BRANCH=%%i"
echo [INFO] Current branch: !CUR_BRANCH!

REM Count commits to see if this is a fresh repo
for /f %%i in ('git rev-list --count HEAD 2^>nul') do set "COMMIT_COUNT=%%i"
if not defined COMMIT_COUNT set "COMMIT_COUNT=0"

if !COMMIT_COUNT! equ 0 (
    echo [INFO] No commits yet - creating initial commit...
    git add -A
    set /p COMMIT_MSG="Enter commit message (or press Enter for default): "
    if "!COMMIT_MSG!"=="" set "COMMIT_MSG=Initial commit - Maple Padel Scoring SPA"
    git commit -m "!COMMIT_MSG!"
    if !errorlevel! neq 0 (
        echo [ERROR] Commit failed.
        pause
        exit /b 1
    )
)

REM Rename branch to 'main' if still on 'master'
if "!CUR_BRANCH!"=="master" (
    echo [INFO] Renaming branch 'master' to 'main'...
    git branch -m master main
    set "CUR_BRANCH=main"
)

echo.
echo [INFO] Staging files...
git add -A

echo.
echo [INFO] Checking for changes to commit...
git diff --cached --quiet
if %errorlevel% equ 0 (
    echo [WARN] No new changes to commit.
) else (
    echo [INFO] Committing changes...
    set /p COMMIT_MSG="Enter commit message (or press Enter for default): "
    if "!COMMIT_MSG!"=="" set "COMMIT_MSG=Update Maple Padel Scoring SPA"
    git commit -m "!COMMIT_MSG!"
)

echo.
echo [INFO] Pushing to GitHub (!CUR_BRANCH! branch)...
git push -u origin !CUR_BRANCH!
if %errorlevel% equ 0 (
    echo.
    echo ======== SYNC COMPLETE ========
    echo  Successfully pushed to:
    echo  %REPO_URL%
    echo ================================
) else (
    echo.
    echo [ERROR] Push failed. Possible reasons:
    echo  - Not authenticated with GitHub
    echo  - Push rejected (remote has commits you don't have locally)
    echo.
    echo Options:
    echo  1. git pull origin !CUR_BRANCH! --rebase   (to sync with remote)
    echo  2. Check GitHub credentials / token
    echo  3. Use SSH instead of HTTPS
)

echo.
pause
