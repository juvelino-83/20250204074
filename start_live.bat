@echo off
title Portfolio Live Link (Django + Cloudflare)
start "Django Server" cmd /k "cd /d C:\Trabalho_Final\portfolio_project && python manage.py runserver"
timeout /t 3 /nobreak >nul
"C:\Program Files (x86)\cloudflared\cloudflared.exe" tunnel --url http://127.0.0.1:8000
pause
