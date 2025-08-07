@echo off
echo ========================================
echo Setting Gemini API Key
echo ========================================
echo.
echo Please enter your Gemini API Key:
echo (Get it from: https://makersuite.google.com/app/apikey)
echo.
set /p GEMINI_KEY="API Key: "
echo.
echo Setting API key for current session...
set GEMINI_KEY=%GEMINI_KEY%
echo.
echo API key set! Now you can run: mvn spring-boot:run
echo.
echo Current API key: %GEMINI_KEY%
echo.
pause 