# Privacidad y datos de los rostros

El detector reconoce rostros para registrar asistencia, así que trata datos personales (biométricos).

## Qué se guarda
- Por cada persona registrada: su nombre y unos 8 vectores numéricos calculados a partir de su rostro, en `detector/rostros.pkl`.
  **No se guardan fotos ni video.**
- Por cada clase: nombre, hora y estado (Puntual, Retardo o Ausente) en `detector/asistencia.xlsx`.
- Todo queda en la laptop que corre el programa. No se sube a ningún servidor ni al repositorio.

## Consentimiento
- Solo se registra a quien lo acepta; `enrolar.py` pide confirmación antes de guardar.
- Los vectores faciales no se comparten ni se usan para otra cosa que la asistencia de esta clase.
- Las personas no registradas no se guardan: el sistema solo enciende el LED rojo.

## Cómo se borra
- Para quitar a una persona: `python borrar.py "Nombre"`.
- Ese comando deja una copia (`rostros_respaldo.pkl`). Si la persona pidió que no se guardara su rostro, **borra también ese
  archivo**.
- Al terminar el proyecto se borran `rostros.pkl`, `rostros_respaldo.pkl`, `asistencia*.xlsx`, `sesion_actual.json` y
  `ausentes.txt`.

## Qué no está en el repositorio
Esos archivos están en `.gitignore`, igual que cualquier contraseña de WiFi. El repo solo tiene código y documentación.

## Notificaciones (opcional)
> [!warning] Cuidado con `NTFY_TOPIC`
> Si pones un tema en `NTFY_TOPIC`, la lista de ausentes se manda como texto al servicio público ntfy.sh. **Cualquiera que
> conozca el nombre del tema puede leerla.** Por eso si lo usas, elige un nombre largo y difícil de adivinar, nunca uno genérico como "asistencia".
