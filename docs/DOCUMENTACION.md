# Detector de asistencia 

## 1. Qué es
Una caja que se pega junto a la puerta del salón. Cuando alguien se para frente al lente, la computadora lo reconoce por el rostro, anota su asistencia en un Excel, dice su nombre en voz alta y una mano impresa en 3D, movida por un servo, lo
saluda. Si el rostro no está registrado, se prende un LED rojo dentro de la caja.

## 2. Flujo
1. La webcam USB (dentro de la caja) manda video a la laptop.
2. Si hay un rostro lo bastante grande (cerca del lente), calcula su vector y lo compara con los registrados.
3. Si coincide durante 3 cuadros seguidos: se anota en el Excel (Puntual o Retardo), la laptop dice "Hola, nombre" y manda el nombre por USB a la XIAO, que mueve el servo.
4. Si el rostro no coincide durante 6 cuadros seguidos: manda `#desconocido` y la XIAO parpadea el LED rojo.

```
Webcam USB ──► Laptop (Python: reconoce, Excel, voz) ──USB serie──► XIAO ESP32-C6 ──► Servo (mano) + LED rojo
```
La laptop hace el reconocimiento; la XIAO es el actuador (mano y LED). Todo funciona sin internet.

## 3. El modelo de IA
- Usamos la biblioteca `face_recognition`, que usa **dlib**.
- **Detección del rostro:** detector HOG + SVM lineal de dlib (`model="hog"`), corre en CPU.
- **Reconocimiento:** una red tipo ResNet de 29 capas convolucionales de dlib, ya entrenada por su autor, convierte cada
  rostro en un **vector de 128 números**. Según el autor, obtiene 99.38 % en el benchmark público LFW.
- **Registro (`enrolar.py`):** se guardan unas 8 muestras por persona (de frente, con y sin sonrisa, un poco de lado).
  No se guardan fotos.
- **Comparación:** distancia euclidiana entre el vector del rostro visto y los guardados. Si la menor distancia es menor
  que `UMBRAL` (0.45) se acepta la identidad. La biblioteca sugiere 0.60; usamos un valor más estricto para evitar falsos
  positivos.
- **Confirmación:** el mismo nombre en 3 cuadros seguidos antes de registrar.

## 4. Parámetros (inicio de `detector/asistencia.py`)
| Parámetro                         | Valor    | Para qué sirve                                                          |
| --------------------------------- | -------- | ----------------------------------------------------------------------- |
| `UMBRAL`                          | 0.45     | distancia máxima para aceptar (menor = más estricto)                    |
| `CUADROS_CONFIRMACION`            | 3        | cuadros seguidos con el mismo nombre                                    |
| `CUADROS_DESCONOCIDO`             | 6        | cuadros seguidos desconocido antes del LED rojo                         |
| `ENFRIAMIENTO_ALERTA_S`           | 2        | segundos entre una alerta roja y la siguiente                           |
| `DURACION_MIN` / `TOLERANCIA_MIN` | 120 / 10 | duración de la clase / hasta cuándo es "Puntual"                        |
| `ZONA_ANCHO` / `ZONA_ALTO`        | 0.50 / 1 | franja de la imagen donde hay que pararse                               |
| `TAMANO_MIN_ROSTRO`               | 0.20     | qué tan cerca hay que estar (fracción del alto de la imagen)            |
| `ESCALA`                          | 0.5      | tamaño de la imagen que se analiza (menor = más rápido, ve menos lejos) |

## 5. Zona de registro
Solo cuenta quien se para en el centro del lente y cerca. Lo de los lados ni se analiza (se ve oscurecido en la ventana).
Si hay varias personas dentro de la zona, se atiende solo a la más cercana; las demás salen como "espera tu turno". Esto
evita que se encimen nombres y que se registre gente que solo pasa.

## 6. Clase y Excel
- La duracion y tiempo de tolerancia es modificable desde el codigo.
- Un solo `asistencia.xlsx`; cada clase es una hoja (por fecha), con la hora de inicio arriba y los registros en tabla.

## 7. Hardware y programa de la XIAO
- XIAO ESP32-C6, servo SG90 en D0 (con capacitor entre 5V y GND), LED rojo con resistencia en D10, webcam USB UGREEN 2K.
- Caja de MDF de 2.5 mm cortada con láser (110 × 70 × 100 mm), mano impresa en 3D (ver `hardware/`).
- Programa `detector/detector_asistencia_xiao_usb/detector_asistencia_xiao_usb.ino`: recibe líneas de texto por USB; un nombre
  mueve el servo (reposo a 90°, saludo entre 65° y 100°) y `#desconocido` parpadea el LED. Queda guardado en la XIAO:
  en otra computadora no hace falta Arduino IDE.

## 8. Privacidad
Ver [PRIVACIDAD.md](PRIVACIDAD.md).

## 9. Limitaciones
- **No detecta si es una persona real:** una foto del rostro en un celular podría pasar como esa persona.
- La exactitud baja con poca luz, contraluz, gorra o cubrebocas. Los modelos de reconocimiento facial no rinden igual
  con todos los rostros; por eso el umbral es estricto.
- La IA corre en la laptop, no en la XIAO (la XIAO ESP32-C6 no tiene potencia ni cámara para esto).
- No medimos formalmente la exactitud en el salón.
- Hay que registrar a cada persona; una persona no registrada se marca como desconocida, no se agrega sola.
