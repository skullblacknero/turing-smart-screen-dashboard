@echo off
setlocal EnableExtensions
chcp 65001 >nul
set "BASE=%LOCALAPPDATA%\Programs\PSP Turing Panel"
cd /d "%BASE%"
echo DIAGNOSTICO PSP TURING PANEL 7.0.22
echo.
if not exist "venv\Scripts\python.exe" (
  echo No existe el entorno virtual. Ejecuta Instalar.bat.
  pause
  exit /b 1
)
"venv\Scripts\python.exe" -c "import serial; from serial.tools import list_ports; from PIL import Image; print('Dependencias basicas: OK')"
if errorlevel 1 goto error
echo.
echo Puertos serie detectados:
"venv\Scripts\python.exe" -c "from serial.tools import list_ports; [print(p.device, 'VID=',p.vid, 'PID=',p.pid, 'SERIAL=',p.serial_number, p.description) for p in list_ports.comports()]"
echo.
echo Iniciando panel en consola:
"venv\Scripts\python.exe" -B "main.py"
echo.
echo Registro: %LOCALAPPDATA%\PSP Turing Panel\logs\panel.log
pause
exit /b 0
:error
echo Fallo una dependencia. Ejecuta Instalar.bat para reparar.
pause
exit /b 1
