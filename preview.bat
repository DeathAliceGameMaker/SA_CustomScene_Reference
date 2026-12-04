@echo off
setlocal
cd /d "%~dp0"
".venv\Scripts\python.exe" -m mkdocs serve -a 127.0.0.1:8000
exit /b %errorlevel%
