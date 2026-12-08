@echo off
REM Runs the correctness checks and the full benchmark on this computer.
cd /d "%~dp0"
python --version || (echo Python is not installed or not on PATH. & pause & exit /b 1)
python tools\check.py || (echo Correctness check FAILED. & pause & exit /b 1)
python tools\run_bench.py --reps 5 || (echo Benchmark FAILED. & pause & exit /b 1)
echo.
echo FINISHED. Please send back the folder results\%COMPUTERNAME%
pause
