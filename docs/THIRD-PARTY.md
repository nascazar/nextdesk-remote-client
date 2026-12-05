# Componentes y licencias de la candidata

NextDesk Remote es una bifurcación de [RustDesk](https://github.com/rustdesk/rustdesk), basada en la línea 1.4.9 (`6c578292e8ebbbec708b76986ba8c4bc7c509747`). Se conservan los avisos de copyright upstream. Las modificaciones Nextcom se publican bajo la misma [AGPL-3.0](../LICENCE), sin ofrecer esta candidata bajo una licencia comercial alternativa.

La interfaz usa Flutter y dependencias Dart; el motor usa dependencias Rust y bibliotecas nativas de audio, captura, códecs y cifrado. Las referencias exactas están en `Cargo.lock`, `flutter/pubspec.lock`, `vcpkg.json`, submódulos y scripts de compilación. Deben revisarse sus licencias para la configuración realmente compilada; este documento no declara una auditoría de licencias completa.

## Exclusiones deliberadas

- Amyuni `usbmmidd_v2`: no se incluye; no se acreditó una licencia OSI y fuente correspondiente.
- Controlador de impresión remota y `printer_driver_adapter.dll`: no se incluyen mientras no se acredite su procedencia y licencia.
- El plugin opcional `flutter_gpu_texture_renderer` no tiene una licencia acreditada (su archivo LICENSE contiene un texto provisional); se excluye junto con VRAM. Se conserva el renderizador `texture_rgba_renderer`, con licencia Apache-2.0. La compatibilidad por ID y la autenticación no cambian; puede variar el rendimiento gráfico.
- Sciter: no se incluye; esta edición utiliza Flutter.

Estas exclusiones no eliminan la conexión por ID ni la autenticación por contraseña permanente. La candidata no debe utilizarse para impresión remota ni depender de una pantalla virtual sintética para equipos sin monitor. Los controladores instalados anteriormente no se eliminan automáticamente ni se presentan como parte de la candidata.

Las bibliotecas de sistema Microsoft que el empaquetador necesite deben conservar la firma original. No se deben firmar con la identidad del proyecto. El inventario del paquete registra cada archivo y SHA-256 para comprobar la presencia de dependencias y evitar inclusiones accidentales; no constituye una declaración de que todos sus archivos sean de autoría Nextcom.
