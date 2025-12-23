@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ========================================
echo      添加当前目录\bin 到用户 PATH
echo ========================================
echo.

:: 获取当前目录下的 bin 目录
set "BIN_DIR=%~dp0bin"

:: 检查 bin 目录是否存在
if not exist "!BIN_DIR!\" (
    echo ❌ 错误: 找不到 bin 目录
    echo 当前目录: %~dp0
    echo bin 目录应该位于: !BIN_DIR!
    pause
    exit /b 1
)

:: 转换为绝对路径
for %%A in ("!BIN_DIR!.") do set "BIN_DIR=%%~fA"
echo 📁 工具目录: !BIN_DIR!
echo.

:: 检查是否已在 PATH 中
for /f "tokens=2*" %%A in ('reg query "HKCU\Environment" /v Path 2^>nul') do set "USER_PATH=%%B"

echo !USER_PATH! | find /i "!BIN_DIR!" >nul
if not errorlevel 1 (
    echo ℹ bin 目录已在 PATH 中
    pause
    exit /b 0
)

:: 添加到用户 PATH
echo 正在添加到用户 PATH...
set "NEW_PATH=!USER_PATH!;!BIN_DIR!"
setx Path "!NEW_PATH!" >nul

if errorlevel 1 (
    echo ❌ 添加失败
    echo 请尝试以管理员身份运行
) else (
    echo ✅ 添加成功！
    echo.
    echo 注意：需要重启命令行窗口使 PATH 生效
    echo 或者运行: refreshenv
    echo.
    echo 现在可以直接运行 bin 目录下的工具：
    echo   例如：pdf-merge.bat 文件1.pdf 文件2.pdf
)

pause