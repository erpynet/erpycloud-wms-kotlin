# Contrato Verificado de Login, Sesión y Contexto Autorizado — WMS Android Kotlin

**Base URL verificada (DEV `contapdb1`):** `http://servicios.erpynet.com:8081/ords26/fabrio/api_erpycloud/v1`  
*(Nota: `http://servicios.erpynet.com:8083/ords26/fabrio/...` devolvió HTTP 404 en pruebas del 18/12/2026; si la app configura `:8083` en pantalla de ajustes, verificar el proxy NGINX o apuntar a `:8081/ords26/fabrio/api_erpycloud/v1`).*

---

## 1. Matriz de Endpoints Verificados

| Función | Método y ruta verificados | Entrada | Salida | Estado | Evidencia |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Login WMS + Token 24h + Contexto | `POST /wms/auth/login` | JSON: `(companyId, empresaId) o ruc`, `username`, `password` | `200` con `token` (24h), `expires_at`, `operator`, `empresas[]`, `sucursales[]`, `almacenes[]`, `permisos_wms[]` | **Nuevo** (implementado en DEV) | `PACK_APIREST_ERPYCLOUD.p_wms_login`, `USER_ORDS_HANDLERS`, pruebas T1/T2/T3A |
| Validar sesión y contexto autorizado | `GET /wms/auth/context` | Header `Authorization: Bearer <token>`; Query opcional: `companyId`, `empresaId`, `sucuId`, `almaId` | `200` con `operator`, `empresas[]`, `sucursales[]`, `almacenes[]`, `permisos_wms[]`; `403` si ID no autorizado | **Nuevo** (implementado en DEV) | `PACK_APIREST_ERPYCLOUD.p_wms_contexto`, pruebas T1B/T3B/T4/T6 |
| Renovar token (rotación 24h) | `POST /wms/auth/refresh` | Header `Authorization: Bearer <token>` | `200` con nuevo `token`, `expires_in_seconds: 86400`, `expires_at` (revoca el anterior) | **Nuevo** (implementado en DEV) | `PACK_APIREST_ERPYCLOUD.p_wms_refresh`, pruebas T5A/T5B |
| Cerrar sesión (revocar token) | `POST /wms/auth/logout` | Header `Authorization: Bearer <token>` | `200` `{ status: 1, code: "OK" }`; `401` si ya no existe | **Nuevo** (implementado en DEV) | `PACK_APIREST_ERPYCLOUD.p_wms_logout`, pruebas T5C/T5D |
| Login servicio existente (referencia) | `POST /auth/login_servicio` | JSON: `companyId`, `empresaId`, `pUser`, `pPass` | `200` con `token` (24h), sin sucursales/almacenes/permisos | **Existente** (preservado) | `PACK_APIREST_ERPYCLOUD.p_login_servicio_api` |
| Bootstrap POS existente (referencia) | `POST /pos/bootstrap` | Params: `ruc`, `username`, `password` | `200` con `empresas`, `sucursales`, `cajas` (sin token ni almacenes) | **Existente** (preservado) | `PACK_APIREST_ERPYCLOUD.p_pos_bootstrap` |
| Endpoints operativos WMS (stock, kárdex, códigos, fotos, movimientos) | — | — | — | **Pendiente** | Esperando matriz de necesidades de la IA de interfaz |

---

## 2. Ejemplos Completos de Solicitud y Respuesta (Datos Ficticios)

### A. `POST /wms/auth/login`

**Solicitud (por `companyId`/`empresaId` como en la configuración del app, o enviando `ruc`):**
```json
{
  "companyId": 7,
  "empresaId": 7,
  "username": "OPERADOR_DEMO",
  "password": "ClaveDemoFicticia#1"
}
```

**Respuesta `200 OK`:**
```json
{
  "status": 1,
  "code": "OK",
  "message": "Inicio de sesion WMS exitoso.",
  "token": "ficticio_9f8e7d6c5b4a3210fedcba9876543210",
  "token_type": "Bearer",
  "expires_in_seconds": 86400,
  "expires_at": "2026-12-19T00:35:00",
  "operator": {
    "iduser": 999,
    "username": "OPERADOR_DEMO",
    "nombreuser": "CARLOS PEREZ DEMO",
    "idpersonal": 125,
    "nivel": 2,
    "rol_general": "OPERADOR",
    "flag_docmovalma": 1
  },
  "empresas": [
    {
      "idcompany": 7,
      "idempresa": 7,
      "ruc": "20999999991",
      "razonsocial": "EMPRESA DEMO S.A.C.",
      "direccion": "AV. DEMO 123 - LIMA",
      "idsucu_defa": 4
    }
  ],
  "sucursales": [
    {
      "idcompany": 7,
      "idempresa": 7,
      "idsucu": 4,
      "nombresuc": "SEDE PRINCIPAL DEMO",
      "idalma_defa": 15
    }
  ],
  "almacenes": [
    {
      "idcompany": 7,
      "idempresa": 7,
      "idsucu": 4,
      "idalma": 15,
      "codalmacen": "ALM01",
      "nombre": "ALMACEN CENTRAL DEMO",
      "tipoalma": 1,
      "tipoalma_desc": "INTERNO",
      "flagvta": 1,
      "idalma_group": 15,
      "order_prio": 1
    }
  ],
  "permisos_wms": [
    {
      "idempresa": 7,
      "idsucu": 4,
      "codmodulo": "WMS",
      "rol": "OPERADOR_ALMACEN",
      "flag_aprobar": 0,
      "flag_cerrar": 0,
      "flag_revertir": 0,
      "monto_max_aprobacion": null
    }
  ]
}
```

### B. `GET /wms/auth/context?companyId=7&empresaId=7&sucuId=4&almaId=15`

**Cabecera:** `Authorization: Bearer ficticio_9f8e7d6c5b4a3210fedcba9876543210`  
**Respuesta `200 OK`:** mismo bloque `operator`, `empresas`, `sucursales`, `almacenes`, `permisos_wms` + `expires_at`.

### C. `POST /wms/auth/refresh` y `POST /wms/auth/logout`

- **`POST /wms/auth/refresh`** (`Authorization: Bearer <token>`) → `200 OK`:
```json
{
  "status": 1,
  "code": "OK",
  "message": "Sesion renovada por 24 horas.",
  "token": "ficticio_nuevo_token_rotado_24h",
  "token_type": "Bearer",
  "expires_in_seconds": 86400,
  "expires_at": "2026-12-20T00:35:00"
}
```
- **`POST /wms/auth/logout`** (`Authorization: Bearer <token>`) → `200 OK`:
```json
{
  "status": 1,
  "code": "OK",
  "message": "Sesion cerrada correctamente."
}
```

### D. Códigos de Error Estándar

| HTTP | `code` | `message` | Acción recomendada en la UI |
| :--- | :--- | :--- | :--- |
| `400` | `INVALID_PAYLOAD` | Debe enviar (companyId y empresaId, o ruc), username y password. | Validar campos vacíos antes de enviar. |
| `401` | `INVALID_CREDENTIALS` | Usuario o contrasena incorrectos. | Mostrar mensaje claro y permitir reintentar. |
| `401` | `UNAUTHORIZED` / `SESSION_EXPIRED` | Sesion invalida o expirada. Inicia sesion nuevamente. | Limpiar token local y pedir nuevo login (bloquear sync offline hasta re-autenticar). |
| `403` | `USER_INACTIVE` / `USER_EXPIRED` | El usuario se encuentra inactivo o bloqueado / vigencia expirada. | Cerrar sesión local y mostrar contacto con supervisor/TI. |
| `403` | `FORBIDDEN_CONTEXT` | No tienes permiso para operar en la empresa/sucursal/almacen solicitado. | Recargar contexto con `GET /wms/auth/context` y restablecer selección válida. |
| `404` | `COMPANY_NOT_FOUND` | La empresa indicada no existe o esta inactiva. | Revisar `companyId`/`empresaId` o RUC en Configuración. |
| `500` | `INTERNAL_ERROR` | Error interno en login/contexto WMS. | Permitir reintento manual. |

---

## 3. Flujo `login → selección de contexto → inicio del WMS` y Modo Offline

1. **Primer ingreso (requiere red obligatoriamente):**
   - Pantalla de Configuración guarda URL base, `companyId` y `empresaId` (ej. `7` y `7`).
   - Operador ingresa `username` y `password` → `POST /wms/auth/login` (estado *Cargando*).
   - Si falla por red/timeout: mostrar *"Sin conexión con el servidor. Se requiere conexión para el primer inicio de sesión."* (nunca permitir primer login offline).
   - Al recibir `200 OK`: guardar `token`, `expires_at`, `operator` y el contexto autorizado en almacenamiento cifrado (**Android Keystore / EncryptedSharedPreferences**). **Nunca guardar la contraseña en claro ni encriptada localmente.**
2. **Selección de contexto:**
   - Si hay 1 empresa, 1 sucursal y 1 almacén: preseleccionar automáticamente y entrar al inicio WMS.
   - Si hay más de uno: mostrar selector filtrado exclusivamente por `empresas[]`, `sucursales[]` y `almacenes[]` recibidos del servidor; confirmar con `GET /wms/auth/context?companyId=...&empresaId=...&sucuId=...&almaId=...` cuando haya red.
3. **Reapertura sin conexión (sesión previa válida):**
   - Leer `token` y contexto desde `EncryptedSharedPreferences` (opcionalmente protegido con PIN/biometría del dispositivo).
   - Si `now < expires_at`: permitir entrada en modo **Sin conexión** mostrando indicador visible *"Sin conexión — usando contexto guardado"*.
   - Al recuperar conexión: llamar `GET /wms/auth/context` (o `POST /wms/auth/refresh` si está próximo a vencer). Si responde `401 SESSION_EXPIRED` o `403 USER_INACTIVE`, **exigir nuevo login antes de sincronizar operaciones pendientes** (conservando la cola local pendiente sin perderla).

---

## 4. Reglas de Visualización y Permisos en la App

- **Operador:** mostrar `operator.nombreuser` (fallback `operator.username`) y `operator.rol_general`.
- **Contexto siempre visible:** `empresa.razonsocial` / `sucursal.nombresuc` / `almacen.nombre` (`codalmacen`, `tipoalma_desc`). El cliente no puede enviar IDs fuera de esas listas; el servidor siempre revalida contra `USUARIOS_WEB_TOKEN`, `USER_SUCU`, `ALMA_SUC` y `USER_EMPRESA`.
- **Permisos WMS:** evaluar `permisos_wms[]` filtrado por `idempresa` e `idsucu` activos (`rol`, `flag_aprobar=1`, `flag_cerrar=1`, `flag_revertir=1`, `monto_max_aprobacion`). Si `permisos_wms[]` está vacío (usuario sin fila explícita en `USER_ROL_MODULO`), aplicar capacidad operativa básica según `operator.rol_general` y respetar `operator.flag_docmovalma=1` cuando el backend restrinja documentos/almacenes.

---

## 5. Resultados de Pruebas Reales en DEV (`contapdb1` + ORDS `:8081`)

Ejecutadas el `18/12/2026` contra `http://servicios.erpynet.com:8081/ords26/fabrio/api_erpycloud/v1` y `172.16.16.120:1527/contapdb1` con usuario temporal de prueba (`iduser=99991`, eliminado al finalizar):

| Caso probado | Resultado HTTP y JSON observado | Estado |
| :--- | :--- | :--- |
| 1. Acceso correcto (`POST /wms/auth/login` + `GET /wms/auth/context`) | `200 OK` (`status=1, code=OK`), 1 empresa, 1 sucursal, 14 almacenes, 1 permiso WMS | **APROBADO** |
| 2. Credenciales inválidas (`POST /wms/auth/login` clave incorrecta) | `401 Unauthorized` (`code=INVALID_CREDENTIALS`) | **APROBADO** |
| 3. Usuario inactivo (`estado=2` en login y con token previo) | `403 Forbidden` (`code=USER_INACTIVE`) en ambos | **APROBADO** |
| 4. Contexto no autorizado (`sucuId=99999`, `almaId=99999`, `companyId=999`) | `403 Forbidden` (`code=FORBIDDEN_CONTEXT`) en los 3 casos | **APROBADO** |
| 5. Sesión vencida/revocada (`refresh` rota token; token viejo; `logout` + reuso) | `refresh` → `200 OK` (`rotated=True`); token viejo → `401 SESSION_EXPIRED`; `logout` → `200 OK`; reuso → `401 SESSION_EXPIRED` | **APROBADO** |
| 6. Reintento de red (`GET /wms/auth/context` repetido) | `200 OK` idempotente en llamadas consecutivas | **APROBADO** |
