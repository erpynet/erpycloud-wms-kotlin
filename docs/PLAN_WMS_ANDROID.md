# WMS Android Kotlin — plan de traspaso (17/12/2026)

## Diagnóstico rápido (Tabla)

| Regla | Estado actual | Causa raíz |
| --- | --- | --- |
| Identidad y código de barras | El snapshot local define `PRODUCT_CODBAR` por producto y presentación, con unicidad `(CODBAR, IDCOMPANY)`; `PACK_PRODUCT.p_addUpdate_CodBar` figura en la spec. | Falta confirmar la versión activa y un endpoint REST de alta. |
| Fotografías | El snapshot define `PRODUCT.PATHIMAGE` como ruta de imagen. | No se verificó almacenamiento, formato, límite, autorización ni endpoint de carga. |
| Stock y kárdex | La skill WMS distingue físico, reserva y disponible; `MOVIALMA_CAB/DET` documentan movimientos. | El catálogo ORDS localizado es del POS; `/stock/reconcile` no acredita una consulta operativa de kárdex WMS. |
| Transferencias | La spec local de `PACK_MOVIALMA` contiene `p_transfer_prod_ubi_lote`; la skill documenta `p_Move_Stock`. | Falta contrastar `ALL_SOURCE`, estados, tipos de documento y transacciones en DEV. |
| Cliente Android | No se localizó un módulo Android Kotlin WMS en el alcance revisado; los `.kt` encontrados son del cliente POS Flutter. | Hay que definir proyecto, dispositivos y contratos antes de implementar. |
| Intercambio entre productos | El usuario definió dos movimientos vinculados mediante almacén virtual y costo de ingreso derivado de la salida. | El diccionario local tiene campos candidatos de referencia; no está verificado que la regeneración de costos los respete. |

## Plan de Cambios Propuesto (Tabla numerada)

| Paso | Capa (BD / APEX / UI) | Objeto exacto (Paquete, Tabla, Página, DA) | Qué se va a cambiar exactamente | Prioridad |
| --- | --- | --- | --- | --- |
| 1 | BD | `ALL_SOURCE`, `ALL_TAB_COLUMNS`, `ALL_DEPENDENCIES`, `PACK_PRODUCT`, `PACK_MOVIALMA`, `PACK_STOCKS`, `PACK_APIREST_ERPYCLOUD` | Verificar versión activa en DEV y contratos ORDS desplegados; registrar diferencias frente al snapshot. | P0 |
| 2 | UI | Nuevo módulo Android Kotlin WMS | Iniciar sesión, seleccionar empresa/sucursal/almacén autorizado, buscar producto y escanear con cámara o lector industrial; leer stock físico/reservado/disponible. Preparar caché y cola local para uso sin conexión. | P0 |
| 3 | BD / UI | `PRODUCT_CODBAR`, `PACK_PRODUCT.p_addUpdate_CodBar`, endpoint WMS por definir | Alta de códigos por presentación con validación de duplicados y auditoría; integración móvil. | P1 |
| 4 | BD / UI | `PRODUCT.PATHIMAGE`, almacenamiento y endpoint por definir | Capturar, comprimir, subir y consultar imagen del producto con control de acceso. | P1 |
| 5 | BD / UI | `MOVIALMA_CAB/DET`, `PACK_MOVIALMA`, endpoint WMS por definir | Consulta paginada de kárdex y flujo de transferencia entre almacenes/ubicaciones/lotes, con confirmación e idempotencia. | P2 |
| 6 | BD / UI | `ALMACEN`, `MOVIALMA_CAB/DET`, `PACK_MOVIALMA`, `PACK_COSTEO`, endpoint WMS por definir | Implementar intercambio de producto A por B como salida desde almacén elegido hacia almacén virtual y entrada de B desde virtual hacia almacén/ubicación elegidos; ligar ambos detalles y hacer que regeneración tome el costo de la salida. | P2 |
| 7 | BD / UI | Flujo de recepción, endpoint por verificar | **Sugerencia:** recibir compras escaneando producto, presentación, lote, vencimiento y ubicación; mostrar diferencias frente al documento esperado antes de confirmar. Reduce ingresos equivocados. | P2 |
| 8 | BD / UI | `PACK_DISTRIBUCION` y flujo de picking por verificar | **Sugerencia:** picking guiado por ubicación/lote FEFO, con confirmación por escaneo y registro de faltantes. Reduce errores de despacho. | P2 |
| 9 | BD / UI | `PACK_STOCKS` y objetos de conteo por verificar | **Sugerencia:** conteo cíclico por ubicación, con doble conteo para diferencias y aprobación antes del ajuste. Permite detectar descuadres sin detener todo el almacén. | P2 |
| 10 | BD / UI | `ALMA_UBICA`, `LOTE_SERIE` y reglas de estado por verificar | **Sugerencia:** cuarentena de mercadería dañada/vencida y alertas de próximos vencimientos. Evita que el stock no apto aparezca como disponible para despacho. | P3 |
| 11 | UI | Etiquetas de producto, ubicación y lote; impresión por definir | **Sugerencia:** imprimir o reimprimir etiquetas QR/código de barras desde la app, con identificador estable y confirmación de lectura. Acelera ubicación y conteo. | P3 |
| 12 | BD / UI | Auditoría de operaciones y reportes por definir | **Sugerencia:** historial por usuario, dispositivo, hora, origen, destino y motivo; bandeja de operaciones offline pendientes/rechazadas. Facilita supervisión y resolución de conflictos. | P1 |

**Requisitos confirmados por el usuario:** el aplicativo operará en línea y sin conexión, con cámara y lectores industriales. En el intercambio son productos diferentes de costo igual o cercano; el detalle de salida y el de entrada deben conservar referencia al otro producto y entre sí para auditoría. La entrada siempre toma como base el costo de la salida, incluso tras regenerar costos. Si las cantidades o presentaciones difieren, conservar el valor total de salida y calcular el costo unitario de entrada desde ese valor es una **propuesta pendiente de validación funcional**, no una regla vigente comprobada.

**Regla de sincronización propuesta:** la operación offline queda como intención local pendiente. Al recuperar conexión, el servidor vuelve a validar tenant, permisos, stock, lotes, ubicaciones y fecha; confirma el par de movimientos una sola vez o rechaza todo el intercambio. El identificador de operación evita duplicados ante reintentos. No mostrar stock local como saldo vigente sin indicar su fecha de actualización.

**Diseño de consulta de stock aprobado para el mockup (propuesta UX, 17/12/2026):** dos entradas visibles: (a) ubicación escaneada por código/QR o elegida de lista → productos y lotes de esa ubicación; (b) producto escaneado o buscado → totales físico/reservado/disponible por almacén con detalle de ubicaciones/lotes al expandir. Alcance inicial «Mi sucursal»; opción explícita «Toda la empresa» limitada a almacenes autorizados del mismo tenant. En offline, mostrar fecha del caché y restringir la consulta global si no hay datos vigentes. Referencias comparables: [SAP EWM RF stock query](https://help.sap.com/docs/PRODUCT_ID/3d97bec9bf1649099384bb8167df3cf2/87c9cb53ad377114e10000000a174cb4.html), [Microsoft item inquiry](https://learn.microsoft.com/en-us/dynamics365/supply-chain/warehousing/warehouse-app-item-inquiry), [Microsoft Inventory On-hand](https://learn.microsoft.com/en-us/dynamics365/supply-chain/inventory/inventory-onhand-mobile-app).

**Mockup interactivo:** `changes/wms_android_mockup_20261217/MOCKUP_WMS_ANDROID.html`. Incluye login ficticio, consulta por ubicación/producto, filtro sucursal/empresa, detalle por almacén/ubicación/lote, kárdex, códigos de barras, foto local, transferencia, intercambio, recepción, picking, conteo, cuarentena, etiquetas, auditoría y cola offline. Usa paleta de `GUIA_ESTANDAR_DISENO_Y_COLORES_APEX.md` (`#056ac8`, `#24c575`, `#f4f6f9`, `#182230`). Datos simulados, sin API ni BD. JavaScript pasó `node --check` y prueba de generación de 18 pantallas; la inspección visual con Chrome headless no se completó por bloqueo de permisos del entorno.

## Decisiones pendientes (si existen)

1. ¿El almacén virtual debe tener previamente stock del producto B o el intercambio permite un saldo virtual negativo controlado?
2. Si los costos o cantidades difieren, ¿se conserva exactamente el valor total de la salida en la entrada y se registra alguna diferencia contable por separado?
3. ¿La confirmación de intercambios y otros movimientos requiere aprobación de un supervisor?

## Cierre accionable

La otra IA debe iniciar con un inventario de contratos reales en DEV y un prototipo Android de consulta/escaneo. Antes de escribir el flujo de intercambio debe verificar `ALL_SOURCE`/`ALL_DEPENDENCIES`, el uso real de `IDMOV_DETA_REFE` e `IDPRODU_DEST`, las reglas de almacén virtual y la regeneración de `PACK_COSTEO`. Luego debe entregar código íntegro, pruebas de atomicidad, reintentos offline, trazabilidad y reversión; ningún movimiento aislado puede quedar confirmado si falla su pareja.

### Fuentes y límites

- `C:/Proyectos_IA/skills/erpycloud-knowledge/references/dictionary/tablas/product_codbar.tab`, `product.tab` y specs `pack_product.spc`, `pack_movialma.spc`, `pack_apirest_erpycloud.spc`: **confirmado en fuente local**, no en ambiente activo.
- `C:/Proyectos_IA/skills/erpycloud-proceso-stock-wms/SKILL.md`: reglas de unidades, reservas, FEFO y movimiento.
- `C:/Proyectos_IA/projects/erpycloud-ecosystem-t002/colaboracion-ia/conocimiento/contratos/CATALOGO_ENDPOINTS_ORDS.md`: catálogo documental POS, no inventario completo de ORDS.
- `C:/Proyectos_IA/docs/INDICE_CANONICO.md`: entrada al conocimiento general del ERP; esta memoria no duplica todo el diccionario.
- No se consultó `ALL_SOURCE` ni se hizo llamada a la API en esta sesión. No hubo cambios en BD, APEX o Android.
- El snapshot local de `ALMACEN.TIPOALMA` documenta `4=Virtual`. `MOVIALMA_DET` define `IDPRODU_DEST`, `IDPRESEN_DEST`, `IDMOV_DETA_REFE` y campos de costo; son candidatos para el intercambio, no prueba de su semántica desplegada. `MOVIALMA_CAB` contiene campos de referencia documental. El tratamiento de estos campos en `PACK_COSTEO` sigue pendiente de verificación activa.
- El documento `PROCESO_INVENTARIO_WMS.md` de la copia colaborativa describe DML directo a `STOCK` para un flujo POS. Eso no autoriza reutilizarlo para el WMS: la ruta de mutación debe contrastarse con el package activo y la skill de preservación.

---

## Referencia técnica consolidada (fuentes locales — pendiente de verificar en `ALL_SOURCE` DEV)

### 1. Diccionario de datos WMS (almacenes internos, físicos, virtuales, ubicaciones, lotes y movimientos)

| Dominio | Tabla | Campos y reglas clave (snapshot local `.tab`) |
| --- | --- | --- |
| Almacenes | `ALMACEN` | PK `IDALMA`; `IDCOMPANY`, `IDEMPRESA`, `IDSUCU_DEFA`, `CODALMACEN`, `NOMBRE`, `TIPOALMA` (`1=Interno, 2=Externo, 3=Externo Receptor, 4=Virtual`), `FLAGVTA`, `DOCVTA_AUTO`, `ORDEN`, `CODAGRUPA`, `VOLUMEN_TOTAL`, `PESO_TOTAL`, `ESTADO` (`0=Eliminado, 1=Activo, 2=Inactivo`). |
| Almacén–Sucursal | `ALMA_SUC` | PK `IDKEY`; `IDALMA`, `IDSUCU`, `IDALMA_GROUP` (agrupamiento de stock), `ORDER_PRIO` (prioridad de descarga), `ESTADO`. |
| Ubicaciones físicas | `ALMA_UBICA` | PK `IDUBICA`, UK `(CODUBICA, IDEMPRESA)`; `IDALMA`, `IDSUCU`, `TIPOUBI` (`0=Zona, 1=Interno, 2=Virtual, 3=Transito, 4=Proveedor, 5=Cliente, 6=Produccion, 7=Mermas`), `POSX_PASILLO`, `POSY_ESTANTE`, `POSZ_ALTURA`, `POS_COLUMNA`, `ORDENMOV`, `TIPOCONTENEDOR` (`1=Palet, 2=Cesta`), `ESTADO_OCU`/`SITUACION` (`0=Vacio, 1=Ocupado, 2=Por Liberar, 9=Cuarentena`), `VOLUMEN_MAX`, `PESO_MAX`. |
| Grupos de ubicación | `UBICA_GRUPO` | PK `IDGRUPO`; `TIPOGRUPO` (`1=Zona, 2=Seccion, 3=Rack`), `IDPADRE`, `IDALMA`, dimensiones y capacidad. |
| Productos y códigos | `PRODUCT`, `PRODUCT_CODBAR` | `PRODUCT`: PK `IDPRODU`, `CODPROD`, `PATHIMAGE` (`VARCHAR2(500)`), `FLAG_PESABLE`. `PRODUCT_CODBAR`: PK `IDCODBAR`, UK `(CODBAR, IDCOMPANY)`, `IDPRODU`, `IDPRESEN`, `ESTADO`. |
| Lotes y series | `LOTE_SERIE` | PK `IDLOTE`, UK `(NOMBRE, IDPRODU, IDEMPRESA)`; `FECHA_VENCI` (FEFO), `FECHA_FABRICA`, `REFERENCIA`, `ESTADO`. |
| Stock | `STOCK` | UK `(IDPRODU, IDALMA, IDUBICA, IDLOTE, IDCOMPANY, IDEMPRESA)`; `STK_FISICO`, `STK_RESERVA`, `STK_PICKING`, `STK_INVENTA`, `STK_DIFE_INV`, `FECHA_INVEN`, `FECHA_VENCI`, `STK_PESO`, `STK_PESO_PICK`. |
| Tipos de movimiento | `DOCMOVIALMA` | PK `IDTIPODOCMOV`; `TIPOMOV` (`1=Entrada, 2=Salida, 3=Transferencia Interna`), `CODSUNAT`, `FLAGTRASLADOPROD` (`1=Traslado de productos distintos / cambio de código / transferencia de lotes`), `FLAG_RECALCOSTO`, `TIPOGUIA`, `LISTADOCVTA_REF`. |
| Movimientos | `MOVIALMA_CAB`, `MOVIALMA_DET` | `CAB`: `IDMOVI`, `IDTIPODOCMOV`, `NRODOC`, `TIPOMOV` (`1/2/3`), `IDALMAORI`, `IDALMADEST`, `IDNROPED`, `IDNRO_OC`, `NROPICKING`, `SITU` (`1=Registrado, 2=Facturado, 3=Despachado, 9=Bloqueado`), `ESTADO`. `DET`: `IDMOV_DETA`, `CANTIDAD` (unidad mínima kárdex ≠ `CANTIDAD_REAL` presentación), `UNDPRE`, `IDALMAORI`/`IDALMADEST`/`IDALMAMOV`, `IDUBIORI`/`IDUBIDES`/`IDUBICAMOV`, `IDLOTE_ORI`/`IDLOTE_DEST`/`IDLOTE_MOV`, `IDPRODU_DEST`, `IDPRESEN_DEST`, `IDMOV_DETA_REFE`, `COSTOPROM`, `COSTOPROM_UNICO`, `COSTOPROM_ORI`, `VALORTOTAL`. |
| Picking e inventario | `PICKING_CAB/DET`, `INVFISI_CAB/DET` | `PICKING_CAB/DET`: `IDKEYCAB`, `IDPICKING`, `SITUACION` (`1=Sin Confirmar, 2=Confirmado`), `CANTIDAD` vs `CANTIDAD_REAL`, `PESO` vs `PESO_REAL`. `INVFISI_CAB/DET`: `IDINV_KEY`, `IDTERMINAL`, `IDUBICA`, `IDLOTE`, `IDUPRE_MASTER`, `STK_MASTER`, `IDUPRE_FRAC_M`, `STK_FRACCION`, `CANTIDAD` (unidad mínima). |

### 2. Paquetes PL/SQL y APIs locales de referencia

- **`PACK_ALMACEN`**: `p_List_Alma_json`, `p_addUpdate_Almacen`, `p_Delete_Almacen`, `p_addUpdate_Alma_Suc`, `f_descripcion_Ubica`, `f_Cod_Ubica`, `f_return_ubi_prod_defa`.
- **`PACK_STOCKS`**: `f_Stock_Fisico`, `f_Stock_Actual`, `f_stock_disponible` (`p_scope`: `'ALMA' | 'GROUP' | 'SUCU' | 'ALL'`), `f_stock_util` (`p_modo`: `'FISICO' | 'DISPONIBLE' | 'RESERVA'`, `p_retorna_minima`: `0/1`, `f_ajusta_fraccion` `'E'/'M'/'C'/'T'`), `P_Comprometer_Stock`, `p_Compromete_stock_pedido`, `P_Resta_Comprometer_Stock`, `p_Restore_reserva_Ped_Anu`, `p_caduca_pedidos_reserva`.
- **`PACK_MOVIALMA`**: flujo por buffers temporales (`p_SaveTMP_Entrada_Stock`, `p_SaveTMP_Descarga_Stock`, `p_Load_Tmp_Ubi`, `p_Insert_TMP_Deta_Ubi`) → `p_addUpdate_MoviAlma_Cab` / `p_addUpdate_MoviAlma_Det` → `p_Move_Stock` (anti-deadlock ordenado por almacén/ubicación/lote/producto/detalle); además `p_GeneGuia_ped` (FEFO) y `p_transfer_prod_ubi_lote`.
- **`PACK_DISTRIBUCION`**: `p_Genera_Picking_Transporte`, `p_Load_Ped_Confirm_picking`, `p_update_Cant_Peso_real_PED`, `p_Confirm_picking` (`nStaErr := -1` si hay diferencias no ajustadas; permanece en `PEDIDO_CAB.SITUACION = 4`).
- **`PACK_PRODUCT`**: `p_addUpdate_CodBar`, `p_Load_CodBar_tmp`, `p_Crear_CodBar_Load`, `p_delete_CodBar`, `p_update_path_img`, `f_find_codprod`, `f_find_Idprod`, `p_Dat_produc_empre_Inv`.
- **`PACK_COSTEO`**: promedio ponderado continuo en `COSTODIARIO`, `p_graba_costeo_movialma`, `p_Regenera_costos`, `p_recalcula_costos`.
- **`PACK_APIREST_ERPYCLOUD`**: `p_get_sucursales`, `p_validate_login_sucu`, `p_sync_productos`, `p_sync_presentaciones`, `p_sync_stock`, `p_sync_almacenes`, `p_sync_alma_suc`, `p_sync_codbar`, `p_stock_reconcile`.

### 3. Reglas sagradas de negocio WMS y páginas APEX relacionadas

- **Unidades:** `MOVIALMA_DET.CANTIDAD` = unidades mínimas (`CANTIDAD_REAL * NVL(UNDPRE, 1)`); prohibido igualar `CANTIDAD = CANTIDAD_REAL` o reemplazar prorrateos de costeo.
- **Stock disponible:** `Stock Físico - Stock Reserva`. `STK_PICKING` forma parte de `STK_RESERVA` (prohibida la doble deducción).
- **FEFO y prioridad:** `ALMA_SUC.ORDER_PRIO` → `ALMACEN.ORDEN` / `CODALMACEN` → `LOTE_SERIE.FECHA_VENCI ASC NULLS LAST` → `ALMA_UBICA.ORDENMOV` / `CODUBICA`.
- **Zero Direct DML:** toda mutación de almacén/stock debe pasar por paquetes autorizados (`PACK_*`), respetando `idcompany`, `idempresa`, `idsucu` y cierres de `PERIODOS`.
- **Páginas APEX de referencia (`dict_paginas_apex_f100.md`):** `101008` (Productos), `101013`/`101014` (Tipos de operación almacén), `101019` (Numeración), `101032`/`101033` (Entradas/Salidas), `101040`/`101041` (Almacenes y Ubicaciones), `101132`/`101133`/`101134` (Picking y Confirmación).
