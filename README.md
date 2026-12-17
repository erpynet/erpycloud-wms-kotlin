# ERPyCloud WMS Android Kotlin

Repositorio de trabajo para diseñar y desarrollar el WMS Android. El estado actual contiene **documentación y un prototipo con datos ficticios**; todavía no contiene una app Android ni endpoints WMS implementados.

## Empezar

1. Leer [el plan funcional](docs/PLAN_WMS_ANDROID.md) y [la coordinación entre IA](docs/COORDINACION_IA.md).
2. IA backend: ejecutar [encargo de login](docs/PROMPT_01_ENDPOINT_LOGIN.md) y publicar el contrato verificado.
3. IA interfaz: ejecutar [el encargo completo con contexto](docs/PROMPT_FRONTEND_CONTEXTO_COMPLETO.md), revisar [el mockup](prototype/MOCKUP_WMS_ANDROID.html) y entregar la matriz de necesidades de API.
4. Backend desarrolla los endpoints operativos necesarios según esa matriz y la evidencia activa del ERP. Interfaz integra únicamente contratos verificados.

## Estado y límites

- Requisitos confirmados: uso en línea y sin conexión; cámara y lector industrial; consulta por ubicación o producto; stock por sucursal y, con autorización, toda la empresa; movimientos, transferencias e intercambio vinculado mediante almacén virtual.
- Login y rutas REST WMS: **pendientes de verificación activa**. `PACK_APIREST_ERPYCLOUD.p_validate_login_sucu` consta en un snapshot local, pero no acredita un endpoint desplegado.
- Mockup: demostración visual sin conexión a ERP ni movimientos reales.
- Nunca subir credenciales, tokens, datos reales de clientes o productos, archivos `.env`, certificados ni capturas con información sensible.
