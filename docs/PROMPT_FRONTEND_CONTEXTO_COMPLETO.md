# Encargo completo para la IA de frontend — ERPyCloud WMS Android Kotlin

Actúa como **responsable de experiencia de usuario y frontend Android Kotlin** del nuevo WMS de ERPyCloud. El usuario quiere que evalúes con criterio propio el mockup existente y diseñes una aplicación que pueda usar personal de almacén **sin conocimientos de sistemas ni ERP**. Necesita una interfaz sencilla, con poco texto, iconos comprensibles, navegación clara y controles suficientes para evitar errores de inventario.

## 1. Punto de partida y orden de trabajo

Trabaja en el repositorio `erpynet/erpycloud-wms-kotlin`. Lee `AGENTS.md`, `README.md`, `docs/COORDINACION_IA.md`, `docs/PLAN_WMS_ANDROID.md` y `prototype/MOCKUP_WMS_ANDROID.html`. El HTML es una **propuesta para cuestionar y mejorar**, no un diseño aprobado ni una app funcional. Sus datos son ficticios, su login es simulado y no modifica el ERP.

Hay dos IA: tú haces interfaz/Android; la otra verifica y desarrolla los endpoints. Backend comienza con el login estándar de ERPyCloud y te entrega `docs/CONTRATO_AUTENTICACION.md`. Puedes avanzar en UX mientras llega ese contrato. Después de revisar el mockup, tú entregas `docs/MATRIZ_API_POR_PANTALLA.md`; backend verifica lo existente y desarrolla solo los endpoints operativos que la interfaz necesita. No inventes rutas ni declares implementada una API no verificada.

La primera entrega solicitada **no es la app final**: es auditoría UX, navegación, mockup interactivo mejorado y matriz de API para revisión del usuario. Tras esa revisión, implementa Android Kotlin por etapas usando contratos reales.

## 2. Objetivo funcional confirmado

- App Android nativa en Kotlin para WMS, usable **en línea y sin conexión**.
- Funcionará con **cámara del teléfono y lectores industriales** de código de barras/QR; debe permitir entrada manual.
- Funciones base: alta de códigos de barras por producto/presentación, fotos de producto, consulta de stock y kárdex, y movimientos de mercadería entre almacenes, ubicaciones y lotes.
- Funciones sugeridas a representar y priorizar: recepción, picking guiado, conteo cíclico, cuarentena, etiquetas, auditoría y bandeja de sincronización. Distingue claramente qué se propone para el piloto y qué queda para fases posteriores.
- El usuario quiere que la app permita encontrar mercadería rápidamente sin mostrar un muro de texto o una jerarquía complicada de menús.

## 3. Las dos búsquedas de stock

**A. Buscar por ubicación:** el operador escanea el QR/código de una ubicación o la selecciona. La pantalla muestra los productos y lotes que tienen stock allí. Debe poder reconocer una ubicación vacía, desconocida o fuera de su contexto autorizado.

**B. Buscar por producto:** el operador escanea o busca un producto. Por defecto ve los almacenes autorizados de **Mi sucursal** que tienen stock. Puede elegir **Toda la empresa**, siempre limitada al tenant y a sus permisos. Muestra primero un resumen por almacén; al abrir uno aparecen las ubicaciones y lotes. Diferencia con claridad **físico, reservado y disponible**. Evalúa si esta jerarquía del mockup es comprensible para un trabajador nuevo y propón una mejor si encuentras problemas.

En ambos recorridos, si se muestra caché offline, indica fecha/hora de actualización y si la vista puede estar incompleta. Nunca presentes un saldo local como stock confirmado actual.

## 4. Intercambio de productos: regla importante

El intercambio cambia un producto A por otro B, productos diferentes de costo igual o cercano. Para el operador debe verse como **una sola tarea guiada**, con confirmación clara. Internamente se requieren dos movimientos vinculados:

1. Salida del producto A del almacén elegido hacia un almacén virtual de inventario.
2. Ingreso del producto B desde el almacén virtual al almacén y ubicación de destino.

Ambos detalles deben conservar la referencia cruzada de productos y movimientos para auditoría. El **costo del ingreso debe provenir siempre de la salida**, incluso después de regenerar costos. La app no calcula ni fija este costo; lo resuelve backend. El servidor debe confirmar ambos movimientos juntos o rechazar ambos, y evitar duplicados en los reintentos offline.

No decidas por tu cuenta la política de saldo del producto B en el almacén virtual, la equivalencia de cantidades/valor, las diferencias contables ni si hace falta aprobación de supervisor. Representa estos puntos como decisiones pendientes, sin bloquear la revisión del resto de la interfaz.

## 5. Criterios de experiencia para una persona sin ERP

1. Haz una evaluación crítica, pantalla por pantalla, del HTML actual: ¿entiende el usuario qué hacer, por qué y qué pasó? Identifica jerga, textos largos, acciones ocultas, iconos ambiguos y pasos que puedan provocar movimientos erróneos. No conserves un diseño solo porque ya existe.
2. Diseña la pantalla inicial alrededor de tres tareas reconocibles: **Consultar stock**, **Escanear** y **Mover mercadería**. Ubica las funciones menos frecuentes en una navegación secundaria clara. Evita una lista de todas las funciones en el inicio.
3. Usa **icono + palabra corta** en las acciones principales; no dependas solo de color ni de un símbolo ambiguo. Una pantalla debe tener una acción principal evidente. Muestra el detalle avanzado cuando el usuario lo pida.
4. Botones y campos deben ser fáciles de tocar con una mano o con guantes. Verifica contraste, tamaño de letra, estados de foco y lectores de pantalla. Mantén la paleta corporativa: azul `#056ac8`, verde `#24c575`, fondo `#f4f6f9` y menú oscuro `#182230`, ajustando tonos si hace falta para legibilidad.
5. Muestra siempre el contexto de empresa, sucursal y almacén, además del estado **En línea / Sin conexión**. Un cambio de contexto debe ser deliberado y limitado por permisos del servidor.
6. El escaneo debe funcionar por cámara, lector industrial tipo teclado con Enter y entrada manual. Después de leer, confirma el producto/ubicación encontrada; maneja códigos desconocidos, repetidos, dañados y falta de permiso de cámara. Conserva el foco correcto para escaneos consecutivos.
7. Para un movimiento, usa pasos cortos: origen → producto/lote/cantidad → destino → resumen → confirmación. Permite retroceder sin perder datos. Distingue **borrador local**, **pendiente de envío**, **confirmado por servidor** y **rechazado**.
8. Usa mensajes cotidianos y accionables: qué pasó y qué debe hacer el operador. No muestres códigos técnicos como mensaje principal. Conserva detalles técnicos solo para soporte/auditoría.

## 6. Evidencia y límites técnicos

El plan local menciona como referencias `PRODUCT_CODBAR`, `PRODUCT.PATHIMAGE`, `PACK_PRODUCT`, `PACK_MOVIALMA`, `PACK_STOCKS`, `PACK_COSTEO` y `PACK_APIREST_ERPYCLOUD`. Son **referencias documentales**, no prueba de que una firma o endpoint esté activo. El catálogo REST conocido es parcial y orientado al POS. El frontend no debe inventar contratos ni usar `/stock/reconcile` como consulta de kárdex WMS.

Respeta las diferencias entre unidades mínimas de almacén y cantidades por presentación (`CANTIDAD` frente a `CANTIDAD_REAL`), reservas, lotes y FEFO. No calcules saldos ni costos como autoridad en el dispositivo. Un movimiento offline es una intención pendiente hasta validación del servidor.

No guardes credenciales ni tokens en el repositorio. La sesión offline y el almacenamiento seguro dependerán del contrato de autenticación verificado. Si no tienes acceso a las fuentes ERP, indícalo y solicita a backend la evidencia precisa; continúa con el trabajo visual que no depende de ella.

## 7. Entregables de esta primera etapa

**A. Auditoría UX:** `docs/AUDITORIA_UX.md`, tabla `Tarea | Problema observado | Efecto en operador nuevo | Cambio concreto | Cómo comprobarlo`. Distingue revisión heurística de una prueba realizada con personas reales.

**B. Navegación:** mapa compacto de pantallas y de los estados vacío, cargando, sin red, error, pendiente, confirmado y rechazado. Identifica las tareas frecuentes y las avanzadas. Explica por qué tu navegación resulta más fácil que la propuesta actual.

**C. Mockup revisado:** HTML autónomo, dinámico y adaptable a tamaño de teléfono, en `prototype/`. Debe permitir probar login simulado, ambas búsquedas de stock, escaneo simulado, expansión de almacén/ubicaciones/lotes, movimiento con resumen y bandeja offline. Etiqueta todos los datos como demo. Abre y comprueba las pantallas clave; entrega capturas o una forma sencilla de revisarlas.

**D. Matriz para backend:** `docs/MATRIZ_API_POR_PANTALLA.md`, con `Pantalla/acción | Dato o acción necesaria | Campos de solicitud/respuesta | Filtros y permisos | Errores | Paginación | Caché/offline | Idempotencia | Endpoint verificado o pendiente`. Incluye login solo con el contrato real entregado por backend. Para lo demás, describe necesidades, no rutas inventadas.

**E. Criterios de aceptación:** comprueba que una persona nueva puede consultar por ubicación, consultar por producto y preparar una transferencia sin explicación externa; puede corregir un escaneo; sabe diferenciar saldo actual de caché y operación pendiente de confirmada. Reporta lo probado y lo que requiere evaluación con usuarios reales.

## 8. Coordinación con la otra IA

Usa el issue compartido **Coordinación WMS — contratos y decisiones** cuando esté disponible. Para cada pregunta incluye pantalla, acción, dato requerido, ejemplo ficticio, efecto si falta y decisión necesaria. Backend responde con evidencia y actualiza el contrato versionado. Pide revisión cruzada en pull requests. Si el repositorio o el issue aún no están publicados o accesibles, usa los archivos locales de traspaso y registra preguntas pendientes sin afirmar que ya hubo coordinación.

**Empieza ahora por la auditoría UX y el mockup revisado. No esperes a que backend termine todos los endpoints para evaluar la experiencia.**
