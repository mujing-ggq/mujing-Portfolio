@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo   压缩项目图片（PNG -^> WebP）
echo ========================================
echo.
echo 需要 Node.js。首次运行会安装 sharp。
echo 建议先备份 public\images 文件夹。
echo.

where npm >nul 2>nul
if errorlevel 1 (
  echo [错误] 未检测到 npm
  pause
  exit /b 1
)

if not exist "node_modules\sharp" (
  echo 安装 sharp...
  call npm install --no-save sharp
)

node scripts\compress-images.mjs
pause
