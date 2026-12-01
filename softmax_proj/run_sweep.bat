@echo off
rem one-command wrapper, see README.md
python "%~dp0scripts\run_sweep.py" %*
exit /b %errorlevel%
