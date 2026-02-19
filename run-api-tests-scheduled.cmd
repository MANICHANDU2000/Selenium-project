@echo off
echo ========================================
echo    Scheduled API Test Execution
echo ========================================
echo.

:: Set environment variables
set NODE_ENV=development
set API_BASE_URL=http://localhost:3000/api

:: Create timestamp for logging
set TIMESTAMP=%date:~-4,4%-%date:~-10,2%-%date:~-7,2%_%time:~0,2%-%time:~3,2%-%time:~6,2%
set TIMESTAMP=%TIMESTAMP: =0%

:: Create logs directory if it doesn't exist
if not exist "logs" mkdir logs

echo Starting scheduled API tests at %TIMESTAMP%
echo Environment: %NODE_ENV%
echo API Base URL: %API_BASE_URL%
echo.

:: Run API tests and capture output
echo Running API tests...
npx playwright test tests/api/ --reporter=html > logs\api-tests-%TIMESTAMP%.log 2>&1

:: Check if tests passed
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo    API Tests PASSED
    echo ========================================
    echo Tests completed successfully at %TIMESTAMP%
    echo Check logs\api-tests-%TIMESTAMP%.log for details
    echo.
    
    :: Send success notification (optional)
    echo API tests passed successfully | powershell -Command "New-BurntToastNotification -Text 'API Tests Passed'"
) else (
    echo.
    echo ========================================
    echo    API Tests FAILED
    echo ========================================
    echo Tests failed at %TIMESTAMP%
    echo Check logs\api-tests-%TIMESTAMP%.log for details
    echo.
    
    :: Send failure notification (optional)
    echo API tests failed | powershell -Command "New-BurntToastNotification -Text 'API Tests Failed' -AppLogo 'C:\Windows\System32\SHELL32.dll,0'"
)

:: Generate test report
echo Generating test report...
npx playwright show-report --host 0.0.0.0 --port 9323

echo.
echo Scheduled API test execution completed.
echo Report available at: http://localhost:9323
echo.


