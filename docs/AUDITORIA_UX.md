# Revisión de almacén · 17/12/2026

Revisión heurística y recorridos automatizados en Edge, sin operadores reales. Base de Git aadfb42. El HTML del Escritorio y el original del repositorio tienen el mismo SHA-256. Se revisaron AGENTS, README, plan, coordinación y encargo de interfaz. Las reglas documentales del plan no acreditan servicios activos. El índice del workspace ERP citado en el plan no estaba disponible.

**Prioridad de inventario.** El original acepta una ubicación inválida usando la selección previa. La primera revisión local dejaba editar libremente el lote de salida y retiraba un borrador al abrirlo. Ambos comportamientos pueden causar trabajo sobre datos equivocados o pérdida de una tarea. Usar la [revisión actual](../prototype/MOCKUP_WMS_REVISADO.html).

| Tarea | Dificultad observada | Riesgo | Cambio aplicado o propuesto | Cómo comprobarlo |
|---|---|---|---|---|
| Acceder y elegir contexto | Clave ficticia editable y cambio de sucursal aplicado antes de guardar | Introducir credenciales o trabajar en otro lugar | Acceso demo sin clave y elección explícita de almacén en Centro | Elegir Anexo y revisar la cabecera |
| Empezar | Accesos duplicados, símbolos sin apoyo y texto de 10–12 px | No encontrar la tarea | Tres tareas con rótulo e icono, bandeja visible y Más | Localizar el movimiento sin abrir el menú |
| Buscar ubicación | XXX devuelve A-01-01 con la selección inicial | Contar otro estante | Coincidencia exacta y limpieza del resultado al escribir | Comparar XXX con A-04-01, válida y vacía |
| Buscar producto | El primer nombre parcial gana y se presenta un producto al entrar | Confundir variantes | Elegir entre coincidencias y empezar sin saldo precargado | Buscar detergente y elegir azul |
| Interpretar saldo | Números sin unidad o sin reserva al detalle | Prometer unidades comprometidas | Tres columnas, presentación y vencimiento al desplegar | Principal muestra 50 físicas, 10 reservadas y 40 disponibles |
| Cambiar alcance | Alcance global persiste entre tareas | Usar existencias de otra sucursal | Cada entrada comienza en Mi sucursal. La muestra global requiere permiso y red | Norte aparece solo al ampliar. Cambiar al perfil restringido |
| Leer un código | Selector de cámara sin recuperación de lectura dañada | Abandonar la consulta o duplicarla | Cámara simulada, campo enfocado, Enter y aviso de repetición | Elegir etiqueta dañada y corregir con 7750001000012 |
| Trabajar sin red | Hora sin fecha | Dar por vigente una copia antigua | Aviso persistente con fecha y hora de Lima | Pulsar el indicador de red y revisar la consulta |
| Transferir | Listas independientes y formulario largo | Combinar almacén, ubicación y lote incompatibles | Origen combinado, producto y lote de esa ubicación, cantidad explícita, destino y revisión | Cambiar de origen y verificar que se limpian cantidades dependientes |
| Intercambiar | Jerga sobre costo, almacén virtual y DEV | Interpretar dos operaciones independientes | Una tarea con A y B distintos y un estado para el par | Revisar ambas cantidades y una sola respuesta |
| Enviar | Borrador mezclado con pendiente y cola vaciada al enviar o salir | Repetir un envío sin conocer su resultado | Conservar número, estado, rechazo y borrador al editar | Recargar, reintentar tras corte y corregir un rechazo |
| Historial | Cambiar producto conserva eventos de PRD-001 | Atribuir movimientos a otro artículo | Filtrar por producto y sentido en la muestra | Elegir blanco y comprobar historial vacío |
| Códigos y fotos | Borradores sin producto y una foto global | Asociar etiqueta o foto a otra referencia | Asociación por producto y presentación demo, foto local por producto | Cambiar producto tras asociar un código o elegir foto |
| Recepción y picking | El escaneo del formulario genérico lleva a stock | Salir de la tarea y perder contexto | Fichas futuras. Proponer lectura dentro de cada línea del documento | En prueba futura, mantener orden y señalar faltantes |
| Conteo y cuarentena | Campo genérico para observaciones, sin separación de acciones | Confundir recuento con ajuste o aislamiento | Fichas separadas para conteo ciego y separación con motivo | Validar que contar no ajuste y que solo servidor cambie aptitud |
| Etiquetas y auditoría | Vista fija y eventos inventados | Tomar una muestra como evidencia | Fichas futuras, sin impresión ni historial operativo ficticiamente confirmado | Probar con impresora y referencias reales en fase posterior |

## Mapa y estados

- Acceso demo → lugar de trabajo → Inicio. Cabecera con empresa, sucursal, almacén y red. Tocar la red alterna la simulación.
- Consultar stock → producto o ubicación → búsqueda manual, lista de ubicaciones o cámara → resumen por almacén → ubicaciones y lotes. Escanear admite ambos tipos y Enter.
- Mover mercadería → origen → producto, lote y cantidad → destino → revisión → borrador o pendiente. Más → Intercambiar agrega producto y cantidad de entrada.
- Bandeja → borrador editable → pendiente → simular envío → confirmado o rechazado. Una interrupción conserva el número pendiente. La corrección de un rechazo crea una nueva propuesta y conserva el rechazo.
- Más → contexto, códigos y fotos, historial, intercambio y fichas futuras.

Una búsqueda empieza vacía, pasa por Buscando y puede mostrar coincidencias, una ubicación vacía o un error corregible. Sin red se muestra la copia fechada. Recuperar red no confirma tareas. Los saldos son muestras fijas. Los cambios de red y los permisos son simulados.

**Secuencia propuesta según el plan.** Piloto P0 con acceso, contexto, captura, consulta y base offline. P1 con códigos, fotos, bandeja y trazabilidad. P2 con kárdex, transferencia e intercambio, además de recepción, preparación y conteo sugeridos. P3 con cuarentena y etiquetas. Se adelanta la demostración de movimientos y bandeja para revisar riesgos antes de desarrollar. Las fichas futuras solo explican la tarea.

## Evidencia y aceptación

En Edge se abrieron las vistas originales de contexto, consulta, ficha, kárdex, catálogo, códigos, fotos, operaciones, transferencia, intercambio, recepción, picking, conteo, cuarentena, etiquetas, auditoría y sincronización. Se reprodujo la selección errónea de ubicación. La evaluación de las demás consecuencias combina inspección del código y navegación, sin ejecutar cada operación original de extremo a extremo.

En la revisión se probaron a 390 × 844 los accesos, selección de ubicación vacía y ocupada, búsqueda ambigua, expansión, alcance global y restringido, corte de red, corrección con Enter, repetición, cantidad vacía, retroceso y cambio de 4 a 3 botellas, recuperación de borrador tras recarga, reintento, rechazo, intercambio confirmado simulado, código duplicado e historial filtrado. A 320 × 650 se comprobó la consulta por cámara simulada sin desbordamiento horizontal. Capturas de página completa con la barra inferior al final para no tapar contenido.

[Inicio](../prototype/01-inicio.png) · [Ubicación](../prototype/02-ubicacion.png) · [Producto](../prototype/03-producto.png) · [Resumen](../prototype/04-resumen.png) · [Bandeja](../prototype/05-bandeja.png) · [Intercambio](../prototype/06-intercambio.png) · [Respuestas](../prototype/07-respuestas.png)

**Prueba pendiente con personal nuevo.** Sin instrucciones de navegación, pedir que encuentre ambos productos y lotes de A-01-01, identifique las 40 botellas disponibles del azul en Principal, corrija una etiqueta ilegible, prepare tres botellas hacia D-02-01 y explique qué se envió tras perder la red. Aprobar cada tarea solo si se completa sin ayuda, sin confundir la copia con el saldo actual ni el pendiente con una confirmación. Registrar pasos erróneos y solicitudes de ayuda.

No se probaron guantes, TalkBack, dispositivos físicos, cámara, impresora, permisos reales, persistencia segura ni ERP. La cola demo depende del almacenamiento local del navegador. Fotos y códigos duran la sesión. La demo usa un solo operador, una sucursal de trabajo y una presentación por producto. La selección de movimientos usa listas. Validar escaneo contextual y cambios de sucursal antes de Android.
