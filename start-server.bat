@echo off
echo 🧙‍♂️ MageArena.online Local Server Starter
echo ==========================================
echo.

echo Checking for Python...
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Python found! Starting HTTP server...
    echo.
    echo 🌐 Server will be available at: http://localhost:8000
    echo 📂 Open your browser and navigate to: http://localhost:8000
    echo.
    echo Press Ctrl+C to stop the server
    echo.
    python -m http.server 8000
) else (
    echo ❌ Python not found. Checking for Node.js...
    node --version >nul 2>&1
    if %errorlevel% == 0 (
        echo ✅ Node.js found! Checking for http-server...
        npx http-server --version >nul 2>&1
        if %errorlevel% == 0 (
            echo ✅ Starting http-server...
            echo.
            echo 🌐 Server will be available at: http://localhost:8080
            echo 📂 Open your browser and navigate to: http://localhost:8080
            echo.
            npx http-server -p 8080
        ) else (
            echo Installing http-server...
            npx http-server -p 8080
        )
    ) else (
        echo ❌ Neither Python nor Node.js found.
        echo.
        echo 💡 Please install one of the following:
        echo    1. Python: https://python.org
        echo    2. Node.js: https://nodejs.org
        echo.
        echo Or use VS Code with Live Server extension:
        echo    1. Install "Live Server" extension
        echo    2. Right-click index.html → "Open with Live Server"
        echo.
        pause
    )
)