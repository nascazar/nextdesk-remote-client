# Nextcom Remote Controlador

Edición independiente para Windows x64. Se abre sin entrar a NextDesk ni crear un caso. Ingresá el ID de nueve dígitos del equipo remoto y pulsá Conectar. La autenticación o autorización se realiza en el equipo remoto, con los controles normales del cliente receptor.

Reutiliza el motor nativo de RustDesk y el servidor y la llave pública de Nextcom ya configurados. Incluye equipos recientes y favoritos locales. No requiere una cuenta de NextDesk y no crea casos, actividades, tiempos ni facturación en NextDesk. No constituye un acceso desatendido ni evita la autorización del equipo remoto.

El controlador es solo de salida: no registra este equipo para recibir conexiones. La identidad de configuración es `NextcomRemoteController`; la extracción portable utiliza `nextcom-remote-controller`, separada del cliente receptor. No modifica el protocolo `rustdesk://` usado por NextDesk. No incluye inicio de sesión en la nube, libreta corporativa ni instalación de servicio.

Versión inicial: **1.0.0**, producto nuevo independiente del cliente receptor **1.6.4**. Para compilar: ejecutar `Build NextDesk Remote for Windows` con `edition=controller`. El flujo predeterminado continúa siendo `edition=client` y conserva su versión y descarga. Se genera `NextcomRemoteController-1.0.0-x86_64.exe` portable; no se genera MSI de controlador.

Los recientes y favoritos se conservan en el perfil local de Windows. No son un registro centralizado de auditoría ni una medición fiable de duración. Las credenciales no se envían a NextDesk. No se agregan cuentas ni servicios en este repositorio para esta edición.

La versión de producto 1.0.0 mantiene el protocolo del motor 1.6.4 al anunciarse al servidor y al equipo remoto. Esto evita que los clientes instalados activen modos de pantalla o teclado de versiones antiguas por confundir ambas numeraciones.

El motor y el código correspondiente se distribuyen bajo AGPL-3.0, conservando avisos y `LICENCE`. Fuente: https://github.com/nascazar/nextdesk-remote-client . La firma de código depende de un certificado configurado; esta compilación no añade una certificación de editor.
