# PSP Turing Panel / Dashboard Eco 7 Ultra

**Windows companion dashboard for the Turing Smart Screen 3.5-inch (480×320).** It renders an XMB-inspired dashboard and sends frames to the display over USB serial.

[Español](#español) · [English](#english)

## English

### Features
- Horizontal 480×320 dashboard with clock, date, media controls, system information and tools.
- Windows keyboard shortcuts; `Ctrl+0` toggles Spanish / English without adding a menu category.
- Immersive photo slideshow with a small footer clock, plus TXT/Markdown reminders.
- Local settings and finance data; no bank connection.
- USB support for the `USB35INCHIPSV2` / CH340-style device, VID/PID `1A86:5722`.

### Requirements
- Windows 10/11, 64-bit.
- Python 3.11, 64-bit.
- Turing Smart Screen 3.5-inch device using the compatible serial protocol.

### Install from this repository
1. Download the repository with **Code → Download ZIP**, or clone it with Git.
2. Extract the entire folder.
3. Run `Preparar_Repositorio.bat` to reconstruct the complete `main.py` from the source segments.
4. Run `Instalar.bat`.
5. Connect the display. If it does not start, run `Diagnostico_Pantalla.bat`.

The repository's Actions workflow packages a Windows ZIP for the **Releases** section. Use the latest release asset when you prefer a ready-to-run package instead of reconstructing the source.

The installer creates `Fotos/` and `Recordatorios/` beside `main.py`. Drag JPG/PNG/WEBP/GIF files into `Fotos/`; drag `.txt`/`.md` files into `Recordatorios/`.

### Language
Press `Ctrl+0` to switch the interface language. The selection is stored locally.

## Español

### Funciones
- Panel horizontal 480×320 con reloj, fecha, controles multimedia, información del sistema y herramientas.
- Atajos de teclado de Windows; `Ctrl+0` alterna Español / English sin añadir otra categoría.
- Presentación inmersiva de fotos con reloj discreto y recordatorios TXT/Markdown.
- Ajustes y datos financieros locales; no se conecta a cuentas bancarias.
- Compatible con el dispositivo `USB35INCHIPSV2`, VID/PID `1A86:5722`.

### Requisitos
- Windows 10/11 de 64 bits.
- Python 3.11 de 64 bits.
- Pantalla Turing Smart Screen 3.5 pulgadas con protocolo serial compatible.

### Instalación desde este repositorio
1. Descarga el repositorio con **Code → Download ZIP**, o clónalo con Git.
2. Extrae toda la carpeta.
3. Ejecuta `Preparar_Repositorio.bat` para reconstruir el `main.py` completo desde los segmentos de código.
4. Ejecuta `Instalar.bat`.
5. Conecta la pantalla. Si no inicia, ejecuta `Diagnostico_Pantalla.bat`.

El flujo de GitHub Actions prepara un ZIP para Windows en la sección **Releases**. Usa ese paquete cuando prefieras instalar directamente sin reconstruir el código.

El instalador crea `Fotos/` y `Recordatorios/` junto a `main.py`. Arrastra imágenes JPG/PNG/WEBP/GIF a `Fotos/` y archivos `.txt`/`.md` a `Recordatorios/`.

### Atajos de idioma
Pulsa `Ctrl+0` para alternar el idioma de la interfaz. La selección se guarda localmente.

## Troubleshooting / Solución de problemas
- Run / Ejecuta `Diagnostico_Pantalla.bat`.
- Check / Revisa `%LOCALAPPDATA%\PSP Turing Panel\logs\panel.log`.
- Use / Usa `Reparar_Dependencias.bat` only if Python dependencies are damaged / solo si las dependencias de Python están dañadas.

## Safety and user data / Seguridad y datos
Do not commit personal photos, reminders, finance files, credentials or unredacted logs. The `Fotos/` and `Recordatorios/` directories contain only empty placeholders in this repository.

## Release status
Current source version: **7.0.22**. The source supports automatic USB reconnection attempts and rescans the Photos folder every four seconds while the slideshow is active. Those behaviors were simulated locally; physical disconnect/reconnect testing on an actual Windows PC and Turing display is still required.

## License
No license has been selected yet. Public visibility alone does not grant permission to redistribute or reuse this code. Contact the repository owner before reuse or redistribution.
