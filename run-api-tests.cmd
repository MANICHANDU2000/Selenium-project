@echo off
echo ========================================
echo    Playwright API Testing Framework
echo ========================================
echo.

:menu
echo Select an option:
echo 1. Run all API tests
echo 2. Run vehicle API tests
echo 3. Run centralized master data API tests
echo 4. Run API tests with specific environment
echo 5. Run API tests in headless mode
echo 6. Run API tests with retries
echo 7. Run Cyepro signin + userDetails smoke
echo 8. Exit
echo.
set /p choice="Enter your choice (1-7): "

if "%choice%"=="1" goto run_all
if "%choice%"=="2" goto run_vehicle
if "%choice%"=="3" goto run_centralized
if "%choice%"=="4" goto run_environment
if "%choice%"=="5" goto run_headless
if "%choice%"=="6" goto run_retries
if "%choice%"=="7" goto run_cyepro
if "%choice%"=="8" goto exit
echo Invalid choice. Please try again.
goto menu

:run_all
echo.
echo Running all API tests...
npx playwright test tests/api/
goto end

:run_vehicle
echo.
echo Running vehicle API tests...
npx playwright test tests/api/vehicle-api.spec.js
goto end

:run_centralized
echo.
echo Running centralized master data API tests...
npx playwright test tests/api/centralized-master-data-api.spec.js
goto end

:run_environment
echo.
set /p env="Enter environment (development/staging/production): "
echo Running API tests with %env% environment...
set NODE_ENV=%env%
npx playwright test tests/api/
goto end

:run_headless
echo.
echo Running API tests in headless mode...
npx playwright test tests/api/ --headless
goto end

:run_retries
echo.
set /p retry_count="Enter number of retries (1-5): "
echo Running API tests with %retry_count% retries...
npx playwright test tests/api/ --retries=%retry_count%
goto end

:run_cyepro
echo.
call run-cyepro-apis.cmd
goto end

:end
echo.
echo API tests completed!
echo Check the playwright-report folder for results.
echo.
pause

:exit
echo Goodbye!

