@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"
echo Reconstruyendo el codigo fuente PSP Turing Panel 7.0.22...
py -3.11 build_source.py
if errorlevel 1 (
  echo.
  echo ERROR: No se pudo reconstruir main.py.
  pause
  exit /b 1
)
echo.
echo Fuente reconstruida. Ahora puedes ejecutar Instalar.bat.
pause
