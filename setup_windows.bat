@echo off
setlocal
title Samsung Galaxy A14 - Environment Setup
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup_windows.ps1"
pause
