@echo off
chcp 65001 >nul
echo ========================================
echo   星露谷婚礼请柬 - GitHub 上传工具
echo ========================================
echo.

REM 检查Git是否安装
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到Git，请先安装Git：https://git-scm.com/downloads
    pause
    exit /b 1
)

echo [信息] Git已安装
echo.

REM 检查是否已经初始化Git
if exist .git (
    echo [信息] Git仓库已初始化
) else (
    echo [信息] 正在初始化Git仓库...
    git init
    git branch -M main
)

echo.
echo 请输入你的GitHub用户名：
set /p username=
echo.
echo 请输入仓库名称（例如 wedding-invitation）：
set /p repo=
echo.
echo ========================================
echo   上传信息确认
echo ========================================
echo   用户名：%username%
echo   仓库名：%repo%
echo   仓库地址：https://github.com/%username%/%repo%.git
echo ========================================
echo.
echo 确认上传？(Y/N)
set /p confirm=

if /i not "%confirm%"=="Y" (
    echo 已取消上传
    pause
    exit /b 0
)

echo.
echo [信息] 正在添加文件...
git add .

echo [信息] 正在提交...
git commit -m "星露谷婚礼请柬 - 初始版本"

echo [信息] 正在关联远程仓库...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/%username%/%repo%.git

echo [信息] 正在推送到GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo   上传成功！
    echo ========================================
    echo.
    echo 下一步：开启GitHub Pages
    echo 1. 访问仓库：https://github.com/%username%/%repo%
    echo 2. 点击 Settings -^> Pages
    echo 3. Source 选择 Deploy from a branch
    echo 4. Branch 选择 main，文件夹选择 / (root)
    echo 5. 点击 Save
    echo.
    echo 等待1-2分钟后访问：
    echo https://%username%.github.io/%repo%/
    echo.
) else (
    echo.
    echo [错误] 上传失败，请检查：
    echo 1. 用户名和仓库名是否正确
    echo 2. 仓库是否已在GitHub上创建
    echo 3. 网络连接是否正常
    echo.
)

pause
