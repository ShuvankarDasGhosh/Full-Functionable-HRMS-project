@echo off
echo ====================================
echo Setting up Git and Pushing to GitHub
echo ====================================
echo.

cd /d "I:\.NetCorePractice_v2"

REM Add Git to PATH for this session
set "PATH=%PATH%;C:\Program Files\Git\cmd;C:\Program Files (x86)\Git\cmd"

echo [1/6] Initializing Git repository...
git init
if %errorlevel% neq 0 (
    echo ERROR: Git initialization failed. Is Git installed?
    pause
    exit /b 1
)
echo Git initialized successfully!
echo.

echo [2/6] Adding remote repository...
git remote add origin https://github.com/ShuvankarDasGhosh/Full-Functionable-HRMS-project.git
if %errorlevel% neq 0 (
    echo Remote already exists or error occurred. Trying to set URL...
    git remote set-url origin https://github.com/ShuvankarDasGhosh/Full-Functionable-HRMS-project.git
)
echo Remote repository configured!
echo.

echo [3/6] Staging all files...
git add .
if %errorlevel% neq 0 (
    echo ERROR: Failed to stage files
    pause
    exit /b 1
)
echo All files staged successfully!
echo.

echo [4/6] Committing changes...
git commit -m "Initial commit: Full Functional HRMS Project with comprehensive documentation"
if %errorlevel% neq 0 (
    echo ERROR: Commit failed
    pause
    exit /b 1
)
echo Changes committed successfully!
echo.

echo [5/6] Setting main branch...
git branch -M main
echo Branch set to main!
echo.

echo [6/6] Pushing to GitHub...
echo NOTE: You may be prompted for your GitHub credentials
echo Use your GitHub username and Personal Access Token (not password)
echo.
git push -u origin main
if %errorlevel% neq 0 (
    echo.
    echo ====================================
    echo PUSH FAILED - This could be because:
    echo 1. The repository already has content (try: git pull origin main --allow-unrelated-histories)
    echo 2. Authentication failed (use Personal Access Token, not password)
    echo 3. Network issues
    echo ====================================
    echo.
    echo Attempting to pull first and then push...
    git pull origin main --allow-unrelated-histories
    echo Now trying to push again...
    git push -u origin main
)
echo.

if %errorlevel% equ 0 (
    echo ====================================
    echo SUCCESS! Your project is now on GitHub!
    echo Repository: https://github.com/ShuvankarDasGhosh/Full-Functionable-HRMS-project
    echo ====================================
) else (
    echo ====================================
    echo MANUAL STEPS NEEDED:
    echo 1. Get your Personal Access Token from: https://github.com/settings/tokens
    echo 2. Run: git push -u origin main
    echo 3. Use your GitHub username and token when prompted
    echo ====================================
)

echo.
pause
