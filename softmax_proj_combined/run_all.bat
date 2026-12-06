@echo off
rem runs every reproduction step, see README.md
python "%~dp0scripts\run_all.py" %*
exit /b %errorlevel%
