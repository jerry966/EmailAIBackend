@echo off
echo ========================================
echo Email Writer RT - Setup Test
echo ========================================
echo.

echo Checking environment variables...
echo.

if "%GEMINI_KEY%"=="" (
    echo ❌ GEMINI_KEY is NOT set
    echo.
    echo Please set your API key:
    echo 1. Get API key from: https://makersuite.google.com/app/apikey
    echo 2. Run: set GEMINI_KEY=your_api_key_here
    echo 3. Then run this test again
    echo.
) else (
    echo ✅ GEMINI_KEY is set
    echo Current key: %GEMINI_KEY:~0,10%...
    echo.
)

echo Checking Java version...
java -version 2>&1 | findstr "version"
echo.

echo Checking if application compiles...
call mvn clean compile -q
if %ERRORLEVEL% EQU 0 (
    echo ✅ Application compiles successfully
) else (
    echo ❌ Compilation failed
)
echo.

echo Setup test completed!
echo.
pause 