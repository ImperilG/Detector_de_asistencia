# Software y modelos de terceros

Este proyecto usa las siguientes herramientas, cada una con su propia licencia. No se incluyen copias en el repositorio:
se instalan por separado (ver `detector/requirements.txt`).

| Componente | Para qué lo usamos | Licencia |
|---|---|---|
| dlib (paquete `dlib-bin`) | detección y reconocimiento de rostros | Boost Software License |
| face_recognition | interfaz sencilla sobre dlib | MIT |
| face_recognition_models | modelos ya entrenados (de Davis King) | dominio público / CC0 1.0 (según su página en PyPI; los metadatos del paquete dicen MIT) |
| OpenCV | captura de la cámara y ventana de video | Apache 2.0 |
| openpyxl | escribir el Excel de asistencia | MIT |
| pyserial | hablar con la XIAO por USB | BSD |
| requests | notificación opcional (ntfy) | Apache 2.0 |
| NumPy, Pillow, Click | dependencias | BSD / MIT-CMU / BSD |
| ESP32Servo (Arduino) | mover el servo desde la XIAO | LGPL 2.1 o posterior (según el repositorio del autor) |

Las licencias de las dependencias de Python se leyeron de los metadatos de los paquetes instalados; la de ESP32Servo,
del repositorio de su autor.

## Qué no cubren las licencias del proyecto
Los datos de las personas (rostros registrados, `asistencia.xlsx`) no forman parte del proyecto ni se licencian: son
datos personales y no se publican. Ver `docs/PRIVACIDAD.md`.
