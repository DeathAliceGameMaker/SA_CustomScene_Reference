@echo off
setlocal
cd /d "%~dp0"
".venv\Scripts\python.exe" generate_reference.py %*
exit /b %errorlevel%
