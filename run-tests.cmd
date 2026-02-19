@echo off
title Run Tests
echo ========================================
echo Running Playwright Tests
echo ========================================

REM Environment selection step
echo.
echo Select environment:
echo 1. QA
echo 2. DEV
echo 3. STAGE
set /p envChoice=Enter choice (1-3, default 1):

if "%envChoice%"=="2" (
    set TEST_ENV=dev
) else if "%envChoice%"=="3" (
    set TEST_ENV=stage
) else (
    set TEST_ENV=qa
)

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

REM Run the MJS file (which will prompt for test file selection)
setlocal
set TEST_ENV=%TEST_ENV%
node scripts/run-tests.mjs

REM Keep window open if there was an error
if %errorlevel% neq 0 (
    echo.
    echo An error occurred. Press any key to exit...
    pause >nul
)
endlocal 