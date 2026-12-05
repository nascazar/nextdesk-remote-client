# Preparación para SignPath

## Cambios implementados en la candidata

- Receptor 1.8.0 y controlador 1.2.0 en prereleases `signpath-rc`, sin sustituir las versiones estables.
- Aviso de privacidad en la primera apertura, habilitación explícita persistente y opción de deshabilitar conexiones.
- Comprobación nativa de la elección para registro del receptor, pruebas NAT/rendezvous, nuevos clientes por ID, servidor directo y sincronización de infraestructura. El cambio reinicia el mediador. No elimina contraseñas ni favoritos.
- El acceso desatendido conserva la validación de contraseña permanente y el retorno a aprobación local al desactivarlo.
- Paquete sin Amyuni, impresión remota ni Sciter. Inventario SHA-256 y políticas dentro del payload.
- Metadatos de producto y empresa corregidos; se mantienen atribuciones upstream.
- Actualización automática y descubrimiento LAN desactivados. Descargas manuales desde GitHub.
- Política pública de firma, roles y privacidad.

## Verificaciones externas pendientes

Existe una [aclaración concreta de licencias](LICENSE-CLARIFICATIONS.md) pendiente para tres dependencias del motor. Las compilaciones correctas y los hashes verificados no cierran esa cuestión.

- Aprobación de SignPath, reputación del proyecto y elegibilidad de la bifurcación.
- MFA de GitHub y SignPath, alta de organización/proyecto y aprobador de cada firma.
- Configuración de procedencia de GitHub Actions y restricciones de nombre/versión de cada PE en SignPath.
- Revisión de licencias de todas las dependencias efectivamente compiladas. Los hashes no validan licencias.
- Confirmación operativa de la política de registros y atención de solicitudes; validar el aviso de instalación antes de publicar MSI.
- Conexión en dos equipos autorizados, con contraseña y sin aceptación local, y persistencia tras reiniciar el receptor instalado. No se configura ningún equipo del cliente sin instrucción concreta.

## Integración de firma prevista

Seguir la [integración oficial GitHub](https://docs.signpath.io/trusted-build-systems/github): compilar en runners de GitHub, subir un artefacto inmutable y pasar su ID a la acción oficial de SignPath. Configurar aprobación **manual** en SignPath. Un `workflow_dispatch` o entorno GitHub sin revisores no reemplaza esa aprobación.

No se incluye credencial, organización ficticia o flujo de firma habilitado. Esta candidata no utiliza el antiguo servicio de firma del repositorio. Tras aceptación, añadir la acción oficial fijada a un commit revisado, solicitar firma solo de binarios propios, esperar aprobación humana y verificar la firma antes de publicar la versión estable.
