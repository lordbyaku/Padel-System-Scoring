@echo off
REM ============================================
REM Sync.bat - Maple Padel Scoring SPA
REM Push to GitHub: lordbyaku/Padel-System-Scoring
REM ============================================

setlocal enabledelayedexpansion

REM ---- Configuration ----
set "REPO_URL=https://github.com/lordbyaku/Padel-System-Scoring.git"
set "BRANCH=main"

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

echo.
echo [INFO] Staging all files...
git add -A

echo.
echo [INFO] Checking for changes to commit...
git diff --cached --quiet
if %errorlevel% equ 0 (
    echo [WARN] No changes to commit.
) else (
    echo [INFO] Committing changes...
    set /p COMMIT_MSG="Enter commit message (or press Enter for default): "
    if "!COMMIT_MSG!"=="" set "COMMIT_MSG=Update Maple Padel Scoring SPA"
    git commit -m "!COMMIT_MSG!"
)

echo.
echo [INFO] Pushing to GitHub (%BRANCH% branch)...
git push -u origin %BRANCH%
if %errorlevel% equ 0 (
    echo.
    echo ======== SYNC COMPLETE ========
    echo  Successfully pushed to:
    echo  %REPO_URL%
    echo ================================
) else (
    echo.
    echo [ERROR] Push failed. Possible reasons:
    echo  - No internet connection
    echo  - Not authenticated with GitHub
    echo  - Remote branch has diverged
    echo.
    echo Try pulling first, or check your GitHub credentials.
)

echo.
pause
