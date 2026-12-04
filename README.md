# SoulseekQt — Dark Mode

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
| `soulseekqt-dark.sh` | Lanzador para macOS y Linux |

## Uso

1. Instala SoulseekQt desde la web oficial (https://www.slsknet.org) si no lo tienes.
2. Descarga este repo (botón **Code → Download ZIP**) y descomprímelo.
3. Mantén `dark.qss` en la misma carpeta que el lanzador.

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

## Personalizar

Edita los colores en `dark.qss` (por ejemplo `#3d6fb4` es el azul de selección,
`#1e1f22` el fondo) y vuelve a lanzar.

## Alternativas con modo oscuro nativo

Si alguna parte de SoulseekQt no queda bien oscura, estos clientes de código
abierto usan la misma red y la misma cuenta de Soulseek:

- **Nicotine+** (Windows/macOS/Linux) — Preferencias → Interfaz → *Prefer dark mode*.
- **slskd** — cliente web, oscuro por defecto.
