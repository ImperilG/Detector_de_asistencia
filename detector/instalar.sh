#!/usr/bin/env bash
# Instala todo lo necesario en un entorno virtual nuevo (macOS o Linux).
# Uso:  bash instalar.sh      (desde la carpeta detector/)
# Si ya tienes un entorno "venv" que funciona, no hace falta correrlo.
set -e
cd "$(dirname "$0")"

PY=${PYTHON:-python3}
echo "Usando: $($PY --version)"
$PY -m venv venv
source venv/bin/activate

pip install --upgrade pip
pip install "setuptools<81"
pip install -r requirements.txt
pip install --no-deps face_recognition   # aparte: evita que pip intente compilar dlib

echo
echo "Comprobando que todo importa..."
python - <<'PY'
import cv2, face_recognition, numpy, openpyxl, serial, requests
print("Todo listo.")
PY

cat <<'MSG'

Siguientes pasos:
  source venv/bin/activate
  python probar_camaras.py        # para saber qué número poner en CAMARA
  python enrolar.py "Nombre"      # registrar a cada persona (pide consentimiento)
  python asistencia.py            # iniciar la clase
Conecta la XIAO por USB antes de iniciar (ya trae su programa).
MSG
