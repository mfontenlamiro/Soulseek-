# SoulseekQt — Modern Dark

SoulseekQt es de código cerrado y no trae modo oscuro. Pero es una app Qt, y
Qt permite cargar un *stylesheet* al arrancar (`-stylesheet archivo.qss`).
Este repo trae un tema oscuro (`dark.qss`) y lanzadores que abren tu SoulseekQt
oficial ya instalado con ese tema. No se modifica el programa, y **tu usuario y
contraseña siguen funcionando igual**: inicias sesión dentro de SoulseekQt como
siempre (no hace falta ponerlos en ningún archivo de aquí).

## Archivos

| Archivo | Para qué |
|---|---|
| `dark.qss` | El tema oscuro |
| `SoulseekQt-Dark.bat` | Lanzador para Windows |
| `dark-titlebar.ps1` | Windows: pone oscura la barra de título (la usa el `.bat`) |
| `soulseekqt-dark.sh` | Lanzador para macOS y Linux |

## Uso

1. Instala SoulseekQt desde la web oficial (https://www.slsknet.org) si no lo tienes.
2. Descarga este repo (botón **Code → Download ZIP**) y descomprímelo.
3. Mantén `dark.qss` (y en Windows también `dark-titlebar.ps1`) en la misma carpeta que el lanzador.

**Windows:** doble clic en `SoulseekQt-Dark.bat`. Busca SoulseekQt en
`Program Files`, `Program Files (x86)` y `AppData\Local\Programs`. Si lo tienes
en otro sitio, copia el `.bat` y `dark.qss` a la carpeta de `SoulseekQt.exe`.
Para tenerlo a mano: clic derecho en el `.bat` → *Enviar a → Escritorio (crear acceso directo)*.

**macOS:**
```bash
chmod +x soulseekqt-dark.sh
./soulseekqt-dark.sh
```
(Busca `/Applications/SoulseekQt.app`.)

**Linux (AppImage):**
```bash
chmod +x soulseekqt-dark.sh SoulseekQt*.AppImage
./soulseekqt-dark.sh ~/Descargas/SoulseekQt-xxxx.AppImage
```

Cierra SoulseekQt antes de abrirlo con el lanzador (si ya está abierto en la
bandeja, el tema no se aplica a esa instancia).

## Barra de título (Windows)

La barra de arriba (con el nombre de la ventana y los botones de minimizar/cerrar)
la dibuja Windows, no SoulseekQt, así que el `.qss` no puede cambiarla. El `.bat`
lanza en segundo plano `dark-titlebar.ps1`, que le pide a Windows que la pinte
oscura en todas las ventanas de SoulseekQt y se cierra solo cuando cierras SoulseekQt.
En Windows 11 queda del mismo color que el resto del tema; en Windows 10 queda negra.

Si no cambia, prueba también: **Configuración → Personalización → Colores →
Elegir el modo de aplicación predeterminado: Oscuro**.

## Personalizar

**Tipografía:** el tema usa la primera fuente instalada de esta lista:
`SF Pro` → `Inter` → `Segoe UI Variable` → `Segoe UI`.

- **SF Pro** es de Apple y no se puede incluir aquí: su licencia solo permite
  usarla en dispositivos Apple. En un Mac ya está instalada; en Windows tendrías
  que instalarla tú bajo tu responsabilidad.
- **Inter** (gratis, licencia libre: https://rsms.me/inter/) es casi idéntica a
  SF Pro. Descárgala, abre los `.ttf` → *Instalar*, y el tema la usará sola.

Para cambiar el tamaño, edita `font-size` en el bloque `TIPOGRAFÍA` de `dark.qss`.

**Colores:** la paleta completa está al principio de `dark.qss`. Con *Buscar y
reemplazar* puedes cambiar un color en todo el tema (p. ej. el acento `#0a84ff`).

## Alternativas con modo oscuro nativo

Si alguna parte de SoulseekQt no queda bien oscura, estos clientes de código
abierto usan la misma red y la misma cuenta de Soulseek:

- **Nicotine+** (Windows/macOS/Linux) — Preferencias → Interfaz → *Prefer dark mode*.
- **slskd** — cliente web, oscuro por defecto.
