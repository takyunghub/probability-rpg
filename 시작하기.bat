@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo.
echo  경우의수 RPG 로컬 서버 시작
echo  접속 링크: http://localhost:8080/game.html
echo.

start "경우의수 RPG 서버" /MIN python -m http.server 8080
timeout /t 1 /nobreak >nul
start http://localhost:8080/game.html

echo 브라우저에서 위 링크로 접속합니다.
echo 서버를 끄려면 작업 표시줄의 Python 창을 종료하세요.
echo.
pause
