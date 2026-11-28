@echo off
chcp 65001 >nul
title Publish to GitHub
cd /d "%~dp0"
echo.
echo ================================================
echo   发布圣诞树到 GitHub  (Publish to GitHub)
echo ================================================
echo.
echo  1. 先在浏览器打开 https://github.com/new 创建一个
echo     「空」仓库（Public，不要勾选 Add a README）
echo.
echo  2. 把仓库地址粘贴到下面，然后按回车。
echo     例如: https://github.com/你的用户名/christmas-tree.git
echo.
set /p REPO=Repo URL: 
if "%REPO%"=="" (
  echo 没有输入地址。
  pause
  exit /b 1
)
echo.
echo 正在推送，首次会弹出 GitHub 登录窗口，请登录授权...
git remote remove origin 2>nul
git remote add origin %REPO%
git add -A 2>nul
git -c user.name="ChristmasTree" -c user.email="tree@local" commit -m "update" 2>nul
git branch -M main
git push -u origin main
if errorlevel 1 (
  echo.
  echo ================================================
  echo  推送失败。常见原因：仓库不是空的。
  echo  解决：到 GitHub 上删除这个仓库，重新创建时
  echo  不要勾选 "Add a README file"，再运行本脚本。
  echo ================================================
  pause
  exit /b 1
)
echo.
echo ================================================
echo  推送成功！最后一步开启网站：
echo    仓库页面 -> Settings -> Pages
echo    Source 选 "Deploy from a branch"
echo    Branch 选 main，目录 / (root) -> Save
echo    等 1-2 分钟，网站地址：
echo    https://你的用户名.github.io/仓库名/
echo ================================================
pause
