@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo   龚桂强作品集 - 构建线上发布包
echo ========================================
echo.

where npm >nul 2>nul
if errorlevel 1 (
  echo [错误] 未检测到 Node.js / npm，请先安装：https://nodejs.org/
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo 正在安装依赖...
  call npm install
  if errorlevel 1 (
    echo [错误] 依赖安装失败
    pause
    exit /b 1
  )
)

echo 正在构建 dist 发布包...
call npm run build
if errorlevel 1 (
  echo [错误] 构建失败
  pause
  exit /b 1
)

echo.
echo [完成] 发布包已生成：dist 文件夹
echo.
echo 正在打包 portfolio-release.zip（便于上传控制台）...
powershell -NoProfile -Command "if (Test-Path 'portfolio-release.zip') { Remove-Item 'portfolio-release.zip' -Force }; Compress-Archive -Path 'dist\*' -DestinationPath 'portfolio-release.zip' -CompressionLevel Optimal"
if exist "portfolio-release.zip" (
  echo [完成] 压缩包：portfolio-release.zip
) else (
  echo [提示] 压缩包生成失败，可直接上传 dist 文件夹内全部文件
)
echo.
echo 下一步（国内访问推荐）：
echo   1. 登录腾讯云 CloudBase 或 阿里云 OSS 静态网站
echo   2. 上传 dist 内【全部文件】或解压 portfolio-release.zip 后上传
echo   3. 开启 SPA：404 / 错误文档 指向 index.html
echo   4. 使用平台域名测试，再绑定自己的域名（国内域名需备案）
echo.
echo 正在打开 dist 文件夹...
start "" "%~dp0dist"

pause
