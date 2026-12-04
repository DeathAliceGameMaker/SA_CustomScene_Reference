@echo off
setlocal
cd /d "%~dp0"
".venv\Scripts\python.exe" -m mkdocs build --clean --strict
exit /b %errorlevel%
