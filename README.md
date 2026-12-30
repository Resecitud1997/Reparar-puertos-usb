<div align="center">

# 🔧 Reparador de Puertos USB

**Herramienta de mantenimiento y diagnóstico básico de puertos USB para Windows**

[![Versión](https://img.shields.io/badge/versión-v0.0.1-blue)](https://github.com/Resecitud1997/Reparar-puertos-usb/releases/tag/Windows_repairUsb)
[![Plataforma](https://img.shields.io/badge/plataforma-Windows-0078D4?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![Estado](https://img.shields.io/badge/estado-versión%20inicial-orange)](https://github.com/Resecitud1997/Reparar-puertos-usb)

</div>

---

## 📌 Descripción

**Reparador de Puertos USB** es un software para Windows cuyo propósito es ejecutar una serie de tareas de mantenimiento relacionadas con los controladores y dispositivos USB del equipo.

La versión publicada **v0.0.1** presenta un asistente de confirmación antes de iniciar las operaciones. Según el mensaje mostrado por el programa, el procedimiento contempla:

1. Escanear los controladores USB.
2. Reiniciar los servicios USB.
3. Limpiar la caché de dispositivos.
4. Detectar el hardware.

El objetivo es ayudar a resolver ciertos problemas de reconocimiento o funcionamiento de dispositivos USB mediante tareas de mantenimiento del sistema.

> **Importante:** el programa no puede garantizar la reparación de todos los fallos USB. Un puerto dañado físicamente, un cable defectuoso, una unidad averiada o un problema de alimentación pueden requerir una reparación o sustitución de hardware.

## ✨ Funciones principales

| Función | Descripción |
|---|---|
| Escaneo de controladores USB | Inicia un proceso de revisión de los controladores USB, según la implementación del programa. |
| Reinicio de servicios USB | Solicita el reinicio de los servicios USB contemplados por el software. Puede interrumpir temporalmente dispositivos conectados. |
| Limpieza de caché de dispositivos | Ejecuta la tarea de limpieza de caché prevista por el programa. |
| Detección de hardware | Inicia una nueva detección de hardware para que Windows pueda reconocer dispositivos. |
| Confirmación antes de continuar | Muestra un aviso para que el usuario decida si desea iniciar el procedimiento. |

La lista anterior describe las acciones anunciadas por la interfaz de la versión mostrada. Los detalles internos, los servicios concretos y el alcance de cada operación dependen del código incluido en la versión publicada.

## 🖥️ Capturas de pantalla

### 1. Confirmación antes de reparar

Antes de iniciar el procedimiento, el programa muestra una ventana de confirmación con las tareas que se van a realizar.

![Ventana de confirmación del Reparador de Puertos USB](assets/confirmacion-reparador-usb.png)

**¿Qué debes hacer?**

- Selecciona **Sí** para continuar con el procedimiento anunciado.
- Selecciona **No** para cancelar y no iniciar las operaciones.

### 2. Descarga desde GitHub Releases

La versión inicial se encuentra publicada en la sección de versiones del repositorio. En la captura se identifica el instalador `ReparadorUSB-Setup.exe`.

![Publicación de la versión v0.0.1 en GitHub Releases](assets/github-release-v0.0.1.png)

**Archivo de instalación mostrado:** `ReparadorUSB-Setup.exe`  
**Tamaño mostrado en la publicación:** 46,9 MB  
**Versión:** `v0.0.1-Setup-Reparar-PuertoUsb`

El tamaño y los archivos disponibles pueden cambiar si se publica una versión nueva.

---

## ⬇️ Descargar el programa

Descarga el instalador desde la publicación oficial del proyecto:

### [➡️ Descargar ReparadorUSB-Setup.exe — GitHub Releases](https://github.com/Resecitud1997/Reparar-puertos-usb/releases/tag/Windows_repairUsb)

Pasos:

1. Abre el enlace de GitHub Releases.
2. Busca la sección **Assets**.
3. Selecciona `ReparadorUSB-Setup.exe`.
4. Espera a que termine la descarga.
5. Localiza el archivo descargado en la carpeta **Descargas** de Windows.

**Recomendación de seguridad:** descarga el instalador únicamente desde el repositorio oficial. Antes de ejecutarlo, comprueba que el archivo procede de la publicación esperada y analiza el archivo con Microsoft Defender u otra herramienta de seguridad. Si Windows muestra una advertencia, no la ignores sin verificar primero el origen y la integridad del archivo.

## 💿 Instalación en Windows

1. Descarga `ReparadorUSB-Setup.exe` desde el enlace anterior.
2. Abre la carpeta donde se descargó.
3. Haz doble clic en el instalador.
4. Si Windows solicita confirmación de seguridad, verifica el editor y el origen del archivo antes de continuar.
5. Sigue las indicaciones que aparezcan en el asistente de instalación.
6. Cuando la instalación termine, abre el programa desde el acceso creado por el instalador, si corresponde.

> **Permisos:** algunas operaciones de mantenimiento de controladores o servicios del sistema pueden necesitar permisos de administrador. Si el programa los solicita, utiliza una cuenta autorizada. No desactives el antivirus ni las protecciones de Windows para forzar la instalación.

La captura de GitHub confirma la existencia del archivo instalador en la publicación, pero no muestra todas las pantallas del asistente. Por eso, los nombres de botones y las opciones adicionales de instalación pueden variar.

## 🧰 Cómo utilizar el Reparador de Puertos USB

### Antes de comenzar

Para reducir el riesgo de pérdida de datos o interrupciones:

- Guarda tu trabajo y cierra los programas que estén utilizando dispositivos USB.
- Finaliza las transferencias de archivos.
- Expulsa de forma segura memorias USB y discos externos cuando sea posible.
- No desconectes dispositivos durante una operación en curso.
- Si utilizas un teclado o ratón USB, ten presente que podrían dejar de responder temporalmente si se reinician componentes USB.
- Conecta el equipo a la corriente si es un portátil y evita apagarlo durante el procedimiento.

### Procedimiento

1. Abre **Reparador de Puertos USB**.
2. Lee el aviso de confirmación.
3. Revisa las tareas que anuncia la ventana:
   - Escanear controladores USB.
   - Reiniciar servicios USB.
   - Limpiar caché de dispositivos.
   - Detectar hardware.
4. Pulsa **Sí** únicamente si deseas continuar y has guardado tu trabajo.
5. Permite que el programa complete las operaciones que implemente.
6. Si Windows solicita reiniciar el equipo, guarda todo y sigue la indicación.
7. Cuando termine, conecta nuevamente el dispositivo USB.
8. Comprueba si Windows lo reconoce y si funciona correctamente.

Si no deseas ejecutar el procedimiento, pulsa **No** en la ventana de confirmación.

### ¿Qué hacer después?

- Prueba el dispositivo en otro puerto USB.
- Si es posible, prueba otro cable.
- Comprueba el dispositivo en otro equipo.
- Abre el Administrador de dispositivos de Windows y revisa si aparecen advertencias en los controladores USB.
- Si el problema continúa, consulta el soporte del fabricante del equipo o del dispositivo.

---

## 🧩 Requisitos y compatibilidad

- **Sistema operativo:** Windows.
- **Instalador publicado:** `ReparadorUSB-Setup.exe`.
- **Espacio de descarga mostrado:** aproximadamente 46,9 MB.
- **Permisos:** pueden ser necesarios permisos de administrador para determinadas tareas del sistema.

La descripción de la publicación indica que el programa está destinado a Windows y menciona cualquier versión. Sin embargo, no se proporciona una matriz de pruebas por versión de Windows. Por tanto, la compatibilidad con cada edición y compilación debe verificarse antes de considerarla garantizada.

## 🛠️ Solución de problemas

### Windows no reconoce mi memoria USB

1. Prueba otro puerto.
2. Comprueba la memoria en otro equipo.
3. Revisa si el dispositivo aparece en el Administrador de dispositivos.
4. Comprueba si el problema se debe al cable, al dispositivo o al puerto físico.

### El teclado o ratón dejó de responder

Si el procedimiento reinicia componentes USB, algunos periféricos pueden desconectarse temporalmente. Espera a que Windows restablezca el funcionamiento. Si no vuelven a responder, reinicia el equipo de forma segura.

### El instalador no se abre

- Comprueba que la descarga haya finalizado correctamente.
- Vuelve a descargar el instalador desde la publicación oficial.
- Analiza el archivo con Microsoft Defender.
- Comprueba que tu cuenta tenga los permisos necesarios.
- No desactives las protecciones de Windows para ejecutar un archivo cuya procedencia no hayas verificado.

### El problema continúa después de utilizar el programa

El fallo podría estar relacionado con el hardware, la alimentación, el cable, el firmware, el controlador del fabricante o la propia unidad USB. El software no puede reparar daños físicos.

## 🔒 Seguridad y uso responsable

Este programa realiza o anuncia operaciones que pueden afectar temporalmente a la conectividad USB del equipo. Utilízalo con precaución.

- No lo ejecutes mientras se copian archivos importantes.
- No interrumpas el equipo durante el mantenimiento.
- Mantén copias de seguridad de los datos importantes.
- Descarga el instalador desde la publicación oficial.
- No ejecutes versiones modificadas o de procedencia desconocida.
- No utilices el programa como sustituto de una reparación física.

## 📦 Versiones y actualizaciones

### Versión actual: v0.0.1

**Nombre de la publicación:** `v0.0.1-Setup-Reparar-PuertoUsb`  
**Instalador:** `ReparadorUSB-Setup.exe`

Consulta las versiones y sus archivos en:

[Historial de versiones — GitHub Releases](https://github.com/Resecitud1997/Reparar-puertos-usb/releases)

## 🐛 Reportar errores o problemas

Si encuentras un error, abre la sección de incidencias del repositorio:

[➡️ Reportar un problema en GitHub Issues](https://github.com/Resecitud1997/Reparar-puertos-usb/issues)

Para facilitar la revisión, incluye:

- Versión de Windows.
- Versión del Reparador de Puertos USB.
- Descripción del problema.
- Mensaje de error, si aparece.
- Pasos que realizaste antes del fallo.

No publiques contraseñas, claves de producto ni información privada.

## 👨‍💻 Repositorio

**Proyecto:** Reparar-puertos-usb  
**Autor / cuenta del repositorio:** Resecitud1997

[Ver repositorio en GitHub](https://github.com/Resecitud1997/Reparar-puertos-usb)

## 📄 Derechos de autor y licencia

La publicación original indica que el software es legítimo y reserva los derechos de autor. También incluye el texto de atribución: “Andy del juicio por ser Dios de la municipalidad de protección mundial año 2018 d.c.”

No se identifica una licencia de software específica en las capturas proporcionadas. Por ello, este README no concede permisos de redistribución, modificación ni uso comercial. Consulta los archivos de licencia del repositorio o al titular de los derechos para conocer las condiciones aplicables.

---

<div align="center">

**Reparador de Puertos USB — Mantenimiento USB para Windows**

Gracias por visitar el proyecto.

[Repositorio](https://github.com/Resecitud1997/Reparar-puertos-usb) · [Descargas](https://github.com/Resecitud1997/Reparar-puertos-usb/releases) · [Incidencias](https://github.com/Resecitud1997/Reparar-puertos-usb/issues)

</div>
