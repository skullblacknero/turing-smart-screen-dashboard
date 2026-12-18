@echo off
setlocal
chcp 65001 >nul
set "BASE=%LOCALAPPDATA%\Programs\PSP Turing Panel"
if exist "%BASE%\venv\Scripts\python.exe" (
  "%BASE%\venv\Scripts\python.exe" "%BASE%\diagnostico_multimedia.py"
) else (
  py -3.11 "%~dp0diagnostico_multimedia.py"
)
echo.
echo Si Brave no aparece, Windows no esta publicando esa sesion multimedia.
pause
