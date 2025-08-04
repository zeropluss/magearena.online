#!/bin/bash

echo "🧙‍♂️ MageArena.online Local Server Starter"
echo "=========================================="
echo ""

# Check for Python
if command -v python3 &> /dev/null; then
    echo "✅ Python3 found! Starting HTTP server..."
    echo ""
    echo "🌐 Server will be available at: http://localhost:8000"
    echo "📂 Open your browser and navigate to: http://localhost:8000"
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo ""
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "✅ Python found! Starting HTTP server..."
    echo ""
    echo "🌐 Server will be available at: http://localhost:8000"
    echo "📂 Open your browser and navigate to: http://localhost:8000"
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo ""
    python -m http.server 8000
elif command -v node &> /dev/null; then
    echo "✅ Node.js found! Starting http-server..."
    echo ""
    if command -v http-server &> /dev/null; then
        echo "🌐 Server will be available at: http://localhost:8080"
        echo "📂 Open your browser and navigate to: http://localhost:8080"
        echo ""
        http-server -p 8080
    else
        echo "Installing and starting http-server..."
        npx http-server -p 8080
    fi
else
    echo "❌ Neither Python nor Node.js found."
    echo ""
    echo "💡 Please install one of the following:"
    echo "   1. Python: https://python.org"
    echo "   2. Node.js: https://nodejs.org"
    echo ""
    echo "Or use VS Code with Live Server extension:"
    echo "   1. Install 'Live Server' extension"
    echo "   2. Right-click index.html → 'Open with Live Server'"
    echo ""
fi