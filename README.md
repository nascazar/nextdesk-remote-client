# NextDesk Remote

Asistencia remota para Windows desarrollada por Nextcom de Costa Rica S.A., basada en una bifurcación pública de RustDesk (AGPL-3.0).

- **Receptor:** ID para recibir asistencia; aceptación local por defecto.
- **Controlador independiente:** conecta por ID, conserva recientes y favoritos; no requiere crear un caso.
- **Acceso desatendido:** opción explícita con contraseña permanente en el receptor.

## Descargas y estado de firma

[Versiones publicadas](https://github.com/nascazar/nextdesk-remote-client/releases). Las versiones `signpath-rc` son candidatas de evaluación, **sin firma ni aprobación de SignPath Foundation**. No reemplazan automáticamente la versión estable.

**Estado de evaluación: [aclaraciones de licencia pendientes](docs/LICENSE-CLARIFICATIONS.md). Las candidatas se mantienen en borrador hasta resolverlas.**

**[Code signing policy](docs/CODE-SIGNING.md)** · [Privacidad](docs/PRIVACY.md) · [Componentes y licencias](docs/THIRD-PARTY.md) · [Preparación para SignPath](docs/SIGNPATH-READINESS.md)

La candidata requiere habilitar conexiones tras mostrar la política de privacidad. Excluye controladores opcionales de pantalla virtual e impresión remota y desactiva descubrimiento LAN y actualización automática. Conserva conexión por ID y acceso desatendido explícito. Se distribuye inicialmente portable; MSI pendiente de validar su aviso durante la instalación.

## Código fuente y compilación

Interfaz Flutter y motor Rust. `.github/workflows/nextdesk-build.yml` compila las ediciones client y controller, publica artefactos vinculados al commit e inventario SHA-256. Las versiones y carpetas de datos del controlador y receptor son independientes.

Esta bifurcación parte de la línea firmada RustDesk 1.4.9. Se conservan [AGPL-3.0](LICENCE), avisos de copyright y [documentación upstream](README-UPSTREAM.md). La compilación candidata no equivale a aceptación de SignPath.
