@echo off
setlocal
cd /d "%~dp0"
if exist ".venv\Scripts\python.exe" goto install
if defined REFERENCE_PYTHON (
  "%REFERENCE_PYTHON%" -m venv .venv
) else (
  py -3 -m venv .venv 2>nul || python -m venv .venv
)
if errorlevel 1 exit /b 1
:install
".venv\Scripts\python.exe" -c "import sys; assert sys.version_info >= (3,11), 'Python 3.11+ required'" || exit /b 1
".venv\Scripts\python.exe" -m pip install -r requirements.txt || exit /b 1
if not exist reference.local.toml copy /y reference.example.toml reference.local.toml >nul
exit /b 0
