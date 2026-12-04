# Nextcom Remote Controlador

El encabezado utiliza el SVG oficial blanco de NextDesk e identifica a la empresa con «Desarrollado por Nextcom de Costa Rica». La edición 1.1.1 corrige únicamente esta presentación; conserva la configuración y el acceso de la versión 1.1.0.

Edición independiente para Windows x64. Se abre sin entrar a NextDesk ni crear un caso. Ingresá el ID de nueve dígitos del equipo remoto y pulsá Conectar. La autenticación o autorización se realiza en el equipo remoto, con los controles normales del cliente receptor.

Reutiliza el motor nativo de RustDesk y el servidor y la llave pública de Nextcom ya configurados. Incluye equipos recientes y favoritos locales. No requiere una cuenta de NextDesk y no crea casos, actividades, tiempos ni facturación en NextDesk. La configuración de acceso desatendido se hace expresamente en cada receptor; el controlador no la habilita a distancia ni altera otros equipos.

El controlador es solo de salida: no registra este equipo para recibir conexiones. La identidad de configuración es `NextcomRemoteController`; la extracción portable utiliza `nextcom-remote-controller`, separada del cliente receptor. No modifica el protocolo `rustdesk://` usado por NextDesk. No incluye inicio de sesión en la nube, libreta corporativa ni instalación de servicio.

Versión actual: **1.1.1**, independiente del cliente receptor **1.7.0**. Para compilar: ejecutar `Build NextDesk Remote for Windows` con `edition=controller` o `edition=client`. Se genera `NextcomRemoteController-1.1.1-x86_64.exe` portable; no se genera MSI de controlador.

El receptor incorpora «Configurar acceso desatendido» en su portada. En Seguridad, desbloqueá los ajustes cuando corresponda y habilitá el acceso con contraseña permanente. El guardado de la contraseña debe ser confirmado por el servicio nativo antes de cambiar la aprobación a contraseña. Al desactivarlo vuelve a exigir aceptación local. No se modifica automáticamente ningún equipo instalado. El receptor debe permanecer en ejecución; para recibir conexiones después de reiniciar sin iniciar manualmente la app, instalá el receptor y su servicio mediante el procedimiento normal de Windows.

En el controlador, conectate una vez con esa contraseña, marcá «Recordar contraseña» y agregá el equipo a Favoritos. Cambiar la contraseña en el receptor invalida la recordada. La guía ocupa el espacio superior junto al ID; en ventanas pequeñas se abre en un cuadro aparte para conservar el espacio de la lista de equipos.

Los recientes y favoritos se conservan en el perfil local de Windows. No son un registro centralizado de auditoría ni una medición fiable de duración. Las credenciales no se envían a NextDesk. No se agregan cuentas ni servicios en este repositorio para esta edición.

La versión de producto 1.0.0 mantiene el protocolo del motor 1.6.4 al anunciarse al servidor y al equipo remoto. Esto evita que los clientes instalados activen modos de pantalla o teclado de versiones antiguas por confundir ambas numeraciones.

El motor y el código correspondiente se distribuyen bajo AGPL-3.0, conservando avisos y `LICENCE`. Fuente: https://github.com/nascazar/nextdesk-remote-client . La firma de código depende de un certificado configurado; esta compilación no añade una certificación de editor.
