-- ============================================================================
-- SCRIPT 03: ROLLBACK DE ENDPOINTS ORDS WMS AUTH
-- Nota: para revertir el paquete PL/SQL, ejecutar 00_backup_pack_apirest_erpycloud.sql
-- ============================================================================

BEGIN
  FOR t IN (
    SELECT t.id
      FROM user_ords_templates t
      JOIN user_ords_modules m ON m.id = t.module_id
     WHERE m.name = 'api_erpycloud.v1'
       AND t.uri_template IN (
         'wms/auth/login',
         'wms/auth/context',
         'wms/auth/refresh',
         'wms/auth/logout'
       )
  ) LOOP
    ORDS.DELETE_TEMPLATE(
      p_module_name => 'api_erpycloud.v1',
      p_pattern     => CASE
                         WHEN EXISTS (SELECT 1 FROM user_ords_templates WHERE id = t.id AND uri_template = 'wms/auth/login') THEN 'wms/auth/login'
                         WHEN EXISTS (SELECT 1 FROM user_ords_templates WHERE id = t.id AND uri_template = 'wms/auth/context') THEN 'wms/auth/context'
                         WHEN EXISTS (SELECT 1 FROM user_ords_templates WHERE id = t.id AND uri_template = 'wms/auth/refresh') THEN 'wms/auth/refresh'
                         ELSE 'wms/auth/logout'
                       END
    );
  END LOOP;
  COMMIT;
END;
/
