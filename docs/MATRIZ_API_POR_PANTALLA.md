# Necesidades de interfaz para backend · 18/12/2026

**Evidencia.** Backend verificó autenticación y contexto en DEV según [contrato de login](CONTRATO_LOGIN_WMS.md). La [propuesta del piloto](RESPUESTA_BACKEND_PILOTO.md) cubre A (escaneo, ubicaciones y stock), B (kárdex en línea) y C (códigos por presentación). Los tres bloques esperan contratos y pruebas en DEV. Transferencias e intercambios quedan para otra etapa.

**Común a todas las filas.** Autorizar en servidor por identidad, tenant, empresa, sucursal, almacenes y acción, incluso por ID y en páginas sucesivas. Devolver sesión vencida, permiso denegado y fallos recuperables distinguibles. Aislar caché por usuario y alcance, con fecha, zona horaria, cobertura y vigencia. Distinguir sin copia de saldo cero. Paginación estable con indicador de continuación donde se indica lista. Los totales nunca deben depender de las páginas descargadas. Lecturas repetibles sin efectos ni clave de escritura.

## Acceso y consultas

| Pantalla y acción | Entrada → respuesta necesaria | Filtro y permiso | Paginación | Error específico | Offline | Endpoint |
|---|---|---|---|---|---|---|
| Iniciar sesión | companyId y empresaId o ruc, username y password → token Bearer 24 h, expires_at, operator y contexto | Antes de elegir sucursal | No | 401 INVALID_CREDENTIALS, 403 USER_INACTIVE, 404 COMPANY_NOT_FOUND | Primer acceso con red. Cifrar sesión y contexto. Nunca guardar clave | POST /wms/auth/login verificado en DEV |
| Lugar de trabajo | Bearer y companyId, empresaId, sucuId, almaId → operator, empresas, sucursales, almacenes, permisos_wms | Filtrar por empresa y sucursal autorizadas | Listas | 403 FORBIDDEN_CONTEXT exige selección válida | Reabrir con sesión vigente y contexto guardado. Revalidar al reconectar | GET /wms/auth/context verificado en DEV |
| Renovar y salir | Bearer → rotación 24 h o revocación | Sesión activa | No | 401 SESSION_EXPIRED o usuario inactivo exige nuevo acceso | Conservar cola y bloquear sincronización hasta revalidar. Evitar renovar dos veces el mismo token | POST /wms/auth/refresh y POST /wms/auth/logout verificados en DEV |
| Escanear y buscar | Código completo, QR o texto → tipo, coincidencias, producto, presentación, unidad, ubicación y almacén | Alcance activo y etiquetas vigentes | Lista por texto | Desconocido, ambiguo o ilegible | Índice autorizado fechado | Pendiente |
| Ubicación | Almacén, ubicación por ID o código → productos, presentación, lotes, vencimientos y tres saldos con unidad | Ubicaciones permitidas, incluir vacías | Lista de ubicaciones y detalle | Vacía frente a inexistente | Copia por ubicación | Pendiente |
| Stock por producto | Producto, presentación, alcance → sucursal, almacén, físico, reservado, disponible, unidad y fecha | Mi sucursal inicial. Global solo con permiso en la misma empresa y tenant | Lista de almacenes | Sin existencia o alcance denegado | Muestra solo sucursal con copia | Pendiente |
| Expandir almacén | Producto y almacén → ubicación, lote, estado, vencimiento, saldos y unidad | Solo almacén permitido | Detalle por almacén | Datos cambiaron entre consultas | Misma versión o avisar desfase | Pendiente |
| Preparar movimiento | Origen, producto y presentación → ubicaciones, lotes elegibles, prioridad FEFO, destinos y restricciones | Salida y entrada autorizadas | Listas | Lote no apto o destino inválido | Solo preparar, revalidar al enviar | Pendiente |
| Ficha y fotos | Producto → presentaciones, códigos, estado y fotos autorizadas | Lectura de catálogo | Lista | Imagen ausente | Miniatura según permiso | Pendiente |
| Kárdex | Producto, presentación, período, almacén y tipo → saldo inicial, fecha y hora, documento, sentido, máster, fracción, peso, lote, origen, destino y saldo por movimiento | Historial autorizado | Cronológica estable con offset y limit | Rango inválido o sin eventos | Solo en línea. Sin caché, retirar datos al perder red | Bloque B pendiente |
| Tareas | Tipo, asignación y documento → líneas, presentación, cantidades pertinentes, ubicación y lote sugerido | Por tarea, ocultar esperado en conteo ciego | Cabeceras y líneas | Reasignada o cerrada | Versión descargada | Pendiente |
| Bandeja y auditoría | Identificador de operación, fecha, usuario → estado, motivo, actor, dispositivo, hora, referencias y resultado de ambas partes | Propias o auditoría autorizada | Historial, resultado individual sin página | Resultado desconocido o rechazo definitivo | Conservar pendiente si no hay respuesta | Pendiente |

## Mutaciones y efectos

Sin paginación para acciones individuales. Propuesta pendiente de contrato para todas las escrituras remotas: identificador estable por intención, reintento con la misma clave y mismo contenido, respuesta recuperable sin duplicar efectos. Rechazar la reutilización con contenido distinto. Revalidar permisos, fecha, lotes, reservas y concurrencia al sincronizar. Guardar borrador es local y no afecta existencias.

| Acción | Entrada → resultado | Permiso y filtro | Error | Offline y deduplicación | Endpoint |
|---|---|---|---|---|---|
| Registrar código | Producto, presentación, código → asociación y estado | Editar catálogo | Código ya asignado en ámbito de empresa | Propuesta local, clave por asociación y unicidad en servidor | Pendiente |
| Cargar foto | Producto, archivo, formato y tamaño → referencia y versión | Editar imagen | Formato, peso o carga incompleta | Cola protegida, clave por carga | Pendiente |
| Transferir | Producto, presentación, cantidad ingresada, almacenes, ubicaciones y lotes de ambos lados, motivo → documento y estado | Autorizar ambos extremos | Saldo, reserva, lote, cierre o conflicto | Una intención por transferencia | Pendiente |
| Intercambiar | A y B distintos, presentaciones, cantidades independientes, ubicaciones, almacenes y lotes → estado conjunto y referencias cruzadas | Ambos extremos y autorización de intercambio | Rechazo íntegro si falla cualquier parte | Una clave para el par, nunca dos envíos del móvil | Pendiente |
| Recepción | Documento, línea, producto, lote, vencimiento, presentación, cantidad y destino → diferencias y estado | Recibir documento abierto | Exceso o discrepancia | Clave por recepción, revalidar documento | Pendiente |
| Preparación de pedido | Orden, línea, ubicación, lote, cantidad, presentación, faltante → estado | Orden asignada y FEFO | Reserva o sugerencia cambió | Clave por captura confirmada | Pendiente |
| Conteo | Tarea, ronda, ubicación, producto, presentación, lote y cantidad → recepción y revisión | Contador asignado | Ronda cerrada | Clave por conteo, sin ajuste automático | Pendiente |
| Cuarentena | Producto, lote, ubicación, presentación, cantidad y motivo → estado y referencia | Aislar mercancía | Estado incompatible | Clave por aislamiento, sin cambiar disponibilidad local | Pendiente |
| Etiquetas | Objeto, formato, impresora y copias → trabajo y estado si existe servicio | Imprimir o reimprimir | Impresora sin respuesta | Consultar resultado antes de repetir, clave por trabajo | Pendiente de definir si requiere API |

## Traspaso para Coordinación WMS — contratos y decisiones

Seguimiento en [issue 1](https://github.com/erpynet/erpycloud-wms-kotlin/issues/1). Para A, solicitar búsqueda parcial por nombre de producto y permiso explícito de consulta global. Para B, aclarar cantidades totales y fracciones residuales. Para C, precisar conflictos de reintento y consulta de presentaciones activas.

1. **Acceso y contexto.** Resuelto por CONTRATO_LOGIN_WMS.md. Falta explicitar zona horaria de expires_at para comparar la vigencia offline.
2. **Consulta y transferencia.** Al elegir presentación, confirmar unidades y precisión de CANTIDAD_REAL frente a CANTIDAD en unidad mínima, reservas que incluyen picking, orden FEFO y saldos que devuelve el servidor. Sin ello puede duplicarse la reserva o moverse una cantidad equivocada. No recalcular disponibilidad con páginas parciales.
3. **Intercambio.** Al confirmar, verificar en DEV salida A desde origen al virtual e ingreso B desde virtual a destino. Cada detalle debe identificar ambos productos y enlazar al otro detalle. Acreditar que el costo de entrada deriva de la salida incluso tras regeneración, sin cálculo Android. Probar fallo de la segunda parte, reenvío y regeneración. Sin atomicidad e idempotencia puede quedar media operación o duplicarse el par.
4. **Intercambio y negocio.** Al revisar productos de costo igual o cercano, definir criterio de cercanía, saldo previo o negativo del virtual, equivalencia de cantidades y valores, diferencias contables y aprobación de supervisor. Sin decisión no puede validarse el par. Las cantidades de la captura son ilustrativas, sin regla implícita de conversión.
5. **Bandeja.** Al recuperar red, ¿cómo consultar una respuesta perdida y distinguir rechazo definitivo de demora? Sin esto una corrección podría duplicar una operación aceptada.
6. **Catálogo e historial.** Al asociar códigos o fotos, confirmar unicidad, formatos, almacenamiento y permisos. Al consultar kárdex confirmar origen, filtros y paginación. Sin ello hay riesgo de asociar archivos o movimientos al producto equivocado.
