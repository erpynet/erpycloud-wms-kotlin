-- ============================================================================
-- SCRIPT 02: REGISTRO DE ENDPOINTS ORDS PARA AUTENTICACION WMS ANDROID
-- Modulo: api_erpycloud.v1
-- ============================================================================

-- 1. POST /api_erpycloud/v1/wms/auth/login
BEGIN
  ORDS.DEFINE_TEMPLATE(
    p_module_name => 'api_erpycloud.v1',
    p_pattern     => 'wms/auth/login',
    p_priority    => 0,
    p_etag_type   => 'HASH',
    p_comments    => 'Login WMS Android: valida credenciales y devuelve token + contexto autorizado'
  );

  ORDS.DEFINE_HANDLER(
    p_module_name    => 'api_erpycloud.v1',
    p_pattern        => 'wms/auth/login',
    p_method         => 'POST',
    p_source_type    => 'plsql/block',
    p_source         => 'BEGIN PACK_APIREST_ERPYCLOUD.p_wms_login(:body_text, :status); END;',
    p_items_per_page => 0,
    p_comments       => 'Emite token Bearer 24h en USUARIOS_WEB_TOKEN y contexto autorizado WMS'
  );

  ORDS.DEFINE_PARAMETER(
    p_module_name        => 'api_erpycloud.v1',
    p_pattern            => 'wms/auth/login',
    p_method             => 'POST',
    p_name               => 'X-ORDS-STATUS-CODE',
    p_bind_variable_name => 'status',
    p_source_type        => 'HEADER',
    p_param_type         => 'INT',
    p_access_method      => 'OUT',
    p_comments           => 'Codigo HTTP de respuesta'
  );
END;
/

-- 2. GET /api_erpycloud/v1/wms/auth/context
BEGIN
  ORDS.DEFINE_TEMPLATE(
    p_module_name => 'api_erpycloud.v1',
    p_pattern     => 'wms/auth/context',
    p_priority    => 0,
    p_etag_type   => 'HASH',
    p_comments    => 'Valida sesion Bearer y contexto autorizado (empresa, sucursal, almacen, permisos)'
  );

  ORDS.DEFINE_HANDLER(
    p_module_name    => 'api_erpycloud.v1',
    p_pattern        => 'wms/auth/context',
    p_method         => 'GET',
    p_source_type    => 'plsql/block',
    p_source         => 'BEGIN PACK_APIREST_ERPYCLOUD.p_wms_contexto(:authorization, TO_NUMBER(:companyId), TO_NUMBER(:empresaId), TO_NUMBER(:sucuId), TO_NUMBER(:almaId), :status); END;',
    p_items_per_page => 0,
    p_comments       => 'Retorna contexto autorizado y valida scope solicitado'
  );

  ORDS.DEFINE_PARAMETER(
    p_module_name        => 'api_erpycloud.v1',
    p_pattern            => 'wms/auth/context',
    p_method             => 'GET',
    p_name               => 'Authorization',
    p_bind_variable_name => 'authorization',
    p_source_type        => 'HEADER',
    p_param_type         => 'STRING',
    p_access_method      => 'IN',
    p_comments           => 'Bearer Token'
  );

  ORDS.DEFINE_PARAMETER(
    p_module_name        => 'api_erpycloud.v1',
    p_pattern            => 'wms/auth/context',
    p_method             => 'GET',
    p_name               => 'X-ORDS-STATUS-CODE',
    p_bind_variable_name => 'status',
    p_source_type        => 'HEADER',
    p_param_type         => 'INT',
    p_access_method      => 'OUT',
    p_comments           => 'Codigo HTTP de respuesta'
  );
END;
/

-- 3. POST /api_erpycloud/v1/wms/auth/refresh
BEGIN
  ORDS.DEFINE_TEMPLATE(
    p_module_name => 'api_erpycloud.v1',
    p_pattern     => 'wms/auth/refresh',
    p_priority    => 0,
    p_etag_type   => 'HASH',
    p_comments    => 'Renueva token Bearer WMS activo por 24 horas adicionales'
  );

  ORDS.DEFINE_HANDLER(
    p_module_name    => 'api_erpycloud.v1',
    p_pattern        => 'wms/auth/refresh',
    p_method         => 'POST',
    p_source_type    => 'plsql/block',
    p_source         => 'BEGIN PACK_APIREST_ERPYCLOUD.p_wms_refresh(:authorization, :status); END;',
    p_items_per_page => 0,
    p_comments       => 'Rota token activo en USUARIOS_WEB_TOKEN'
  );

  ORDS.DEFINE_PARAMETER(
    p_module_name        => 'api_erpycloud.v1',
    p_pattern            => 'wms/auth/refresh',
    p_method             => 'POST',
    p_name               => 'Authorization',
    p_bind_variable_name => 'authorization',
    p_source_type        => 'HEADER',
    p_param_type         => 'STRING',
    p_access_method      => 'IN',
    p_comments           => 'Bearer Token actual'
  );

  ORDS.DEFINE_PARAMETER(
    p_module_name        => 'api_erpycloud.v1',
    p_pattern            => 'wms/auth/refresh',
    p_method             => 'POST',
    p_name               => 'X-ORDS-STATUS-CODE',
    p_bind_variable_name => 'status',
    p_source_type        => 'HEADER',
    p_param_type         => 'INT',
    p_access_method      => 'OUT',
    p_comments           => 'Codigo HTTP de respuesta'
  );
END;
/

-- 4. POST /api_erpycloud/v1/wms/auth/logout
BEGIN
  ORDS.DEFINE_TEMPLATE(
    p_module_name => 'api_erpycloud.v1',
    p_pattern     => 'wms/auth/logout',
    p_priority    => 0,
    p_etag_type   => 'HASH',
    p_comments    => 'Revoca el token Bearer WMS activo en USUARIOS_WEB_TOKEN'
  );

  ORDS.DEFINE_HANDLER(
    p_module_name    => 'api_erpycloud.v1',
    p_pattern        => 'wms/auth/logout',
    p_method         => 'POST',
    p_source_type    => 'plsql/block',
    p_source         => 'BEGIN PACK_APIREST_ERPYCLOUD.p_wms_logout(:authorization, :status); END;',
    p_items_per_page => 0,
    p_comments       => 'Elimina token de USUARIOS_WEB_TOKEN'
  );

  ORDS.DEFINE_PARAMETER(
    p_module_name        => 'api_erpycloud.v1',
    p_pattern            => 'wms/auth/logout',
    p_method             => 'POST',
    p_name               => 'Authorization',
    p_bind_variable_name => 'authorization',
    p_source_type        => 'HEADER',
    p_param_type         => 'STRING',
    p_access_method      => 'IN',
    p_comments           => 'Bearer Token a revocar'
  );

  ORDS.DEFINE_PARAMETER(
    p_module_name        => 'api_erpycloud.v1',
    p_pattern            => 'wms/auth/logout',
    p_method             => 'POST',
    p_name               => 'X-ORDS-STATUS-CODE',
    p_bind_variable_name => 'status',
    p_source_type        => 'HEADER',
    p_param_type         => 'INT',
    p_access_method      => 'OUT',
    p_comments           => 'Codigo HTTP de respuesta'
  );
END;
/
COMMIT;
