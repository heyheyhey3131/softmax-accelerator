@echo off
rem one-command wrapper, see README.md
python "%~dp0scripts\run_regression.py" %*
exit /b %errorlevel%
