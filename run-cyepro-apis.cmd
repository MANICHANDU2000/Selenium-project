@echo off
echo ========================================
echo    Running Cyepro APIs
echo ========================================
echo.

echo Starting Cyepro API tests...
echo This will:
echo 1. Login with your credentials (env-driven)
echo 2. Get authentication token
echo 3. Run GET user details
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

echo Using TEST_ENV=%TEST_ENV%
echo Using default credentials: hyundai/cyepro@2025
echo To override: set API_USERNAME=youruser & set API_PASSWORD=yourpass
echo.

npx playwright test tests/api/cyepro-apis.spec.js --reporter=html

echo.
echo Cyepro API tests completed!
echo Check the playwright-report folder for results.
echo.
pause
