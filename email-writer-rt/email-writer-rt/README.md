# Email Writer RT

A Spring Boot application that generates professional email replies using Google's Gemini AI API.

## Setup Instructions

### 1. Get Gemini API Credentials

1. Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Create a new API key
3. Note down your API key

### 2. Set Environment Variables

#### Option A: Using the provided scripts (Windows)

**For PowerShell (Recommended):**

```powershell
.\set-api-key.ps1
```

**For Command Prompt:**

```cmd
set-api-key.bat
```

#### Option B: Manual setup

Set the `GEMINI_KEY` environment variable with your Gemini API key:

**Windows Command Prompt:**

```cmd
set GEMINI_KEY=your_api_key_here
```

**Windows PowerShell:**

```powershell
$env:GEMINI_KEY = "your_api_key_here"
```

**Note:** The `GEMINI_URL` is already set with a default value in `application.properties`.

### 3. Run the Application

```bash
mvn spring-boot:run
```

### 4. Test the API

Send a POST request to `http://localhost:8080/api/email/generate` with the following JSON body:

```json
{
  "emailContent": "Hi, I would like to schedule a meeting to discuss the project timeline.",
  "tone": "professional"
}
```

## API Endpoints

- `POST /api/email/generate` - Generate email reply

## Request Body Format

```json
{
  "emailContent": "string",
  "tone": "string (optional)"
}
```

## Troubleshooting

### Common Issues:

**1. "API key not valid" Error:**

- Make sure you have a valid API key from [Google AI Studio](https://makersuite.google.com/app/apikey)
- Ensure the API key is set correctly: `echo $GEMINI_KEY`
- The API key should start with "AIzaSy..."

**2. "GEMINI_KEY environment variable is not set" Error:**

- Run the setup script: `.\set-api-key.ps1` or `set-api-key.bat`
- Or manually set: `set GEMINI_KEY=your_api_key_here`

**3. "500 Internal Server Error":**

- Check that environment variables are set correctly
- Verify your Gemini API key is valid
- Check the application logs for detailed error messages

**4. Java Version Issues:**

- Make sure you have Java 17 or higher installed
- The project is configured for Java 17 in `pom.xml`
