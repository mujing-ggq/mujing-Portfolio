@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo   龚桂强作品集 - 本地预览
echo ========================================
echo.

where npm >nul 2>nul
if errorlevel 1 (
  echo [错误] 未检测到 Node.js / npm，请先安装 Node.js：
  echo https://nodejs.org/
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo 正在安装依赖，请稍候...
  call npm install
  if errorlevel 1 (
    echo [错误] 依赖安装失败
    pause
    exit /b 1
  )
)

echo 正在启动开发服务器...
echo 浏览器将自动打开 http://127.0.0.1:5173/
echo 请勿直接双击 index.html 文件
echo 按 Ctrl+C 可停止服务器
echo.

call npm run dev

pause
