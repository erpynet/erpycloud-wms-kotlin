# Coordinación entre IA de interfaz y backend

## Roles y orden

| Momento | IA backend | IA interfaz | Entrega compartida |
| --- | --- | --- | --- |
| 1. Arranque | Verifica el login estándar y el contexto autorizado en DEV. | Revisa el mockup actual sin asumir rutas REST. | Contrato de autenticación con evidencia y estados de error. |
| 2. Diseño | Responde dudas sobre capacidades existentes, sin crear endpoints operativos prematuramente. | Prueba usabilidad, simplifica navegación y presenta mockup revisado. | Mockup, mapa de pantallas y matriz de necesidades de API. |
| 3. Contratos | Contrasta cada necesidad con objetos y rutas activas; propone solo lo faltante. | Revisa los campos, permisos y estados de cada contrato. | Contratos versionados y ejemplos ficticios. |
| 4. Implementación | Desarrolla y prueba API en DEV. | Desarrolla Android Kotlin e integra por etapas. | Pull requests separados, revisados por la otra IA. |

## Cómo conversan

1. Crear un issue de GitHub llamado **Coordinación WMS — contratos y decisiones**. Cada IA publica allí una actualización breve cuando cambia un contrato o surge un bloqueo: `fecha | tema | evidencia | propuesta | impacto en la otra IA | decisión requerida`.
2. Las dudas concretas se formulan en ese issue mencionando el archivo y la pantalla/acción afectada. La otra IA responde allí y actualiza el contrato versionado en el repositorio. Una conversación aislada no sustituye el contrato escrito.
3. Usar pull requests separados para `prototype/` y Android, y para backend/API. La otra IA revisa los cambios de interfaz de contrato antes de integrar. No editar simultáneamente el mismo archivo sin coordinarlo en el issue.
4. En cada PR: objetivo, archivos, evidencia de la versión activa del ERP, prueba ejecutada, efecto offline, permisos/tenant, riesgo y rollback. Datos de ejemplo siempre ficticios.
5. Marcar cada dato como **Verificado en DEV**, **Documentado localmente** o **Pendiente**. La spec local no demuestra una ruta desplegada. No convertir un campo pendiente en contrato confirmado.

## Archivos de traspaso

| Archivo | Dueño inicial | Contenido esperado |
| --- | --- | --- |
| `docs/CONTRATO_AUTENTICACION.md` | Backend | Rutas reales, ejemplos, contexto, permisos, sesión y errores. |
| `docs/AUDITORIA_UX.md` | Interfaz | Problemas de comprensión observados y cambios aplicados al mockup. |
| `docs/MATRIZ_API_POR_PANTALLA.md` | Interfaz | Datos y acciones requeridos por pantalla, filtros, estados y offline. |
| `docs/CONTRATOS_API_WMS.md` | Backend | Contratos operativos verificados y aprobados por ambas IA. |

## Reglas que ambas IA deben preservar

- Solo `172.16.16.120:1527/contapdb1` es BD de desarrollo; toda otra BD admite únicamente `SELECT`. No subir secretos ni credenciales.
- Verificar `ALL_SOURCE`, firmas, permisos y handlers activos antes de implementar. No inventar nombres de rutas, tablas o columnas.
- Respetar `CANTIDAD` frente a `CANTIDAD_REAL`, reservas, FEFO, permisos de empresa/sucursal/almacén y la lógica existente de stock/costeo.
- Una operación offline es pendiente hasta confirmación del servidor. Reintentos idempotentes; en intercambio, los dos movimientos vinculados se confirman o rechazan juntos.
- Cualquier cambio APEX se prepara para App Builder Web; no usar importación o validación APEX por CLI.
