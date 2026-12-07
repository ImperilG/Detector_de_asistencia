
# Copiarlo en otra computadora.

1. **Código:** `git clone git@github.com:ImperilG/Detector_de_asistencia.git` (el repo no incluye datos de rostros).
2. **Instalar:** en macOS o Linux, desde `detector/`: `bash instalar.sh`. En Windows no lo probamos.
		Si no funciona desde la carpeta detector corre esto por separado.
	`python3 -m venv venv
	`source venv/bin/activate
	`pip install --upgrade pip
	`pip install "setuptools<81"
	`pip install numpy opencv-python openpyxl requests pyserial Pillow Click dlib-bin face_recognition_models
	`pip install --no-deps face_recognition
3. **Cámara:** `python probar_camaras.py` y poner el número en `CAMARA` (en `enrolar.py` y `asistencia.py`).
4. **XIAO:** conectarla por USB; ya trae su programa. Se detecta sola; si no, poner `PUERTO_XIAO`.
5. **Rostros:**  Que cada persona se registre ahí con`python enrolar.py "Nombre"` y acepte.

## Verificar antes
- `python asistencia.py` con alguien frente al lente: debe saludar.
- Prueba un rostro no registrado: debe parpadear el LED.
- Tenlo probado el día antes, en la misma computadora que vas a usar.
