@echo off
echo Running Fuel Coupon UI + API Integration Tests...
echo.

REM Set environment variables for test data (optional - can be overridden)
set FUEL_CUSTOMER_NAME=Test Customer
set FUEL_CUSTOMER_MOBILE=9876543210
set FUEL_VEHICLE_MAKE=Hyundai
set FUEL_VEHICLE_MODEL=i20
set FUEL_QUANTITY=50
set FUEL_COST_PER_LITRE=95.50

REM Run the fuel coupon tests
npx playwright test tests/FuelCoupon-UI-API.spec.js --headed --timeout=60000

echo.
echo Fuel Coupon tests completed!
pause
