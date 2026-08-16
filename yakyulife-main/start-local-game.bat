@echo off
cd /d "%~dp0"

where py >nul 2>nul
if not errorlevel 1 (
    echo 正在啟動本地遊戲伺服器...
    timeout /t 1 >nul
    start "" http://localhost:8000/index.html
    py -m http.server 8000
    exit /b
)

where python >nul 2>nul
if not errorlevel 1 (
    echo 正在啟動本地遊戲伺服器...
    timeout /t 1 >nul
    start "" http://localhost:8000/index.html
    python -m http.server 8000
    exit /b
)

echo 沒有找到 Python，遊戲無法在本地啟動。
echo 請先安裝 Python，並確定有 python --version 可以執行。
echo.
echo 下載網址：https://www.python.org/downloads/windows/
start "" https://www.python.org/downloads/windows/
pause
