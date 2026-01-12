@echo off
chcp 65001 >nul  

for %%A in ("%~dp0..") do set "ROOT_DIR=%%~fA"

if "%~1"=="" (
%ROOT_DIR%\.venv\Scripts\python.exe %ROOT_DIR%\src\python\generate_envexample.py
)else (
%ROOT_DIR%\.venv\Scripts\python.exe %ROOT_DIR%\src\python\generate_envexample.py --input %~f1 
)