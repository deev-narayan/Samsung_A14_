@echo off
setlocal
title Samsung Galaxy A14 - Anti-Knox / MDM Defense
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0block_mdm.ps1"
pause
