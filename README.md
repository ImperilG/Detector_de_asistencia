# Detector de asistencia

**Equipo:**
- Sergio Eduardo Posada Montiel
- Koral Flores Ramirez
- Jaime Levi Miranda Añorve
- Joshua Shaiel Duque Gonzales

Profesor: Rafael Pérez Aguirre 
## Problema
Pasar lista a mano le quita tiempo a la clase y se presta a errores, como que el profesor le marque la asistencia a otro alumno.

## Usuario
Profesores y alumnos de un salón de clases.

## Sensa
Una webcam USB dentro de la caja ve a quien se para frente al lente. Una laptop con Python reconoce su rostro y compara su vector contra los alumnos registrados.

## Responde
- Anota la asistencia en un Excel.
- La laptop dice en voz alta el nombre del alumno.
- Una mano impresa en 3D, movida por un servo conectado a una XIAO ESP32-C6, lo saluda.
- Si el rostro no está registrado, se enciende un LED rojo dentro de la caja.
- Opcional: manda la lista de ausentes al celular con ntfy 

## Fabricación
- **Caja láser** de MDF de 2.5 mm, 110 × 70 × 100 mm, con tapa removable. Archivo de corte: [`caja detector.dxf`](hardware/caja/caja%20detector.dxf). Detalles en [hardware/caja](hardware/caja/README.md).
- **Mano 3D** para el servo SG90: [hardware/mano_3d](hardware/mano_3d).
- **Electrónica:** XIAO ESP32-C6, servo SG90, LED rojo con resistencia y capacitor, webcam USB UGREEN 2K.

## Nivel
Hard mode

## Cómo funciona

```
Webcam USB ──► Laptop (Python: reconoce, Excel, voz) ──USB serie──► XIAO ESP32-C6 ──► Servo (mano) + LED rojo
```

1. `detector/asistencia.py` mira solo una **zona central** de la imagen (hay que pararse frente al lente y cerca). Si hay varias personas, atiende a la más cercana.
2. Un modelo ya entrenado convierte el rostro en 128 números y se compara con los alumnos registrados.
3. Si coincide en 3 cuadros seguidos: se anota en el Excel, la laptop dice el nombre y manda el nombre por USB a la XIAO, que mueve la mano.
4. Si no coincide en 6 cuadros seguidos: la XIAO parpadea el LED rojo.

La IA corre en la laptop porque la XIAO ESP32-C6 no tiene cámara ni la potencia necesaria. Todo funciona sin internet. Explicación completa: [docs/DOCUMENTACION.md](docs/DOCUMENTACION.md).

## Instalación 
 [docs/MIGRACION.md](docs/MIGRACION.md).

## Privacidad
El rostro es un dato biométrico. Solo se registra a quien da su consentimiento, se guardan únicamente vectores numéricos (no fotos), todo queda en la laptop y se puede borrar. Detalle en [docs/PRIVACIDAD.md](docs/PRIVACIDAD.md).

## Licencias
- **Código** (Python y Arduino): [MIT](LICENSE).
- **Documentos, caja láser y mano 3D:** [CC BY-NC-ND 4.0](licencia/LICENCIA_DOCUMENTOS.md), la misma que elegimos en el convenio de depósito del resumen.
- **Software de terceros:** ver [AVISOS_TERCEROS.md](licencia/AVISOS_TERCEROS.md).

## Declaración de uso de IA
Usamos IA como asistente. Lo que hizo cada herramienta y lo que hicimos nosotros:

| Parte                         | Herramienta        | Qué hizo la IA                                                            | Qué hicimos y verificamos nosotros                                                                        |
| ----------------------------- | ------------------ | ------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| Reconocimiento facial y Excel | Claude (Anthropic) | Escribió `enrolar.py`, `asistencia.py`, `borrar.py` y `probar_camaras.py` | instalamos el entorno, registramos rostros con consentimiento, probamos y ajustamos umbral, zona y cámara |
| XIAO                          | Claude             | escribió el programa de Arduino y explicó el cableado y diagramas         | soldamos la XIAO, armamos la protoboard, probamos y ajustamos los ángulos                                 |
| Documentación y licencias     | Claude             | redactó la documentación técnica, la privacidad y las licencias           | revisamos y corregimos el contenido                                                                       |
| Git                           | ChatGPT            | Ayudó a resolver un conflicto de Git en el repositorio                    | Koral aplicó la solución y verificó que el repositorio quedara bien                                       |
