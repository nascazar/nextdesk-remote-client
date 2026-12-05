# Política de privacidad — NextDesk Remote

Edición candidata del 5 de diciembre de 2026. Responsable del desarrollo y operación del servicio preconfigurado: Nextcom de Costa Rica S.A. Esta política cubre el receptor NextDesk Remote y su controlador independiente. No presupone aprobación de SignPath.

## Elección del operador

La candidata muestra el aviso antes de ofrecer conexiones y requiere **Aceptar y habilitar conexiones**. La elección se conserva localmente; no se activa automáticamente el acceso desatendido. Se puede revisar y retirar desde **Privacidad y conexiones**. El rechazo bloquea el registro del receptor y nuevas conexiones por ID. Finalice también las sesiones salientes que ya estén abiertas. No se borran favoritos ni contraseñas al retirar esta elección.

## Red y datos tratados

El servicio preconfigurado de identificación y retransmisión de Nextcom utiliza `164.68.96.241`. Al habilitar las conexiones, el receptor registra su disponibilidad y mantiene comunicaciones periódicas aunque no exista una sesión de asistencia. El servicio puede tratar ID del equipo, IP, claves públicas, versión y metadatos técnicos de conexión. Se intenta conexión directa; cuando no es posible se utiliza retransmisión. El controlador contacta los servicios para establecer las conexiones solicitadas por ID.

Durante una sesión se transmiten pantalla y entradas de control, y pueden transmitirse audio, portapapeles y archivos según los permisos habilitados. El técnico y el operador deben limitar estos permisos a lo necesario. El registro del ID no autoriza por sí solo el acceso al escritorio.

Los equipos recientes, favoritos, opciones de conexión y credenciales recordadas se almacenan en la configuración local. El programa y la infraestructura pueden conservar registros técnicos. **No se ofrece una garantía de ausencia de registros, anonimato ni un plazo de borrado aún no verificado.** En la configuración del servidor revisada el 5 de diciembre de 2026 no existe un plazo automático de borrado: los registros técnicos pueden permanecer hasta su limpieza administrativa o retirada del contenedor o almacenamiento correspondiente. La configuración local permanece hasta que el operador la elimine. Una solicitud de revisión o eliminación debe dirigirse a info@nextcomcr.com, canal de contacto publicado en https://nextcomcr.com/contacto/. No se promete eliminación de copias de seguridad ni un plazo de respuesta no acordado.

La candidata desactiva el descubrimiento LAN y la actualización automática del receptor. Las actualizaciones se descargan expresamente desde GitHub; al abrir sus páginas se aplica también la [política de privacidad de GitHub](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement). El motor deriva de [RustDesk](https://github.com/rustdesk/rustdesk); esta distribución utiliza la infraestructura Nextcom, no debe confundirse con su servicio público.

## Acceso desatendido y cambios en Windows

Por defecto, el receptor requiere aceptación local. El acceso desatendido exige habilitarlo expresamente y establecer una contraseña permanente en el receptor. Permite conectarse sin aceptación local y debe configurarse únicamente con autorización del propietario del equipo. La opción de instalar el servicio solicita elevación y permite disponibilidad tras reinicios; modifica el inicio y el registro del servicio en Windows. El controlador es exclusivamente de conexiones salientes y no instala el servicio receptor.

Para revocar el acceso desatendido, desactive la opción en Seguridad; puede cambiar o eliminar la contraseña permanente. Para detener nuevas conexiones, retire la habilitación en Privacidad y conexiones. Para retirar el servicio instalado use Aplicaciones de Windows; el ejecutable portable puede eliminarse una vez cerrado. La desinstalación del programa no debe asumirse como borrado de todo historial local: la carpeta de configuración y los archivos descargados deben revisarse por separado.

## Estado de revisión

Esta es una candidata de evaluación, no una versión estable aprobada por SignPath Foundation. El código fuente y los cambios son públicos bajo AGPL-3.0. Consulte [Code signing policy](CODE-SIGNING.md) para las comprobaciones pendientes y [componentes](THIRD-PARTY.md) para las exclusiones del paquete.
