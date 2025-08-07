@echo off
echo Setting up environment variables for Email Writer RT...
echo.
echo Please enter your Gemini API URL (e.g., https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent):
set /p GEMINI_URL="Gemini API URL: "
echo.
echo Please enter your Gemini API Key:
set /p GEMINI_KEY="Gemini API Key: "
echo.
echo Setting environment variables for current session...
set GEMINI_URL=%GEMINI_URL%
set GEMINI_KEY=%GEMINI_KEY%
echo.
echo Setting environment variables permanently...
setx GEMINI_URL "%GEMINI_URL%"
setx GEMINI_KEY "%GEMINI_KEY%"
echo.
echo Environment variables have been set for current session and permanently!
echo Current session variables:
echo GEMINI_URL=%GEMINI_URL%
echo GEMINI_KEY=%GEMINI_KEY%
echo.
pause 