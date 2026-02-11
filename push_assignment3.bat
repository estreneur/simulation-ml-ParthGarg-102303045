echo ========================================================
echo   Assignment 3: Simulation ML - GitHub Setup
echo ========================================================
echo.

REM Ensure we are in the correct directory
cd /d "e:\kaggle\assignment3"

echo 1. Search for Git...
set GIT_PATH=git
where git >nul 2>nul
if %errorlevel% equ 0 goto :FoundGit

echo Git not found in PATH. Checking common locations...
if exist "%LOCALAPPDATA%\GitHubDesktop\app-3.5.4\resources\app\git\cmd\git.exe" (
    set "GIT_PATH=%LOCALAPPDATA%\GitHubDesktop\app-3.5.4\resources\app\git\cmd\git.exe"
    goto :FoundGit
)
if exist "C:\Program Files\Git\cmd\git.exe" (
    set "GIT_PATH=C:\Program Files\Git\cmd\git.exe"
    goto :FoundGit
)
if exist "C:\Program Files\Git\bin\git.exe" (
    set "GIT_PATH=C:\Program Files\Git\bin\git.exe"
    goto :FoundGit
)
if exist "%LOCALAPPDATA%\Programs\Git\cmd\git.exe" (
    set "GIT_PATH=%LOCALAPPDATA%\Programs\Git\cmd\git.exe"
    goto :FoundGit
)

echo [ERROR] Git not found!
pause
exit /b

:FoundGit
echo [OK] Using Git at: %GIT_PATH%
echo.

echo 2. Initializing git repository...
%GIT_PATH% init
echo.

echo 3. Adding files...
%GIT_PATH% add .
echo.

echo 4. Committing files...
%GIT_PATH% commit -m "Assignment 3: Simulation and ML"
echo.

echo 5. Renaming branch to 'main'...
%GIT_PATH% branch -M main
echo.

echo ========================================================
echo IMPORTANT: Create a NEW repository for Assignment 3
echo Go to https://github.com/new and create it.
echo ========================================================
echo.

set repo_url=https://github.com/prathamgarg1103/simulation-ml-assignment.git

if "%repo_url%"=="" (
    echo [ERROR] Repository URL cannot be empty.
    pause
    exit /b
)

echo.
echo 6. Setting remote origin...
%GIT_PATH% remote remove origin 2>nul
%GIT_PATH% remote add origin %repo_url%
echo.

echo 7. Pushing to GitHub...
%GIT_PATH% push -u origin main

if %errorlevel% equ 0 (
    echo ========================================================
    echo [SUCCESS] Assignment 3 uploaded successfully!
    echo ========================================================
) else (
    echo [ERROR] Push failed. Check your URL.
)
pause
