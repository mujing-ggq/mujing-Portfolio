@echo off
chcp 65001 >nul
cd /d "%~dp0"

set "GIT=C:\Program Files\Git\cmd\git.exe"
set "GH=C:\Program Files\GitHub CLI\gh.exe"

echo ========================================
echo   推送作品集到 GitHub
echo   仓库: mujing-ggq/mujing-Portfolio
echo ========================================
echo.

if not exist "%GIT%" (
  echo [错误] 未找到 Git，请先安装 Git for Windows
  pause
  exit /b 1
)

"%GH%" auth status >nul 2>nul
if errorlevel 1 (
  echo 尚未登录 GitHub，正在打开登录流程...
  echo 按提示在浏览器中完成授权，或使用设备码登录。
  echo.
  "%GH%" auth login --hostname github.com --git-protocol https --web
  if errorlevel 1 (
    echo.
    echo 若浏览器登录失败，可改用设备码：
    "%GH%" auth login --hostname github.com --git-protocol https
  )
)

echo.
echo 检查远程仓库...
"%GH%" repo view mujing-ggq/mujing-Portfolio >nul 2>nul
if errorlevel 1 (
  echo 远程仓库不存在，正在创建 mujing-Portfolio ...
  "%GH%" repo create mujing-Portfolio --public --source=. --remote=origin --push
  if errorlevel 1 (
    echo [提示] 自动创建失败。请先在 GitHub 网页手动创建空仓库：
    echo   https://github.com/new
    echo   仓库名: mujing-Portfolio
    echo 创建后重新运行本脚本。
    pause
    exit /b 1
  )
  goto done
)

echo 正在推送到 GitHub（约 300MB，首次较慢）...
"%GIT%" push -u origin main
if errorlevel 1 (
  echo.
  echo [错误] 推送失败。常见原因：
  echo   1. 未登录 GitHub - 重新运行本脚本并完成登录
  echo   2. 仓库未创建 - 先在 GitHub 创建 mujing-Portfolio
  echo   3. 网络问题 - 可尝试开代理后重试
  pause
  exit /b 1
)

:done
echo.
echo [完成] 仓库地址：
echo   https://github.com/mujing-ggq/mujing-Portfolio
echo.
pause
