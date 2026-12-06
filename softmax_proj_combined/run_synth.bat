@echo off
rem one-command wrapper, see README.md
python "%~dp0scripts\run_synth.py" %*
exit /b %errorlevel%
