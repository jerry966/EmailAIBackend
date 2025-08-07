@echo off
echo ========================================
echo Email Writer RT - API Test Script
echo ========================================
echo.

REM Set environment variables for this session
set GEMINI_URL=https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent
echo Please enter your Gemini API Key:
set /p GEMINI_KEY="Gemini API Key: "

echo.
echo Environment variables set for this session:
echo GEMINI_URL=%GEMINI_URL%
echo GEMINI_KEY=%GEMINI_KEY%
echo.

echo Starting the application...
echo Please wait for the application to start, then test with Postman.
echo.
echo Test URL: http://localhost:8080/api/email/generate
echo Test Body: {"emailContent": "Hello, how are you?", "tone": "friendly"}
echo.

pause 