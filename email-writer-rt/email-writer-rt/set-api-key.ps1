Write-Host "========================================" -ForegroundColor Green
Write-Host "Setting Gemini API Key" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Please enter your Gemini API Key:" -ForegroundColor Yellow
Write-Host "(Get it from: https://makersuite.google.com/app/apikey)" -ForegroundColor Cyan
Write-Host ""

$apiKey = Read-Host "API Key"

Write-Host ""
Write-Host "Setting API key for current session..." -ForegroundColor Green

# Set for current session
$env:GEMINI_KEY = $apiKey

# Set permanently for user
[Environment]::SetEnvironmentVariable("GEMINI_KEY", $apiKey, "User")

Write-Host ""
Write-Host "API key set successfully!" -ForegroundColor Green
Write-Host "Now you can run: mvn spring-boot:run" -ForegroundColor Yellow
Write-Host ""
Write-Host "Current API key: $apiKey" -ForegroundColor Cyan
Write-Host ""

Read-Host "Press Enter to continue" 