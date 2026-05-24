@echo off
setlocal
set "NODE_DIR=C:\Program Files\nodejs"
set "NODE_EXE=%NODE_DIR%\node.exe"

echo ========================================
echo    Starting Mediclaim System
echo ========================================
echo.

echo [1/4] Starting MongoDB...
sc query "MongoDB" | find "RUNNING" > nul
if %errorlevel% neq 0 (
    net start "MongoDB" > nul
)
timeout /t 3 /nobreak > nul

echo [2/4] Starting Backend...
start "Backend" /D "A:\IDE\PROJECT\mediclaim-main\mediclaim-main\server" "%NODE_EXE%" --watch index.js
timeout /t 2 /nobreak > nul

echo [3/4] Starting Frontend...
start "Frontend" /D "A:\IDE\PROJECT\mediclaim-main\mediclaim-main" "%NODE_EXE%" ".\node_modules\vite\bin\vite.js"
timeout /t 3 /nobreak > nul

echo [4/4] Opening Browser...
start http://localhost:5173

echo.
echo ========================================
echo    Mediclaim System Started!
echo ========================================
echo.
echo Access at: http://localhost:5173
echo.
echo Login: admin@college.edu / admin@college.edu
echo.
echo Keep all windows open while using the app
echo.
pause
