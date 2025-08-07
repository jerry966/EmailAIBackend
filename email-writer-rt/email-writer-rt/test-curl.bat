@echo off
echo ========================================
echo Testing Email Writer RT API
echo ========================================
echo.

echo Testing the API with curl...
echo.

curl -X POST http://localhost:8080/api/email/generate ^
  -H "Content-Type: application/json" ^
  -d "{\"emailContent\": \"Hello, how are you?\", \"tone\": \"friendly\"}"

echo.
echo.
echo Test completed!
pause 