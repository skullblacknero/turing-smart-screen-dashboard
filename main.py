# PSP Turing Panel 7.0.22 - source bootstrap
# Run: py -3.11 build_source.py
# Then use the generated main.py with Instalar.bat.
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
PARTS = sorted((ROOT / "source").glob("main_part_*.txt"))

if not PARTS:
    raise SystemExit("No se encontro source/main_part_*.txt. Descarga el repositorio completo.")

raise SystemExit(
    "Este es el lanzador de la fuente fragmentada. Primero ejecuta:\n"
    "  py -3.11 build_source.py\n"
    "El script reconstruira main.py completo. Despues ejecuta Instalar.bat."
)
