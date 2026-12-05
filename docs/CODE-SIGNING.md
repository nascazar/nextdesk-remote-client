# Code signing policy

NextDesk Remote es una bifurcación pública de RustDesk mantenida por Nextcom de Costa Rica S.A., con licencia AGPL-3.0. La candidata conserva conexión por ID y acceso desatendido explícito.

**Estado: solicitud en preparación; candidata sin firma. No hay aprobación ni certificado de SignPath Foundation.** La aceptación depende de su evaluación, incluyendo la reputación verificable del proyecto.

## Responsabilidades

- Autor y mantenedor del repositorio: [nascazar](https://github.com/nascazar), José David Montoya Badilla.
- Revisión del código y scripts de compilación: responsabilidad del mantenedor; los cambios de colaboradores requieren revisión antes de incorporarse. No se declara una revisión independiente que no se haya realizado.
- Aprobador de firma propuesto: el mantenedor. Debe quedar registrado en SignPath y aprobar manualmente cada solicitud. Ser autor de una compilación no constituye aprobación de firma.
- Cada miembro con acceso debe habilitar MFA en GitHub y SignPath. La verificación de estas configuraciones está pendiente; no se infiere de la existencia de una cuenta.

## Artefactos y procedencia

La candidata se compila desde el código público y submódulos fijados, mediante `.github/workflows/nextdesk-build.yml`. Los artefactos se vinculan al commit y ejecución de GitHub Actions. Se adjuntan inventario SHA-256, licencia y políticas en el paquete. La compilación rechaza los componentes opcionales excluidos.

Solo deben solicitarse firmas para binarios propios construidos desde este repositorio. Las DLL del motor y de terceros se incluyen con sus licencias; las firmas del proveedor de bibliotecas de sistema se conservan. No se debe solicitar a SignPath que firme binarios ajenos como si fueran propios.

El producto y versión de cada archivo propio deben coincidir con la edición de la compilación. El receptor y el controlador tienen series de versiones independientes. Las reglas de metadatos y la procedencia deben configurarse y verificarse en SignPath antes de habilitar solicitudes.

## Antes de habilitar la firma

1. Completar la revisión de licencias y procedencia de todas las dependencias y binarios; el inventario de archivos no sustituye una auditoría de licencias.
2. Verificar MFA y registrar los roles de autor, revisor y aprobador.
3. Revisar los cambios respecto de la versión firmada de upstream RustDesk 1.4.9 y la evidencia de procedencia conservada en el expediente.
4. Resolver las precisiones operativas pendientes de la [política de privacidad](PRIVACY.md), y validar la experiencia de instalación antes de distribuir MSI.
5. Obtener aceptación del proyecto y configurar la integración GitHub/SignPath, restricciones de archivos y aprobación humana para cada firma. No usar un flujo que apruebe automáticamente.
6. Verificar las firmas descargadas, sello de tiempo, hashes y procedencia antes de promover una versión estable.

Una vez aceptado y efectivamente habilitado el servicio, la atribución requerida será: “Free code signing provided by SignPath.io, certificate by SignPath Foundation”, con enlaces a [SignPath.io](https://signpath.io/) y [SignPath Foundation](https://signpath.org/). Actualmente esta frase describe una atribución futura, no un servicio concedido.
