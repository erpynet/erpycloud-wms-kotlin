# Prompt 2 — IA de interfaz: revisar y rediseñar el WMS Android antes de pedir los endpoints operativos

**Coordinación obligatoria:** trabaja en este repositorio con `docs/COORDINACION_IA.md`; publica hallazgos y preguntas en el issue compartido, versiona `docs/AUDITORIA_UX.md` y `docs/MATRIZ_API_POR_PANTALLA.md`, y pide a la IA backend revisar los contratos de tu pull request.

Actúa como diseñador de experiencia de usuario y desarrollador Android Kotlin. Diseña el WMS para personal de almacén que **no conoce ERP ni terminología técnica**. Tu primera entrega es un **mockup HTML interactivo y revisable**, más el mapa de pantallas y una matriz exacta de necesidades de API. Después de la revisión funcional se implementará la app Android. No presupongas endpoints que aún no existen.

## Fuentes de trabajo

- Abre y usa como punto de partida `prototype/MOCKUP_WMS_ANDROID.html`. **Evalúa críticamente** si alguien nuevo en sistemas entiende cada pantalla, botón y consecuencia. Puedes cambiar navegación, textos, orden, iconos y cantidad de pasos; conserva los controles funcionales necesarios.
- Lee `AGENTS.md`, `README.md`, `docs/COORDINACION_IA.md`, `docs/PLAN_WMS_ANDROID.md` y, si tienes acceso al workspace ERP, sus fuentes canónicas y skills `erpycloud-knowledge`, `erpycloud-proceso-stock-wms` y `erpycloud-kotlin`. Usa el contrato de login **verificado** que entregue la IA de backend; mientras llega, el login del HTML seguirá marcado como simulación.
- Paleta corporativa: azul `#056ac8`, verde `#24c575`, fondo `#f4f6f9`; menú oscuro `#182230` como referencia del mockup. Comprueba contraste y legibilidad.
- El HTML actual contiene datos ficticios y no llama al ERP. Nunca presentes un flujo simulado como movimiento registrado.

## Objetivo de usabilidad

1. Prueba el recorrido como operador nuevo: iniciar sesión, elegir contexto, consultar stock, escanear, revisar detalle y ejecutar una operación. Señala por pantalla qué texto sobra, qué término confunde, qué acción se esconde y dónde podría cometerse un error. Registra antes/después de cada mejora. Si puedes, realiza una prueba breve con personas reales; si no, declara que es una revisión heurística, no una prueba de usuarios.
2. La pantalla inicial debe mostrar pocas tareas reconocibles: **Consultar stock**, **Escanear**, **Mover mercadería** y acceso secundario a otras funciones. Cada pantalla debe tener una acción principal evidente, instrucciones de una línea, etiquetas cortas en lenguaje cotidiano y ayuda contextual cuando haga falta. Usa icono **más** texto para acciones importantes; iconos sin significado universal llevan etiqueta. Evita párrafos, menús largos y códigos técnicos en el flujo principal.
3. Diseña controles grandes para uso con una mano o guantes, buen contraste, estados de foco y retroalimentación inmediata: lectura correcta, código desconocido, cantidad inválida, guardado pendiente, confirmado por servidor y rechazado. Antes de confirmar movimientos, presenta un resumen simple de producto, cantidad, origen y destino. Permite volver y corregir sin perder los datos.
4. Soporta cámara y lectores industriales que escriben como teclado, incluida la tecla Enter; ofrece entrada manual como respaldo. El foco debe quedar en el campo de escaneo correcto y evitar lecturas duplicadas. Considera permisos de cámara, poca luz y códigos dañados.
5. Mantén siempre visible el contexto **empresa/sucursal/almacén** y un indicador comprensible de **En línea / Sin conexión**. Cuando se muestre stock de caché, indica la hora de actualización. Las operaciones sin conexión son **pendientes**, nunca confirmadas hasta la respuesta del servidor. Muestra una bandeja clara para pendientes, errores y reintentos, sin duplicar movimientos.
6. Usa revelación gradual: datos resumidos primero; lote, ubicación, reserva, auditoría y detalles avanzados solo cuando el usuario los necesite. El usuario debe poder entender qué hará el botón antes de pulsarlo y qué ocurrió después.

## Consultas de stock que deben quedar muy claras

- **Por ubicación:** escanear QR/código de una ubicación o elegirla de una lista; ver productos, lotes y cantidades de esa ubicación. Dar una salida clara cuando no hay stock o el código pertenece a otra sucursal.
- **Por producto:** escanear o buscar producto; por defecto mostrar los almacenes autorizados de **mi sucursal** con stock físico, reservado y disponible diferenciados. Ofrecer opción visible **Toda la empresa** limitada por tenant y permisos. Mostrar primero el resumen por almacén; al tocar uno, expandir ubicaciones y lotes. Explicar con lenguaje simple los saldos sin esconder reservas.
- Prueba ambas rutas sin conexión con datos locales y deja explícito cuándo el resultado está incompleto o desactualizado.

## Alcance funcional a representar

- Login/contexto autorizado; consulta de stock y kárdex; registro de código de barras por producto/presentación; captura y vista de fotos; transferencias entre almacenes, ubicaciones y lotes; recepción, picking, conteo cíclico, cuarentena, etiquetas, auditoría y sincronización offline. Diferencia funciones del piloto de sugerencias futuras.
- **Intercambio de productos diferentes:** salida del producto A desde el almacén seleccionado hacia almacén virtual; ingreso del producto B desde el virtual al almacén/ubicación de destino. Los dos movimientos están vinculados y registran ambos productos para auditoría. El costo del ingreso deriva siempre del costo de la salida, también tras regeneración. En UI muestra al operador una sola tarea con resumen de ambos lados y estado único; el backend deberá confirmar ambos movimientos de forma atómica e idempotente. No definas por tu cuenta política de saldo del almacén virtual, equivalencia de cantidades/valor o aprobación: márcalas pendientes.
- Respeta `CANTIDAD` frente a `CANTIDAD_REAL`, presentaciones, lotes y FEFO de la skill WMS. No implementes cálculos de costo en el cliente ni alteres stock local como si estuviera confirmado.

## Trabajo y entregables, en este orden

1. **Auditoría UX breve:** tabla `Tarea | Dificultad observada en el mockup | Riesgo para el operador | Cambio propuesto | Resultado esperado`. Prioriza los obstáculos para una persona sin experiencia en ERP.
2. **Mapa de navegación y pantallas:** inicio simple, rutas de consulta y operación, estados vacío/cargando/error/sin conexión/pendiente/confirmado, y separación entre tareas frecuentes y opciones avanzadas.
3. **Mockup HTML autónomo y dinámico:** modifica o crea una versión revisada en el workspace, con datos ficticios claramente etiquetados. Debe poder probarse en tamaño de teléfono, con navegación, escaneo simulado, filtros, expansión de almacenes, resumen de movimiento y bandeja offline. Comprueba funcionamiento de cada ruta y captura visualmente las pantallas principales para revisión.
4. **Matriz para la IA de endpoints:** por pantalla y acción indica `Dato/acción | Endpoint existente verificado o necesidad nueva | Campos de solicitud/respuesta | Filtros y permisos | Paginación | Estados de error | Caché/offline | Idempotencia`. Usa el contrato real de login de la IA de backend. Para lo demás, expresa necesidades funcionales sin inventar rutas, firmas, columnas ni reglas de BD. Separa consultas de mutaciones.
5. **Criterios de aceptación:** un operador nuevo puede completar consulta por ubicación, consulta por producto y preparar una transferencia sin instrucciones externas; sabe distinguir saldo vigente de caché y operación pendiente de confirmada; sabe corregir un escaneo erróneo. Reporta qué se comprobó realmente y qué requiere prueba con usuarios.
6. Tras la revisión y aprobación del mockup, implementa Android nativo en Kotlin con arquitectura y componentes apropiados al proyecto real. Conserva la misma navegación y el contrato de API verificado; integra autenticación, cámara/lector y persistencia segura offline por etapas. Entrega código, pruebas pertinentes e instrucciones de ejecución. **La entrega inicial de este encargo es el mockup revisado y la matriz de API**, para que la IA backend construya únicamente lo que la interfaz necesita.
