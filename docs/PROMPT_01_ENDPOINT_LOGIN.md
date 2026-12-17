# Prompt 1 — IA de backend: autenticación existente de ERPyCloud para WMS Android

**Coordinación obligatoria:** trabaja en este repositorio con `docs/COORDINACION_IA.md`; publica hallazgos y preguntas en el issue compartido, versiona `docs/CONTRATO_AUTENTICACION.md` y solicita revisión de la IA de interfaz en tu pull request.

Actúa como responsable del API REST de ERPyCloud. Tu primer encargo se limita al **inicio de sesión y contexto autorizado** de la futura app WMS Android en Kotlin. Debes entregar a la IA de interfaz un contrato comprobado y utilizable. Los demás endpoints se definirán después de revisar la interfaz y sus tareas.

## Contexto y fuentes obligatorias

- Lee `AGENTS.md`, `README.md`, `docs/COORDINACION_IA.md`, `docs/PLAN_WMS_ANDROID.md` y, si tienes acceso al workspace ERP, `C:\Proyectos_IA\docs\INDICE_CANONICO.md` y las skills `erpycloud-knowledge`, `erpycloud-proceso-stock-wms` y la skill técnica del backend afectado. Si no tienes acceso a esas fuentes o a DEV, registra el bloqueo; no inventes contratos.
- El snapshot local `skills/erpycloud-knowledge/references/dictionary/packages/pack_apirest_erpycloud.spc` contiene `p_get_sucursales` y `p_validate_login_sucu`. Esto **no demuestra** que exista un handler REST activo ni define su ruta, respuesta, token o permisos. Verifica la versión desplegada antes de escribir código.
- El catálogo `projects/erpycloud-ecosystem-t002/colaboracion-ia/conocimiento/contratos/CATALOGO_ENDPOINTS_ORDS.md` es parcial y orientado al POS. No lo tomes como inventario exhaustivo del API WMS.
- Solo `172.16.16.120:1527/contapdb1` es BD de desarrollo. En cualquier otra conexión, únicamente `SELECT`. Nunca guardes claves, tokens, certificados ni cadenas con credenciales en archivos o reportes. APEX se modifica solo desde App Builder Web.

## Trabajo solicitado

1. Localiza el flujo estándar de login que usa hoy ERPyCloud: servicio/handler, método y ruta, autenticación, selección de empresa y sucursal, permisos de almacén, vigencia y renovación/cierre de sesión. Busca primero en código y contratos actuales; contrasta en DEV con metadatos ORDS, `ALL_SOURCE`, `ALL_ARGUMENTS` y diccionario cuando corresponda. Distingue evidencia activa de documentación histórica.
2. Reutiliza el contrato existente si cubre WMS. Si faltan datos de contexto o permisos, define y desarrolla en DEV la **mínima ampliación necesaria**, preservando íntegra la lógica funcional actual. No inventes nombres de tablas, columnas, rutas o signatures. Si un dato crítico no se puede comprobar, detente en ese punto y comunica exactamente qué falta.
3. El servidor debe determinar y validar empresa/tenant, sucursales y almacenes autorizados. La app no debe poder ampliar su alcance cambiando IDs enviados por el cliente. Documenta cómo se elige el contexto inicial y cómo se cambia dentro de lo permitido.
4. Define el comportamiento del login en línea y de la reapertura **sin conexión**: qué sesión previamente validada puede usarse, cómo se almacena de manera segura en Android, cuándo caduca y qué ocurre con una sesión revocada o vencida al reconectar. No almacenes contraseñas en claro ni permitas un primer login offline sin validación previa. Si la política existente no resuelve un caso, preséntalo como decisión funcional.
5. Documenta para la IA de interfaz, con datos ficticios: solicitud y respuesta reales, códigos HTTP, errores simples para el operador, token/cabeceras si existen, sucursales y almacenes permitidos, capacidades/roles, expiración, cierre y renovación si existen. Señala explícitamente cualquier campo o endpoint **pendiente de implementación**.
6. Verifica en DEV los casos: acceso correcto, credenciales inválidas, usuario inactivo, sucursal o almacén no autorizado, sesión vencida/revocada y reintento de red. Evita registrar credenciales y tokens en logs o capturas. Si cambias código, entrega archivos completos, pruebas, impacto y rollback.

## Entrega obligatoria a la IA de interfaz

- Tabla `Función | Método y ruta verificados | Entrada | Salida | Estado: existente/nuevo/pendiente | Evidencia`.
- Secuencia sencilla de login → contexto → inicio de WMS, con estados de carga, error y offline.
- Contrato JSON completo con ejemplos ficticios y nombres reales verificados; no uses rutas de ejemplo como si fueran productivas.
- Reglas exactas para mostrar el nombre del operador, empresa, sucursal, almacén y permisos, sin exponer datos sensibles.
- Lista breve de bloqueos verificables. **No implementes todavía stock, kárdex, códigos de barras, fotos ni movimientos**: la IA de interfaz primero revisará el mockup y devolverá una matriz de necesidades de API por pantalla.
