@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ========================================
echo      添加当前目录\bin 到用户 PATH 并同步 Python 环境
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
) else (
    :: 添加到用户 PATH
    echo 正在添加 bin 目录到用户 PATH...
    set "NEW_PATH=!USER_PATH!;!BIN_DIR!"
    setx Path "!NEW_PATH!" >nul

    if errorlevel 1 (
        echo ❌ 添加失败
        echo 请尝试以管理员身份运行
    ) else (
        echo ✅ bin 目录添加成功！
    )
)
echo.

:: 检查并安装 uv
echo 检查 uv 是否已安装...
uv --version >nul 2>&1
if errorlevel 1 (
    echo uv 未安装，正在尝试安装...
    python -m pip install uv >nul 2>&1 || (
        echo ❌ 无法安装 uv，请手动安装 uv
        echo 运行: pip install uv
        pause
        exit /b 1
    )
    echo ✅ uv 安装成功
) else (
    echo ✅ uv 已安装
)

:: 检查 pyproject.toml 或 requirements.txt 是否存在
if exist "%~dp0pyproject.toml" (
    echo 📋 发现 pyproject.toml，正在同步依赖...
    uv sync --python %PYTHON_VERSION% --verbose
) else if exist "%~dp0requirements.txt" (
    echo 📋 发现 requirements.txt，正在同步依赖...
    uv venv .venv --python %PYTHON_VERSION%
    uv pip sync requirements.txt --python .venv/Scripts/python.exe
) else (
    echo ⚠️  未找到 pyproject.toml 或 requirements.txt
    echo 创建虚拟环境 .venv...
    uv venv .venv --python %PYTHON_VERSION%
)

if errorlevel 1 (
    echo ❌ uv 同步失败
    pause
    exit /b 1
) else (
    echo ✅ uv 环境同步成功！
)

:: 将 .venv\Scripts 添加到 PATH
set "VENV_SCRIPTS=%~dp0.venv\Scripts"
if exist "!VENV_SCRIPTS!\" (
    echo !USER_PATH! | find /i "!VENV_SCRIPTS!" >nul
    if not errorlevel 1 (
        echo ℹ .venv\Scripts 目录已在 PATH 中
    ) else (
        echo 正在添加 .venv\Scripts 到用户 PATH...
        set "NEW_PATH=!USER_PATH!;!VENV_SCRIPTS!"
        setx Path "!NEW_PATH!" >nul
        
        if errorlevel 1 (
            echo ❌ 添加 .venv\Scripts 失败
            echo 请尝试以管理员身份运行
        ) else (
            echo ✅ .venv\Scripts 添加成功！
        )
    )
)

echo.
echo ========================================
echo      设置完成！
echo ========================================
echo.
echo 注意：
echo   1. 需要重启命令行窗口使 PATH 生效
echo   2. 或者运行: refreshenv
echo.
echo 现在可以直接运行：
echo   - bin 目录下的工具（如：pdf-merge.bat）
echo   - .venv 环境中的 Python 工具
echo.
echo 虚拟环境位置: %~dp0.venv

pause