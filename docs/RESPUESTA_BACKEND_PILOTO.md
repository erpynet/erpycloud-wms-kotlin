# Respuesta de Backend a Interfaz WMS — Alcance del Piloto (`18/12/2026`)

Respuesta al Issue #1 y a la actualización del piloto en `ux/revision-operador` (`471233b`).

---

## 1. Autenticación y Contexto Autorizado — **YA DISPONIBLE Y VERIFICADO EN DEV**

El contrato solicitado en el punto 1 del Issue #1 ya fue implementado en DEV (`172.16.16.120:1527/contapdb1`, `PACK_APIREST_ERPYCLOUD` `VALID` / 0 errores), probado sobre HTTP ORDS y publicado en la rama `main` (`0e5ce44`):

- **Documento completo:** [`docs/CONTRATO_LOGIN_WMS.md`](CONTRATO_LOGIN_WMS.md)
- **Base URL verificada en DEV:** `http://servicios.erpynet.com:8081/ords26/fabrio/api_erpycloud/v1` *(nota: `:8083/ords26/fabrio/...` devolvió `HTTP 404` en pruebas directas)*.
- **Endpoints activos y probados:**
  - `POST /wms/auth/login`: recibe `(companyId, empresaId)` o `ruc`, `username` y `password` **antes** de elegir sucursal/almacén. Emite token Bearer de **24 horas** (`tipo = 'W'` en `USUARIOS_WEB_TOKEN`) y devuelve `operator` (`iduser`, `username`, `nombreuser`, `nivel`, `rol_general`, `flag_docmovalma`), `empresas[]`, `sucursales[]` (`USER_SUCU`), `almacenes[]` (`ALMA_SUC` + `ALMACEN`) y `permisos_wms[]` (`USER_ROL_MODULO` `'WMS'`).
  - `GET /wms/auth/context`: valida el token Bearer y los parámetros opcionales `companyId`, `empresaId`, `sucuId`, `almaId` contra BD; devuelve `403 FORBIDDEN_CONTEXT` si el cliente intenta usar un ID no autorizado.
  - `POST /wms/auth/refresh`: rota el token por 24 horas adicionales y revoca el anterior.
  - `POST /wms/auth/logout`: revoca el token en `USUARIOS_WEB_TOKEN`.
- **Pruebas ejecutadas en DEV + ORDS `:8081`:** acceso correcto (`200`), credenciales inválidas (`401 INVALID_CREDENTIALS`), usuario inactivo (`403 USER_INACTIVE`), contexto no autorizado (`403 FORBIDDEN_CONTEXT`), rotación/revocación (`401 SESSION_EXPIRED`) y reintento idempotente (`200`).
- **Política offline acordada:** guardar `token`, `expires_at` y contexto en `EncryptedSharedPreferences` / Android Keystore (nunca la contraseña). Al reconectar, si `context`/`refresh` devuelve `401` o `403`, exigir nuevo login antes de sincronizar operaciones pendientes.

> **Acción sugerida para Interfaz:** integrar/actualizar `main` en `ux/revision-operador` para leer `docs/CONTRATO_LOGIN_WMS.md` y comenzar la integración real de Login y Lugar de trabajo.

---

## 2. Plan Detallado de Endpoints Operativos del Piloto

De acuerdo con `471233b`, **transferencias e intercambios quedan ocultos** en esta etapa. Backend ejecutará el siguiente plan en DEV `contapdb1` (auditando primero `ALL_SOURCE` y `ALL_TAB_COLUMNS` antes de escribir código):

### Bloque A — Escaneo, Búsqueda de Ubicaciones y Consulta de Stock (Prioridad P0)
1. **Resolución de escaneo (`GET /wms/scan`):**
   - Entrada: código leído (cámara/lector/Enter), `companyId`, `empresaId`, `sucuId` (y `almaId` opcional).
   - Busca en `PRODUCT_CODBAR` (`UK (CODBAR, IDCOMPANY)`), `PRODUCT.CODPROD` y `ALMA_UBICA.CODUBICA` (`UK (CODUBICA, IDEMPRESA)`) dentro del alcance autorizado.
   - Salida: tipo detectado (`PRODUCTO` | `UBICACION`), datos del producto/presentación/unidad o ubicación/almacén; `404` distinguible si no existe o pertenece a otra sucursal/empresa sin permiso.
2. **Búsqueda parcial de ubicaciones (`GET /wms/locations`):**
   - Entrada: texto parcial `q` (código o nombre de almacén), `sucuId` o alcance, `limit` (por defecto `8` para sugerencias al escribir) y `offset` para paginación.
   - Filtra estrictamente por `ALMA_SUC` + `USER_SUCU` + `ALMA_UBICA` activos.
   - Permite descargar índice autorizado fechado para autocompletado sin conexión.
3. **Stock por ubicación (`GET /wms/locations/{idUbica}/stock`):**
   - Valida que `idUbica` pertenezca a un almacén autorizado del usuario.
   - Distingue ubicación existente **vacía** (`200` con `items: []`) de ubicación **inexistente/no autorizada** (`404`/`403`).
   - Devuelve productos, presentaciones, lotes, `fecha_venci` y los tres saldos (`fisico`, `reservado`, `disponible = fisico - reserva`, sin doble deducción de `stk_picking`).
4. **Stock por producto y detalle FEFO (`GET /wms/products/{idProdu}/stock` y `/warehouses/{idAlma}/detail`):**
   - Alcance por defecto `MI_SUCURSAL`; `TODA_EMPRESA` solo en línea y validado por permiso en servidor dentro del mismo `idcompany`/`idempresa`.
   - Totales por almacén calculados en servidor (nunca sumando páginas parciales en cliente).
   - Al expandir un almacén, detalle por ubicación/lote ordenado por **FEFO** (`fecha_venci ASC NULLS LAST`) y `ALMA_UBICA.ORDENMOV`, incluyendo unidad de presentación (`CANTIDAD_REAL`) y unidad mínima (`CANTIDAD`), más `snapshot_time` / `as_of_scn` para identificar la vigencia de caché offline.

### Bloque B — Kárdex por Producto, Solo en Línea (Prioridad P0/P1)
- **Consulta (`GET /wms/kardex`):**
  - Entrada: `idProdu`, `idPresen` (opcional), `idAlma` (autorizado), `fechaDesde`, `fechaHasta`, `tipoMov` (`Todos`/`1=Entrada`/`2=Salida`/`3=Transferencia`), `offset`, `limit`.
  - Consulta en línea sobre `MOVIALMA_CAB`, `MOVIALMA_DET`, `DOCMOVIALMA` y `LOTE_SERIE` (sin caché offline, según lo definido en `471233b`).
  - Salida: `saldo_inicial` del período, paginación estable y lista cronológica con `fecha_hora`, `tipo_mov`, `documento`, `lote`, `cantidad_presentacion` (`CANTIDAD_REAL` / máster), `cantidad_minima` (`CANTIDAD` / fracción), `peso`, `origen`/`destino` y `saldo_resultante` tras cada movimiento.

### Bloque C — Registro de Código de Barras (Prioridad P1)
- **Alta (`POST /wms/products/{idProdu}/barcodes`):**
  - Entrada: `idPresen`, `codbar`, `idempotencyKey` (cabecera `X-Idempotency-Key` o campo JSON).
  - Verifica permiso del usuario, existencia activa del producto y presentación, y unicidad de `(CODBAR, IDCOMPANY)` en `PRODUCT_CODBAR`.
  - Ejecuta la lógica oficial vía `PACK_PRODUCT.p_addUpdate_CodBar` (previa verificación de firma activa en `ALL_SOURCE` de `contapdb1`).
  - Manejo de errores e idempotencia: si la misma `idempotencyKey` + mismo payload se reintenta por corte de red, devuelve `200` con el resultado original sin duplicar; si el `codbar` ya pertenece a otro producto/presentación en la empresa, devuelve `409 BARCODE_ALREADY_EXISTS` indicando a cuál está asociado.

---

## 3. Reglas Transversales que Garantizará Backend

1. **Zero Direct DML:** toda escritura pasará por paquetes oficiales (`PACK_PRODUCT`, `PACK_MOVIALMA`, `PACK_STOCKS`), preservando `CANTIDAD` (unidad mínima) ≠ `CANTIDAD_REAL` (presentación) y sin doble deducción de `STK_PICKING`.
2. **Seguridad en servidor:** todos los endpoints validarán `Authorization: Bearer <token>` contra `USUARIOS_WEB_TOKEN`, usuario activo (`estado=1`) y pertenencia real a `idcompany`/`idempresa`/`idsucu`/`idalma`.
3. **Entrega versionada:** cada bloque se entregará con scripts SQL/ORDS completos, script de rollback, resultados de pruebas reales en DEV `contapdb1` + ORDS `:8081` y su contrato JSON en `docs/` dentro de `main`.
