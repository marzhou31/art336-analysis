@echo off
chcp 65001 >nul
title 336资料分析题网站一键同步发布工具
cls
echo ================================================================
echo       🎓 336资料分析题图谱 · GitHub 全自动多端同步工具
echo ================================================================
echo.
echo [1/4] 正在同步 336资料分析题.html 到 index.html...
copy /Y "336资料分析题.html" "index.html" >nul

echo [2/4] 正在检查文件更新状态...
git status -s
echo.
echo [3/4] 正在添加文件并提交本地更改...
git add .

set "commit_msg=更新336资料分析题网站: %date% %time%"
set /p user_msg="请输入本次更新说明（直接回车默认更新）: "
if not "%user_msg%"=="" set "commit_msg=%user_msg%"

git commit -m "%commit_msg%"

echo.
echo [4/4] 正在推送到 GitHub 远程仓库...
git push origin main

echo.
echo ================================================================
echo  🎉 同步已完成！约 1 分钟后手机端刷新即可生效。
echo.
echo  📱 手机 / 平板 / 电脑 访问地址：
echo  🔗 https://marzhou31.github.io/art336-analysis/
echo ================================================================
echo.
pause
