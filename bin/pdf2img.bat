@echo off
chcp 65001 >nul  

for %%A in ("%~dp0..") do set "ROOT_DIR=%%~fA"

if "%~2"=="" (
    %ROOT_DIR%\.venv\Scripts\python.exe %ROOT_DIR%\src\python\pdf2img.py --input %~f1 
)else (
    %ROOT_DIR%\.venv\Scripts\python.exe %ROOT_DIR%\src\python\pdf2img.py --input %~f1 --dpi %2
)
