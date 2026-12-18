# Instrucciones para agentes del WMS

Lee `README.md`, `docs/PLAN_WMS_ANDROID.md` y `docs/COORDINACION_IA.md` antes de trabajar. Ejecuta el encargo de tu rol en `docs/PROMPT_01_ENDPOINT_LOGIN.md` o `docs/PROMPT_FRONTEND_CONTEXTO_COMPLETO.md`.

Coordina dudas y cambios de contrato en el issue compartido de GitHub y deja la decisión final en un archivo versionado. No afirmes que un endpoint, firma o regla está activo basándote solo en el mockup o en el snapshot local. Solicita a la otra IA la información que falte; avanza en trabajo independiente mientras llega su respuesta.

No guardes secretos ni datos productivos. Solo la BD `172.16.16.120:1527/contapdb1` es desarrollo; cualquier otra conexión Oracle es de solo lectura `SELECT`. Preserva la lógica de negocio vigente y verifica `ALL_SOURCE` y contratos REST antes de implementar.
