<div align="center">

<a href="https://tybre.md/es"><img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/icon.png" width="96" height="96" alt="Tybre.md" /></a>

# Tybre.md

### Proyectos, documentos, terminal y tus compañeros de IA, en una sola ventana.

macOS y Windows. Gratis para uso personal.

[Sitio web](https://tybre.md/es) · [Descargar](#instalación) · [App móvil](https://tybre.md/es/mobile) · [Blog](https://tybre.md/es/blog) · [Para empresas](https://tybre.md/es/enterprise)

[![descargar](https://img.shields.io/github/v/release/Hyunki6040/tybre-md-releases?label=descargar&color=4A7FBF)](https://github.com/Hyunki6040/tybre-md-releases/releases/latest)
[![plataforma](https://img.shields.io/badge/plataforma-macOS%20%7C%20Windows-555)](#instalación)
[![licencia](https://img.shields.io/badge/licencia-uso%20personal-555)](./LICENSE)

[English](./README.md) · [한국어](./README.ko.md) · **Español** · [中文](./README.zh.md)

<br />

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/document-es.png" alt="Un documento Markdown en el centro, los archivos del proyecto a la izquierda y una terminal con Claude Code a la derecha" width="880" />

<sub>Son capturas de la beta 0.2.14 con proyectos de ejemplo.</sub>

</div>

## Qué puedes hacer

- **Escribir en Markdown**: Ves el formato mientras escribes, y las marcas de Markdown aparecen donde está el cursor. Los archivos siguen siendo `.md` normales, en la carpeta que ya tienes.
- **Terminal en la misma ventana**: Ejecuta Claude Code, Codex, git o lo que quieras junto al documento. Cada proyecto tiene sus propias terminales. Si una no está a la vista y pasa una hora en silencio, se detiene; con un clic vuelves a la misma carpeta y conversación.
- **Pasarle trabajo a la IA**: Selecciona un párrafo, añade una nota y envíalo. La IA pregunta antes de editar un archivo, salvo que elijas otra cosa.
- **Ver quién te espera**: Las solicitudes de aprobación, los informes terminados y los chats sin leer de todos los proyectos se reúnen en una fila, arriba en Inicio.
- **Enlaces y grafo**: Los `[[enlaces]]`, los enlaces entrantes y el grafo de notas vienen incluidos.
- **Carpetas como tablas**: Añade fecha, estado o valoración a tus documentos y mira la carpeta como una tabla.
- **Todo donde lo dejaste**: Al volver a abrir la app, regresan tus proyectos y pestañas. Con `Ctrl+1` a `Ctrl+9` cambias de proyecto.

## La IA pregunta, tú decides

La tarea que espera tu respuesta lleva la etiqueta "Te necesita". Puedes leer el documento al lado antes de permitir el cambio.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/approval-es.png" alt="Una tarea de IA pide permiso para editar el plan de lanzamiento, con el documento abierto al lado" width="880" />

## Mira cómo se conectan tus notas

Cada documento es un punto y cada enlace, una línea. Marca otros proyectos en la lista para verlos juntos.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/graph-es.png" alt="Grafo de notas enlazadas en un proyecto" width="880" />

## Instalación

### macOS

Abre Terminal y pega:

```bash
curl -fsSL https://tybre.md/install.sh | bash
```

Funciona en Apple Silicon e Intel.

### Windows

En PowerShell:

```powershell
irm https://tybre.md/install.ps1 | iex
```

En el símbolo del sistema:

```batch
curl -fsSL https://tybre.md/install.cmd -o install.cmd && install.cmd && del install.cmd
```

Instala la versión de 64 bits en tu cuenta. No requiere permisos de administrador.

### O descarga un archivo

Todas las versiones están en la página de [Releases](https://github.com/Hyunki6040/tybre-md-releases/releases).

| Ordenador | Archivo |
| --- | --- |
| macOS, Apple Silicon | `Tybre.md_*_aarch64.dmg` |
| macOS, Intel | `Tybre.md_*_x64.dmg` |
| Windows, 64 bits | `Tybre.md_*_x64-setup.exe` |

## En tu móvil

Responde a las solicitudes de aprobación y abre los archivos y terminales de tu ordenador desde el móvil. La app móvil funciona a través de Tybre en tu ordenador.

- **Android**: [descarga el APK](https://github.com/Hyunki6040/tybre-md-releases/releases/download/mobile/Tybre.apk). No está en Google Play.
- **iPhone**: lo instala por cable Tybre desde un Mac o un ordenador con Linux.

[Guía paso a paso](https://tybre.md/es/mobile)

## Actualizaciones

Tybre busca una versión nueva al abrirse y la instala. Si sale una mientras trabajas, pulsa "Actualizar ahora" en el aviso. Para probar antes las novedades, cambia el canal de actualización a Beta en Ajustes.

## Tus archivos y la IA

Los documentos se guardan en tu ordenador. La sincronización, el uso compartido y la conexión con el móvil solo empiezan cuando tú los activas. Lo que le pasas a la IA se envía a la empresa de IA que elegiste. Las herramientas de IA como Claude y Codex son programas aparte, hechos por sus propias empresas.

## Licencia

Gratis para uso personal y no comercial. Tybre.md no es de código abierto: este repositorio contiene los archivos de cada versión y los instaladores. Para usarlo en el trabajo, mira [Tybre para empresas](https://tybre.md/es/enterprise). Las condiciones completas están en [LICENSE](./LICENSE).

Hecho en Corea por Intense Lab. [tybre.md](https://tybre.md/es)
