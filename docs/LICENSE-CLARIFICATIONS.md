# Aclaraciones de licencia pendientes

La candidata compila y supera las comprobaciones técnicas de empaquetado. **Todavía no se declara elegible para SignPath.** La revisión encontró estas dependencias externas sin una declaración de licencia explícita localizada para los snapshots utilizados:

| Componente | Revisión | Evidencia pendiente |
|---|---|---|
| `rustdesk/hbb_common` | `7e1c392c62d39c364127307cd408421dd5f8cfb0` | Licencia aplicable al módulo, protocolos, contribuciones y contenido histórico. |
| `rustdesk-org/hwcodec` | `778df1f99597722473b29443bac22ae6c23946fe` | Licencia del snapshot de la biblioteca de códecs. |
| `rustdesk-org/impersonate-system` | `2f429010a5a10b1fe5eceb553c6672fd53d20167` | Licencia del snapshot y de su contenido heredado. |

La ausencia de esos archivos o campos de metadatos **no demuestra que no exista autorización en otro lugar**. Falta evidencia autorizada para afirmar que la licencia AGPL del repositorio principal cubre esos repositorios y revisiones, o identificar las licencias y avisos adicionales correspondientes. La licencia principal del fork no sustituye esa aclaración.

La [consulta pública sobre hbb_common](https://github.com/rustdesk/rustdesk/discussions/15801) y la [pregunta sobre hwcodec](https://github.com/rustdesk-org/hwcodec/issues/10) documentan la misma duda. En la revisión del 5 de diciembre de 2026 no se localizó una respuesta de mantenedor autorizado en esas conversaciones.

Debe obtenerse una declaración del titular o mantenedor autorizado que identifique la licencia, el alcance histórico y las exclusiones, preferiblemente mediante un commit de licencia o referencia inmutable. No se deben rellenar esos campos asignando por cuenta propia una licencia a código ajeno.

`hbb_common` sostiene la configuración y el protocolo usados para conectar por ID. Reemplazar módulos centrales exige validar compatibilidad, autenticación e instalación. Esta candidata conserva esas funciones mientras se solicita la aclaración. El inventario de Cargo también incluye módulos locales cubiertos por la licencia principal y puede incluir paquetes de plataformas no distribuidas; un campo vacío de ese inventario no es por sí solo una conclusión jurídica.

Las publicaciones de evaluación se mantienen en borrador mientras se resuelve esta revisión, MFA, configuración de SignPath y aprobación del proyecto. La solicitud preparada debe describir estas cuestiones como pendientes, no como requisitos ya cumplidos.
