@echo off
setlocal EnableExtensions
chcp 65001 >nul
set "ROOT=%~dp0"
set "BASE=%LOCALAPPDATA%\Programs\PSP Turing Panel"
set "VENV=%BASE%\venv"
set "PYEXE=%VENV%\Scripts\python.exe"
cd /d "%ROOT%"

echo ================================================
echo PSP TURING PANEL 7.0.22 - INSTALADOR
echo ================================================
echo.
where py >nul 2>nul
if errorlevel 1 (
  echo ERROR: instala Python 3.11 de 64 bits desde python.org.
  pause
  exit /b 1
)
py -3.11 -c "import sys,struct; raise SystemExit(0 if sys.version_info[:2] == (3,11) and struct.calcsize('P') == 8 else 1)"
if errorlevel 1 (
  echo ERROR: se requiere Python 3.11 de 64 bits.
  pause
  exit /b 1
)

if exist "%ROOT%build_source.py" (
  echo [1/5] Reconstruyendo el codigo fuente...
  py -3.11 build_source.py
  if errorlevel 1 (
    echo ERROR: no se pudo reconstruir main.py desde source.
    pause
    exit /b 1
  )
)
if not exist "%ROOT%main.py" (
  echo ERROR: no se encontro main.py. Ejecuta Preparar_Repositorio.bat.
  pause
  exit /b 1
)

echo [2/5] Preparando carpeta de instalacion...
if not exist "%BASE%" mkdir "%BASE%"
if errorlevel 1 goto error
copy /Y "%ROOT%main.py" "%BASE%\main.py" >nul
copy /Y "%ROOT%requirements.txt" "%BASE%\requirements.txt" >nul
copy /Y "%ROOT%energia_tapa.ps1" "%BASE%\energia_tapa.ps1" >nul
copy /Y "%ROOT%diagnostico_multimedia.py" "%BASE%\diagnostico_multimedia.py" >nul
copy /Y "%ROOT%Diagnostico_Pantalla.bat" "%BASE%\Diagnostico_Pantalla.bat" >nul
copy /Y "%ROOT%Diagnostico_Multimedia.bat" "%BASE%\Diagnostico_Multimedia.bat" >nul
copy /Y "%ROOT%Tapa_cerrada_ON.bat" "%BASE%\Tapa_cerrada_ON.bat" >nul
copy /Y "%ROOT%Tapa_cerrada_OFF.bat" "%BASE%\Tapa_cerrada_OFF.bat" >nul
copy /Y "%ROOT%Atajos.txt" "%BASE%\Atajos.txt" >nul
if exist "%ROOT%VERSION.txt" copy /Y "%ROOT%VERSION.txt" "%BASE%\VERSION.txt" >nul
if not exist "%BASE%\Fotos" mkdir "%BASE%\Fotos"
if not exist "%BASE%\Recordatorios" mkdir "%BASE%\Recordatorios"

echo [3/5] Creando entorno Python...
if not exist "%PYEXE%" (
  py -3.11 -m venv "%VENV%"
  if errorlevel 1 goto error
)
if not exist "%PYEXE%" (
  echo ERROR: no se pudo crear el entorno virtual.
  goto error
)

echo [4/5] Instalando dependencias...
"%PYEXE%" -m pip install --upgrade pip
if errorlevel 1 goto error
"%PYEXE%" -m pip install --no-cache-dir -r "%BASE%\requirements.txt"
if errorlevel 1 goto error

echo [5/5] Comprobando e iniciando...
"%PYEXE%" -c "import serial; from PIL import Image; from winrt.windows.media.control import GlobalSystemMediaTransportControlsSessionManager; print('Dependencias OK')"
if errorlevel 1 goto error
start "" "%VENV%\Scripts\pythonw.exe" -B -OO "%BASE%\main.py"
echo.
echo Instalacion terminada.
echo Fotos: %BASE%\Fotos
echo Recordatorios: %BASE%\Recordatorios
echo Atajo de idioma: Ctrl+0
pause
exit /b 0

:error
echo.
echo ERROR: la instalacion no pudo terminar. Revisa Internet y los mensajes anteriores.
pause
exit /b 1
