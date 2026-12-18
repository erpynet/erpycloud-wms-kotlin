CREATE OR REPLACE PACKAGE PACK_APIREST_ERPYCLOUD AS
  -- Sincronizacion de catalogos delta (clientes, productos, precios, stock, etc.)
  PROCEDURE p_sincronizar_json(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  -- Retorna lista de sucursales activas de la empresa
  PROCEDURE p_get_sucursales(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER
  );

  -- Valida credenciales + acceso a la sucursal seleccionada en un paso atomico
  PROCEDURE p_validate_login_sucu(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pUser        IN VARCHAR2,
     pPass        IN VARCHAR2,
     pSucuId      IN NUMBER
  );

  -- PROCEDIMIENTOS DE SINCRONIZACION INDIVIDUALES POR TABLA
  PROCEDURE p_sync_clientes(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_productos(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_presentaciones(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_precios(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_stock(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_almacenes(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_alma_suc(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_tipo_cambio(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_listaprecio(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_condivta(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_bancos(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_ctasban(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_giros(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_distritos(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_sync_codbar(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId      IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta    IN NUMBER,
     pFlag        IN NUMBER
  );

  PROCEDURE p_reserve_numbering(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pCajaId      IN NUMBER,
     pBlockSize   IN NUMBER DEFAULT 50,
     pBrokerUuid  IN VARCHAR2 DEFAULT NULL
  );

  -- Autorizacion y Bootstrap Inicial del POS
  PROCEDURE p_pos_bootstrap(
     pRuc         IN VARCHAR2,
     pUser        IN VARCHAR2,
     pPass        IN VARCHAR2
  );

  -- Sincronizacion de promociones del ERP para motor local
  PROCEDURE p_sync_promociones(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER
  );

  -- Procesamiento e Ingesta de Ventas Offline Legacy (Outbox individual v1)
  PROCEDURE p_procesar_evento_venta(
     pPayloadJson IN CLOB,
     pEventUuid   IN VARCHAR2 DEFAULT NULL
  );

  -- Registro y Sincronización de Dispositivo / Equipo POS
  PROCEDURE p_registrar_dispositivo_pos(
     pDeviceUuid       IN VARCHAR2,
     pCompanyId        IN NUMBER,
     pEmpresaId        IN NUMBER,
     pSucursalId       IN NUMBER,
     pCodDispositivo   IN VARCHAR2 DEFAULT NULL,
     pNombreEquipo     IN VARCHAR2 DEFAULT NULL,
     pTipoEquipo       IN VARCHAR2 DEFAULT 'PC_WINDOWS',
     pModoOperativo    IN VARCHAR2 DEFAULT 'PUNTO_VENTA',
     pIdCajaDefa       IN NUMBER DEFAULT NULL,
     pIdAlmaDefa       IN NUMBER DEFAULT NULL,
     pTemaVisual       IN VARCHAR2 DEFAULT 'DARK',
     pFlagTactil       IN NUMBER DEFAULT 1,
     pTecladoVirtual   IN VARCHAR2 DEFAULT 'AUTO',
     pEscalaFuente     IN NUMBER DEFAULT 1.0,
     pImpresoraNombre  IN VARCHAR2 DEFAULT NULL,
     pImpresoraAncho   IN NUMBER DEFAULT 80,
     pNroCopias        IN NUMBER DEFAULT 1,
     pBalanzaPuerto    IN VARCHAR2 DEFAULT NULL,
     pVersionApp       IN VARCHAR2 DEFAULT NULL,
     pUser             IN VARCHAR2 DEFAULT 'POS_OFFLINE'
  );

  -- Consulta de Dispositivo / Equipo POS
  PROCEDURE p_get_dispositivo_pos(
     pDeviceUuid       IN VARCHAR2,
     pCompanyId        IN NUMBER,
     pEmpresaId        IN NUMBER,
     pSucursalId       IN NUMBER
  );

  -- ==========================================================================
  -- NUEVOS PROCEDIMIENTOS PROTOCOLO POS V2
  -- ==========================================================================

  -- 1. Capabilities del receptor ERP (GET /pos/capabilities)
  PROCEDURE p_get_capabilities;

  -- 2. Recepción atómica de conjuntos de venta (POST /sales/bundles)
  PROCEDURE p_procesar_sales_bundle(
     pPayloadJson   IN CLOB,
     pBrokerUuid    IN VARCHAR2 DEFAULT NULL,
     pBundleUuid    IN VARCHAR2 DEFAULT NULL
  );

  PROCEDURE p_procesar_sales_bundle(
     pPayloadJson   IN CLOB,
     pBrokerUuid    IN VARCHAR2,
     pBundleUuid    IN VARCHAR2,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  );

  -- 3. Conciliación y snapshot consistente de stock (POST /stock/reconcile)
  PROCEDURE p_stock_reconcile(
     pPayloadJson   IN CLOB
  );

  PROCEDURE p_stock_reconcile(
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pBrokerUuid    IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  );

  -- 4. Regularizacion auditada de bloques de numeracion historicos con broker_uuid NULL
  PROCEDURE p_regularizar_reservas_pos(
     pCompanyId  IN NUMBER DEFAULT NULL,
     pEmpresaId  IN NUMBER DEFAULT NULL,
     pCajaId     IN NUMBER DEFAULT NULL,
     pBrokerUuid IN VARCHAR2 DEFAULT NULL
  );


  -- 5. Validacion de pagos y registro de vouchers/depositos (Yape/Plin/Bancos + Document AI Gateway)
  PROCEDURE p_registrar_notificacion_pago(
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  );

  PROCEDURE p_registrar_voucher_deposito(
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  );

  PROCEDURE p_listar_vouchers_pendientes(
     pAuthorization IN VARCHAR2,
     pEstado        IN VARCHAR2 DEFAULT 'REVIEW_REQUIRED',
     pOffset        IN NUMBER DEFAULT 0,
     pLimit         IN NUMBER DEFAULT 50,
     pHttpStatus    OUT NUMBER
  );

  PROCEDURE p_obtener_voucher_deposito(
     pAuthorization IN VARCHAR2,
     pIdVoucher     IN NUMBER,
     pHttpStatus    OUT NUMBER
  );

  PROCEDURE p_confirmar_voucher_deposito(
     pIdVoucher     IN NUMBER,
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  );


  -- 6. Login de servicios/APIs sin sucursal (genera token en USUARIOS_WEB_TOKEN)
  PROCEDURE p_login_servicio_api(
     pPayloadJson   IN CLOB,
     pHttpStatus    OUT NUMBER
  );


  -- 7. Autenticacion, contexto autorizado, renovacion y cierre para WMS Android
  PROCEDURE p_wms_login(
     pPayloadJson   IN CLOB,
     pHttpStatus    OUT NUMBER
  );

  PROCEDURE p_wms_contexto(
     pAuthorization IN VARCHAR2,
     pCompanyId     IN NUMBER DEFAULT NULL,
     pEmpresaId     IN NUMBER DEFAULT NULL,
     pSucuId        IN NUMBER DEFAULT NULL,
     pAlmaId        IN NUMBER DEFAULT NULL,
     pHttpStatus    OUT NUMBER
  );

  PROCEDURE p_wms_refresh(
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  );

  PROCEDURE p_wms_logout(
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  );

END PACK_APIREST_ERPYCLOUD;
/
CREATE OR REPLACE PACKAGE BODY PACK_APIREST_ERPYCLOUD AS
  -- Auxiliar para logger transaccional estandarizado
  PROCEDURE p_log_sync_call(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER,
     pModule	  IN VARCHAR2
  ) IS
    vLog VARCHAR2(4000);
  BEGIN
    vLog := 'pCompanyId:' || NVL(TO_CHAR(pCompanyId), 'NULL') ||
	    ' pEmpresaId:' || NVL(TO_CHAR(pEmpresaId), 'NULL') ||
	    ' pSucursalId:'|| NVL(TO_CHAR(pSucursalId), 'NULL') ||
	    ' pVendId:' || NVL(TO_CHAR(pVendId), 'NULL') ||
	    ' pAlmacenId:' || NVL(TO_CHAR(pAlmacenId), 'NULL') ||
	    ' pListPreId:' || NVL(TO_CHAR(pListPreId), 'NULL') ||
	    ' pPuntoVta:' || NVL(TO_CHAR(pPuntoVta), 'NULL') ||
	    ' pFlag:' || NVL(TO_CHAR(pFlag), 'NULL');
    lib.p_log_transac(pCompanyId, pEmpresaId, pModule, vLog, 'sincronizar');
  END p_log_sync_call;
  -- Auxiliar para recuperar el canal de precios del vendedor
  FUNCTION f_get_lista_precio_canal(
     pEmpresaId   IN NUMBER,
     pVendId	  IN NUMBER
  ) RETURN VARCHAR2 IS
    nIdCanal		NUMBER;
    cListaPrecio_canal	VARCHAR2(300) := '';
  BEGIN
    SELECT c.idestru idCanal, c.listaprecios
      INTO nIdCanal, cListaPrecio_canal
      FROM estructuravta z
      LEFT JOIN estructuravta m ON (z.idestrupadre=m.idestru AND z.idempresa=m.idempresa AND 6=m.tipogrupo AND m.estado=1)
      LEFT JOIN estructuravta c ON (m.idestrupadre=c.idestru AND m.idempresa=c.idempresa AND 5=c.tipogrupo AND c.estado=1)
      LEFT JOIN estructuravta s ON (c.idestrupadre=s.idestru AND s.idempresa=s.idempresa AND 4=s.tipogrupo AND s.estado=1)
      LEFT JOIN estructuravta r ON (s.idestrupadre=r.idestru AND s.idempresa=r.idempresa AND 3=r.tipogrupo AND r.estado=1)
     WHERE z.idempresa	= pEmpresaId
       AND z.idpersonal = pVendId
       AND z.tipogrupo	= 7
       AND z.estado	= 1
       AND ROWNUM	= 1;
    RETURN cListaPrecio_canal;
  EXCEPTION
    WHEN OTHERS THEN
      RETURN NULL;
  END f_get_lista_precio_canal;
  -- 1. CLIENTES
  PROCEDURE p_sync_clientes(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_clientes');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de clientes exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select * from (
	select distinct decode(t.estado,1,'C','P') TIPO_CLIE,
	  e.idempresa EMPRESA_ID,
	  nvl(rv.idsucu, pSucursalId) SUCURSAL_ID,
	  e.idcodprovcli CLIENTE_ID,
	  e.codprovcli CLIENTE_CODIGO,
	  t.razonsoc RAZON_SOCIAL,
	  replace(trim(t.nrodociden),'''') NRO_DOCUMENTO,
	  replace(trim(t.ruc),'''') NRO_RUC,
	  regexp_replace(d.direccion,'[^A-Za-z0-9AEIOUaeiou ]','') DIRECCION,
	  r.idrutavta RUTA_ID,
	  d.iddir DIRE_ENTREGA_ID,
	  replace(regexp_replace(trim(d.direccion),'[^A-Za-z0-9AEIOUaeiou ]',''),'''') DIRE_ENTREGA,
	  regexp_replace(g.descripcion,'[^A-Za-z0-9AEIOUaeiou ]','') GIRO_NEGOCIO,
	  decode(nvl(d.latitud,0)+nvl(d.longitud,0),0,0,1) FLAG_MAPEADO,
	  nvl(e.idcondivta,0) COND_VENTA_ID,
	  cv.descripcion COND_VENTA,
	  nvl(nvl(e.idlpreciovta,r.idlistapre),0) LISTA_PRECIO_ID,
	  lp.descripcion LISTA_PRECIO,
	  rv.idvende VENDEDOR_ID,
	  nvl(d.longitud,0) LONGITUD,
	  nvl(d.latitud,0) LATITUD,
	  t.telefono1 TELEFONO1,
	  t.telefono2 TELEFONO2,
	  t.mail EMAIL,
	  999 SECUENCIA,
	  row_number() over(partition by rtrim(d.idcodprovcli) order by rtrim(d.idcodprovcli)) RANK_2,
	  r.categoria_vta CATEGORIA,
	  r.pareto_vta PARETO,
	  r.idhora_despa HORA_DESPACHO,
	  nvl(r.ticket_prom,0) TICKET_PROMEDIO,
	  nvl(e.saldocred_cli,0) AS SALDO,
	  nvl(e.limitecred_cli,0) AS LINEA_CREDITO
	from provclie_empresa e
	  join provclie t on e.idcodprovcli=t.idcodprovcli and e.idcompany=t.idcompany and t.estado in (1,9)
	  left join provclie_direc d on e.idcodprovcli=d.idcodprovcli and e.idcompany=d.idcompany and d.estado=1
	  left join provclie_rutavta r on (e.idcodprovcli=r.idcodprovcli and d.iddir=r.iddir and e.idempresa=r.idempresa and r.estado=1)
	  left join rutavta rv on r.idrutavta=rv.idrutavta and r.idempresa=rv.idempresa and rv.estado=1
	  left join gironeg g on d.gironeg_id=g.idgirneg and d.idcompany=g.idcompany
	  left join condivta cv on e.idcondivta=cv.idcondivta and e.idempresa=cv.idempresa and cv.estado=1
	  left join listaprecio lp on e.idlpreciovta=lp.idlprecio and e.idempresa=lp.idempresa and lp.estado=1
	where e.idempresa=pEmpresaId
	  and e.idcompany=pCompanyId
	  and e.estado=1
	  and (nvl(pPuntoVta, 1)=1 or rv.idvende=pVendId)
      ) X
      where X.RANK_2=1
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('sucursal_id', r.SUCURSAL_ID);
      apex_json.write('tipo_clie', r.TIPO_CLIE);
      apex_json.write('cliente_id', r.CLIENTE_ID);
      apex_json.write('cliente_codigo', r.CLIENTE_CODIGO);
      apex_json.write('razon_social', r.RAZON_SOCIAL);
      apex_json.write('nro_documento', r.NRO_DOCUMENTO);
      apex_json.write('nro_ruc', r.NRO_RUC);
      apex_json.write('direccion', r.DIRECCION);
      apex_json.write('ruta_id', r.RUTA_ID);
      apex_json.write('dire_entrega_id', r.DIRE_ENTREGA_ID);
      apex_json.write('dire_entrega', r.DIRE_ENTREGA);
      apex_json.write('giro_negocio', r.GIRO_NEGOCIO);
      apex_json.write('flag_mapeado', r.FLAG_MAPEADO);
      apex_json.write('cond_venta_id', r.COND_VENTA_ID);
      apex_json.write('cond_venta', r.COND_VENTA);
      apex_json.write('lista_precio_id', r.LISTA_PRECIO_ID);
      apex_json.write('lista_precio', r.LISTA_PRECIO);
      apex_json.write('vendedor_id', r.VENDEDOR_ID);
      apex_json.write('longitud', r.LONGITUD);
      apex_json.write('latitud', r.LATITUD);
      apex_json.write('telefono1', r.TELEFONO1);
      apex_json.write('telefono2', r.TELEFONO2);
      apex_json.write('email', r.EMAIL);
      apex_json.write('secuencia', r.SECUENCIA);
      apex_json.write('categoria', r.CATEGORIA);
      apex_json.write('pareto', r.PARETO);
      apex_json.write('hora_despacho', r.HORA_DESPACHO);
      apex_json.write('ticket_promedio', r.TICKET_PROMEDIO);
      apex_json.write('saldo', r.SALDO);
      apex_json.write('linea_credito', r.LINEA_CREDITO);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_clientes', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_clientes: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_clientes;
  -- 2. PRODUCTOS
  PROCEDURE p_sync_productos(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  cListaPrecio_canal VARCHAR2(300) := '';
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_productos');
    cListaPrecio_canal := f_get_lista_precio_canal(pEmpresaId, pVendId);
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de productos exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select distinct e.idempresa EMPRESA_ID,
	a.idprodu PRODUCTO_ID,
	replace(e.idundpre_vta,'''') PRESENTACION_ID,
	replace(a.codprod,'''') PRODUCTO_CODIGO,
	replace(a.nombreprod,'''') PRODUCTO_DESCRIP,
	coalesce(sg.descripcion, g.descripcion, cat.descripcion, 'GENERAL') AS SUBGRUPO_DESCRIP,
	upper(replace(trim(uv.upre_descripcion),'''')) PRESENTACION_DESCRIP,
	nvl(uc.undpre,1) UNID_COMPRA,
	a.tipoprod TIPO_PRODUCTO,
	uv.undpre UNID_VENTA,
	uv.flagfraccion TIPO_FRACCION,
	decode(uv.flagfraccion,'C',0.25,'M',0.50,'T',0.001,1) UNID_MININA_VENTA,
	upper(uv.upre_descripcion) UNID_VENTA_DESCRIP,
	nvl(a.flag_pesable,0) PESABLE,
	nvl(uv.peso,1) PESO,
	decode(a.pathimage,null,'',a.pathimage) PATH_IMAGE,
	e.idundpre_compra PRESENTACION_ID_COMPRA,
	upper(replace(trim(uc.upre_descripcion),'''')) PRESENTACION_DESCRIP_COMPRA,
	nvl(uc.peso,1) PESO_COMPRA
      from product a
	join produc_empre e on a.idprodu=e.idprodu and pEmpresaId=e.idempresa and e.estado=1
	left join subgrupoprod sg on a.idsubgrupo=sg.idsubgrupo and a.idcompany=sg.idcompany and sg.estado=1
	left join grupoprod g on a.idgrupo=g.idgrupo and a.idcompany=g.idcompany and g.estado=1
	left join categoria cat on a.idcategoria=cat.idcategoria and a.idcompany=cat.idcompany and cat.estado=1
	left join produc_upre uc on e.idundpre_compra=uc.idpresen and e.idprodu=uc.idprodu and e.idcompany=uc.idcompany and uc.estado=1
	left join produc_upre uv on e.idundpre_vta=uv.idpresen and e.idprodu=uv.idprodu and e.idcompany=uv.idcompany and uv.estado=1
      where a.idcompany=pCompanyId
	and a.idprodu in (select pr.idprodu from precios pr
			  where pr.idempresa=pEmpresaId
			  and (pPuntoVta = 1 or cListaPrecio_canal is null or cListaPrecio_canal like '%'||ltrim(to_char(pr.idlprecio))||'%')
			  and pr.estado=1
			 )
	and a.estado=1
	and a.tipoprod=1
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('producto_codigo', r.PRODUCTO_CODIGO);
      apex_json.write('producto_descrip', r.PRODUCTO_DESCRIP);
      apex_json.write('subgrupo_descrip', r.SUBGRUPO_DESCRIP);
      apex_json.write('presentacion_descrip', r.PRESENTACION_DESCRIP);
      apex_json.write('unid_compra', r.UNID_COMPRA);
      apex_json.write('tipo_producto', r.TIPO_PRODUCTO);
      apex_json.write('unid_venta', r.UNID_VENTA);
      apex_json.write('tipo_fraccion', r.TIPO_FRACCION);
      apex_json.write('unid_minina_venta', r.UNID_MININA_VENTA);
      apex_json.write('unid_venta_descrip', r.UNID_VENTA_DESCRIP);
      apex_json.write('pesable', r.PESABLE);
      apex_json.write('peso', r.PESO);
      apex_json.write('path_image', r.PATH_IMAGE);
      apex_json.write('presentacion_id_compra', r.PRESENTACION_ID_COMPRA);
      apex_json.write('presentacion_descrip_compra', r.PRESENTACION_DESCRIP_COMPRA);
      apex_json.write('peso_compra', r.PESO_COMPRA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_productos', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_productos: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_productos;
  -- 3. PRESENTACIONES
  PROCEDURE p_sync_presentaciones(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_presentaciones');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de presentaciones exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select distinct e.idempresa EMPRESA_ID,
	a.idprodu PRODUCTO_ID,
	replace(uv.idpresen,'''') PRESENTACION_ID,
	uv.undpre FACTOR,
	upper(uv.upre_descripcion) FORMATO
      from product a
	join produc_empre e on a.idprodu=e.idprodu and e.estado=1
	join produc_upre uv on e.idundpre_vta=uv.idpresen and e.idprodu=uv.idprodu and e.idcompany=uv.idcompany and uv.estado=1
      where a.idcompany=pCompanyId and a.estado=1 and a.tipoprod=1
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('factor', r.FACTOR);
      apex_json.write('formato', r.FORMATO);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_presentaciones', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_presentaciones: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_presentaciones;
  -- 4. PRECIOS
  PROCEDURE p_sync_precios(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
    cListaPrecio_canal VARCHAR2(300) := '';
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_precios');
    cListaPrecio_canal := f_get_lista_precio_canal(pEmpresaId, pVendId);
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de precios exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select p.idempresa EMPRESA_ID,
	p.idprodu PRODUCTO_ID,
	p.idpresen PRESENTACION_ID,
	p.idlprecio LISTA_ID,
	round(p.pventa_conta,4) PRECIO_CONTADO,
	round(nvl(p.pventa, p.pventa_conta),4) PRECIO_CREDITO,
	nvl(p.dct_conta,0) DSCTO_CONTADO,
	nvl(p.dct_cred,0) DSCTO_CREDITO,
	nvl(p.idmoneda, 'PEN') IDMONEDA
      from precios p
	join produc_empre a on p.idprodu=a.idprodu and p.idempresa=a.idempresa and a.estado=1
	join product pr on p.idprodu=pr.idprodu and p.idcompany=pr.idcompany and pr.estado=1
	join produc_upre pu on pu.idpresen=p.idpresen and pu.idprodu=p.idprodu and pu.idcompany=p.idcompany
      where p.idempresa=pEmpresaId
	and p.idcompany=pCompanyId
	and p.estado=1
	and pr.tipoprod=1
	and nvl(p.pventa,0)>0
	and (pPuntoVta = 1 or cListaPrecio_canal is null or cListaPrecio_canal like '%'||ltrim(to_char(p.idlprecio))||'%')
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('lista_id', r.LISTA_ID);
      apex_json.write('precio_contado', r.PRECIO_CONTADO);
      apex_json.write('precio_credito', r.PRECIO_CREDITO);
      apex_json.write('dscto_contado', r.DSCTO_CONTADO);
      apex_json.write('dscto_credito', r.DSCTO_CREDITO);
      apex_json.write('idmoneda', r.IDMONEDA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_precios', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_precios: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_precios;
  -- 5. STOCK
  PROCEDURE p_sync_stock(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_stock');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de stock exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select
	s.idempresa EMPRESA_ID,
	s.idprodu PRODUCTO_ID,
	e.idundpre_vta PRESENTACION_ID,
	round(sum(pack_stocks.f_conver_stock_undpre(e.idcompany,e.idempresa,e.idprodu,idundpre_vta,(nvl(s.stk_fisico,0)-abs(nvl(s.stk_reserva,0))))),3) STOCK,
	su.idalma_group ALMACEN_ID,
	al.codalmacen ALMACEN_CODIGO,
	NVL(al.color_alma,'#ffffff') ALMACEN_COLOR
      from stock s
	left join stock_status st on s.idprodu=st.idprodu and s.idempresa=st.idempresa and s.idalma=st.idalma and s.idubica=st.idubica
	join produc_empre e on s.idprodu=e.idprodu and s.idempresa=e.idempresa and e.estado=1
	join alma_suc su on s.idalma=su.idalma and s.idempresa=su.idempresa and su.estado=1
	join almacen al on s.idalma=al.idalma and s.idempresa=al.idempresa and al.flagvta=1 and NVL(al.tipoalma, 1)=1
      where s.idempresa=pEmpresaId
	and s.idcompany=pCompanyId
	and su.idsucu=pSucursalId
	and (nvl(s.stk_fisico,0)-abs(nvl(s.stk_reserva,0)))>0
	and nvl(st.flag_estado,1)=1
      group by s.idempresa, s.idprodu, e.idundpre_vta, su.idalma_group, al.codalmacen, al.color_alma
      order by s.idprodu
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('stock', r.STOCK);
      apex_json.write('almacen_id', r.ALMACEN_ID);
      apex_json.write('almacen_codigo', r.ALMACEN_CODIGO);
      apex_json.write('almacen_color', r.ALMACEN_COLOR);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_stock', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_stock: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_stock;

  -- 6. ALMACENES (Filtrado estricto: sucursal activa, flagvta=1 y tipoalma=1)
  PROCEDURE p_sync_almacenes(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_almacenes');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de almacenes exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select al.idalma IDALMA, al.codalmacen CODALMACEN, al.nombre NOMBRE, NVL(al.color_alma,'#4CAF50') COLOR_ALMA, al.flagvta FLAGVTA, NVL(al.tipoalma, 1) TIPOALMA, NVL(al.docvta_auto, '') DOCVTA_AUTO, al.estado ESTADO, al.idcompany IDCOMPANY, al.idempresa IDEMPRESA
      from almacen al
      join alma_suc su on al.idalma=su.idalma and al.idempresa=su.idempresa and su.estado=1
      where al.idcompany=pCompanyId and al.idempresa=pEmpresaId and al.estado=1
	and su.idsucu=pSucursalId
	and al.flagvta=1 and NVL(al.tipoalma, 1)=1
      order by NVL(su.order_prio, 1) asc, al.idalma asc
    ) LOOP
      apex_json.open_object;
      apex_json.write('idalma', r.IDALMA);
      apex_json.write('codalmacen', r.CODALMACEN);
      apex_json.write('nombre', r.NOMBRE);
      apex_json.write('color_alma', r.COLOR_ALMA);
      apex_json.write('flagvta', r.FLAGVTA);
      apex_json.write('tipoalma', r.TIPOALMA);
      apex_json.write('docvta_auto', r.DOCVTA_AUTO);
      apex_json.write('estado', r.ESTADO);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('idempresa', r.IDEMPRESA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_almacenes', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_almacenes: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_almacenes;

  -- 7. ALMA_SUC (ALMACEN SUCURSAL - Filtrado estricto sucursal y almacenes de venta)
  PROCEDURE p_sync_alma_suc(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_alma_suc');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de alma_suc exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select t.idalma IDALMA, t.idsucu IDSUCU, NVL(t.idalma_group, t.idalma) IDALMA_GROUP, NVL(t.order_prio, 1) ORDER_PRIO, t.estado ESTADO, t.idcompany IDCOMPANY, t.idempresa IDEMPRESA
      from alma_suc t
      join almacen al on t.idalma=al.idalma and t.idempresa=al.idempresa and al.estado=1
      where t.idcompany=pCompanyId and t.idempresa=pEmpresaId and t.estado=1
	and t.idsucu=pSucursalId
	and al.flagvta=1 and NVL(al.tipoalma, 1)=1
      order by NVL(t.order_prio, 1) asc, t.idalma asc
    ) LOOP
      apex_json.open_object;
      apex_json.write('idalma', r.IDALMA);
      apex_json.write('idsucu', r.IDSUCU);
      apex_json.write('idalma_group', r.IDALMA_GROUP);
      apex_json.write('order_prio', r.ORDER_PRIO);
      apex_json.write('estado', r.ESTADO);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('idempresa', r.IDEMPRESA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_alma_suc', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_alma_suc: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_alma_suc;
  -- 8. TIPO DE CAMBIO
  PROCEDURE p_sync_tipo_cambio(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_tipo_cambio');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de tipo de cambio exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select idmone IDMONE, to_char(fecha, 'YYYY-MM-DD') FECHA, tcambio_compra TCAMBIO_COMPRA, tcambio_venta TCAMBIO_VENTA, estado ESTADO, pCompanyId IDCOMPANY, pEmpresaId IDEMPRESA
      from tipocambio
      where estado=1
	and ( (idcompany=pCompanyId and idempresa=pEmpresaId) or not exists (select 1 from tipocambio where idcompany=pCompanyId and idempresa=pEmpresaId and estado=1) )
	and trunc(fecha) = (select max(trunc(fecha)) from tipocambio where estado=1 and ((idcompany=pCompanyId and idempresa=pEmpresaId) or not exists (select 1 from tipocambio where idcompany=pCompanyId and idempresa=pEmpresaId and estado=1)))
	and rownum = 1
    ) LOOP
      apex_json.open_object;
      apex_json.write('idmone', r.IDMONE);
      apex_json.write('fecha', r.FECHA);
      apex_json.write('tcambio_compra', r.TCAMBIO_COMPRA);
      apex_json.write('tcambio_venta', r.TCAMBIO_VENTA);
      apex_json.write('estado', r.ESTADO);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('idempresa', r.IDEMPRESA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_tipo_cambio', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_tipo_cambio: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_tipo_cambio;
  -- 9. LISTAPRECIO
  PROCEDURE p_sync_listaprecio(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
    cListaPrecio_canal VARCHAR2(300) := '';
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_listaprecio');
    cListaPrecio_canal := f_get_lista_precio_canal(pEmpresaId, pVendId);
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de listaprecio exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select l.idempresa EMPRESA_ID, l.idlprecio LISTA_ID, replace(trim(l.descripcion),'''') DESCRIPCION
      from listaprecio l
      where l.idempresa=pEmpresaId and l.idcompany=pCompanyId and l.estado=1
	    and (pPuntoVta=1 or (cListaPrecio_canal is null or cListaPrecio_canal like '%'||ltrim(to_char(l.idlprecio))||'%'))
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('lista_id', r.LISTA_ID);
      apex_json.write('descripcion', r.DESCRIPCION);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_listaprecio', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_listaprecio: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_listaprecio;
  -- 10. CONDIVTA (CONDICION DE VENTA)
  PROCEDURE p_sync_condivta(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_condivta');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de condivta exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select cv.idempresa EMPRESA_ID, cv.idcondivta CONDVTA_ID, replace(trim(cv.descripcion),'''') DESCRIPCION
      from condivta cv
      where cv.idempresa=pEmpresaId and cv.idcompany=pCompanyId and cv.estado=1
      order by cv.descripcion
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('condvta_id', r.CONDVTA_ID);
      apex_json.write('descripcion', r.DESCRIPCION);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_condivta', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_condivta: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_condivta;
  -- 11. BANCOS
  PROCEDURE p_sync_bancos(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_bancos');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de bancos exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select t1.idempresa EMPRESA_ID, t1.idbanco BANCO_ID, t1.nombre DESCRIPCION
      from banco t1
      where t1.idempresa=pEmpresaId and t1.idcompany=pCompanyId and t1.estado=1
	and t1.idbanco in (select distinct cb.idbanco from ctasban cb where cb.idempresa=pEmpresaId and cb.idcompany=pCompanyId and cb.estado=1)
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('banco_id', r.BANCO_ID);
      apex_json.write('descripcion', r.DESCRIPCION);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_bancos', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_bancos: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_bancos;
  -- 12. CTASBAN (CUENTAS BANCARIAS)
  PROCEDURE p_sync_ctasban(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_ctasban');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de ctasban exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select cb.idempresa EMPRESA_ID, cb.idbanco BANCO_ID, cb.nroctaban NRO_CTA
      from ctasban cb
      where cb.idempresa=pEmpresaId and cb.idcompany=pCompanyId and cb.estado=1
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('banco_id', r.BANCO_ID);
      apex_json.write('nro_cta', r.NRO_CTA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_ctasban', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_ctasban: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_ctasban;
  -- 13. GIROS DE NEGOCIO
  PROCEDURE p_sync_giros(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_giros');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de giros exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select g.idgirneg GIRO_ID, g.descripcion DESCRIPCION
      from gironeg g
      where g.estado=1 and g.idcompany=pCompanyId
      order by 1
    ) LOOP
      apex_json.open_object;
      apex_json.write('giro_id', r.GIRO_ID);
      apex_json.write('descripcion', r.DESCRIPCION);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_giros', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_giros: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_giros;
  -- 14. DISTRITOS
  PROCEDURE p_sync_distritos(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_distritos');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de distritos exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select t.ubigeo_id DISTRITO_ID, '' CODIGO_POSTAL, t.ubigeo_dist DISTRITO, t.ubigeo_prov PROVINCIA
      from sunat_ubigeo t
      where t.ubigeo_estado=1 and t.ubigeo_prov IN ('LIMA','HUARAL')
      order by 3
    ) LOOP
      apex_json.open_object;
      apex_json.write('distrito_id', r.DISTRITO_ID);
      apex_json.write('codigo_postal', r.CODIGO_POSTAL);
      apex_json.write('distrito', r.DISTRITO);
      apex_json.write('provincia', r.PROVINCIA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_distritos', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_distritos: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_distritos;
  -- PROCEDIMIENTO ANTERIOR (WRAPPER DE RETORNO GLOBAL CON PRECIOS CORREGIDOS)
  PROCEDURE p_sincronizar_json(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
    cListaPrecio_canal VARCHAR2(300) := '';
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sincronizar_json');
    cListaPrecio_canal := f_get_lista_precio_canal(pEmpresaId, pVendId);
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion exitosa.');
    apex_json.open_object('data');
    -- Clientes
    apex_json.open_array('clientes');
    FOR r IN (
      select * from (
	select distinct decode(t.estado,1,'C','P') TIPO_CLIE,
	  e.idempresa EMPRESA_ID,
	  nvl(rv.idsucu, pSucursalId) SUCURSAL_ID,
	  e.idcodprovcli CLIENTE_ID,
	  e.codprovcli CLIENTE_CODIGO,
	  t.razonsoc RAZON_SOCIAL,
	  replace(trim(t.nrodociden),'''') NRO_DOCUMENTO,
	  replace(trim(t.ruc),'''') NRO_RUC,
	  regexp_replace(d.direccion,'[^A-Za-z0-9AEIOUaeiou ]','') DIRECCION,
	  r.idrutavta RUTA_ID,
	  d.iddir DIRE_ENTREGA_ID,
	  replace(regexp_replace(trim(d.direccion),'[^A-Za-z0-9AEIOUaeiou ]',''),'''') DIRE_ENTREGA,
	  regexp_replace(g.descripcion,'[^A-Za-z0-9AEIOUaeiou ]','') GIRO_NEGOCIO,
	  decode(nvl(d.latitud,0)+nvl(d.longitud,0),0,0,1) FLAG_MAPEADO,
	  nvl(e.idcondivta,0) COND_VENTA_ID,
	  cv.descripcion COND_VENTA,
	  nvl(nvl(e.idlpreciovta,r.idlistapre),0) LISTA_PRECIO_ID,
	  lp.descripcion LISTA_PRECIO,
	  rv.idvende VENDEDOR_ID,
	  nvl(d.longitud,0) LONGITUD,
	  nvl(d.latitud,0) LATITUD,
	  t.telefono1 TELEFONO1,
	  t.telefono2 TELEFONO2,
	  t.mail EMAIL,
	  999 SECUENCIA,
	  row_number() over(partition by rtrim(d.idcodprovcli) order by rtrim(d.idcodprovcli)) RANK_2,
	  r.categoria_vta CATEGORIA,
	  r.pareto_vta PARETO,
	  r.idhora_despa HORA_DESPACHO,
	  nvl(r.ticket_prom,0) TICKET_PROMEDIO,
	  nvl(e.saldocred_cli,0) AS SALDO,
	  nvl(e.limitecred_cli,0) AS LINEA_CREDITO
	from provclie_empresa e
	  join provclie t on e.idcodprovcli=t.idcodprovcli and e.idcompany=t.idcompany and t.estado in (1,9)
	  join provclie_direc d on e.idcodprovcli=d.idcodprovcli and e.idcompany=d.idcompany and d.estado=1
	  join provclie_rutavta r on (e.idcodprovcli=r.idcodprovcli and d.iddir=r.iddir and e.idempresa=r.idempresa and r.estado=1)
	  join rutavta rv on r.idrutavta=rv.idrutavta and r.idempresa=rv.idempresa and rv.estado=1
	  left join gironeg g on d.gironeg_id=g.idgirneg and d.idcompany=g.idcompany
	  left join condivta cv on e.idcondivta=cv.idcondivta and e.idempresa=cv.idempresa and cv.estado=1
	  left join listaprecio lp on e.idlpreciovta=lp.idlprecio and e.idempresa=lp.idempresa and lp.estado=1
	where e.idempresa=pEmpresaId
	  and e.idcompany=pCompanyId
	  and e.estado=1
	  and (pPuntoVta=1 or rv.idvende=pVendId)
      ) X
      where X.RANK_2=1
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('sucursal_id', r.SUCURSAL_ID);
      apex_json.write('tipo_clie', r.TIPO_CLIE);
      apex_json.write('cliente_id', r.CLIENTE_ID);
      apex_json.write('cliente_codigo', r.CLIENTE_CODIGO);
      apex_json.write('razon_social', r.RAZON_SOCIAL);
      apex_json.write('nro_documento', r.NRO_DOCUMENTO);
      apex_json.write('nro_ruc', r.NRO_RUC);
      apex_json.write('direccion', r.DIRECCION);
      apex_json.write('ruta_id', r.RUTA_ID);
      apex_json.write('dire_entrega_id', r.DIRE_ENTREGA_ID);
      apex_json.write('dire_entrega', r.DIRE_ENTREGA);
      apex_json.write('giro_negocio', r.GIRO_NEGOCIO);
      apex_json.write('flag_mapeado', r.FLAG_MAPEADO);
      apex_json.write('cond_venta_id', r.COND_VENTA_ID);
      apex_json.write('cond_venta', r.COND_VENTA);
      apex_json.write('lista_precio_id', r.LISTA_PRECIO_ID);
      apex_json.write('lista_precio', r.LISTA_PRECIO);
      apex_json.write('vendedor_id', r.VENDEDOR_ID);
      apex_json.write('longitud', r.LONGITUD);
      apex_json.write('latitud', r.LATITUD);
      apex_json.write('telefono1', r.TELEFONO1);
      apex_json.write('telefono2', r.TELEFONO2);
      apex_json.write('email', r.EMAIL);
      apex_json.write('secuencia', r.SECUENCIA);
      apex_json.write('categoria', r.CATEGORIA);
      apex_json.write('pareto', r.PARETO);
      apex_json.write('hora_despacho', r.HORA_DESPACHO);
      apex_json.write('ticket_promedio', r.TICKET_PROMEDIO);
      apex_json.write('saldo', r.SALDO);
      apex_json.write('linea_credito', r.LINEA_CREDITO);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Productos
    apex_json.open_array('productos');
    FOR r IN (
      select distinct e.idempresa EMPRESA_ID,
	a.idprodu PRODUCTO_ID,
	replace(e.idundpre_vta,'''') PRESENTACION_ID,
	replace(a.codprod,'''') PRODUCTO_CODIGO,
	replace(a.nombreprod,'''') PRODUCTO_DESCRIP,
	coalesce(sg.descripcion, g.descripcion, cat.descripcion, 'GENERAL') AS SUBGRUPO_DESCRIP,
	upper(replace(trim(uv.upre_descripcion),'''')) PRESENTACION_DESCRIP,
	nvl(uc.undpre,1) UNID_COMPRA,
	a.tipoprod TIPO_PRODUCTO,
	uv.undpre UNID_VENTA,
	uv.flagfraccion TIPO_FRACCION,
	decode(uv.flagfraccion,'C',0.25,'M',0.50,'T',0.001,1) UNID_MININA_VENTA,
	upper(uv.upre_descripcion) UNID_VENTA_DESCRIP,
	nvl(a.flag_pesable,0) PESABLE,
	nvl(uv.peso,1) PESO,
	decode(a.pathimage,null,'',a.pathimage) PATH_IMAGE,
	e.idundpre_compra PRESENTACION_ID_COMPRA,
	upper(replace(trim(uc.upre_descripcion),'''')) PRESENTACION_DESCRIP_COMPRA,
	nvl(uc.peso,1) PESO_COMPRA
      from product a
	join produc_empre e on a.idprodu=e.idprodu and pEmpresaId=e.idempresa and e.estado=1
	left join subgrupoprod sg on a.idsubgrupo=sg.idsubgrupo and a.idcompany=sg.idcompany and sg.estado=1
	left join grupoprod g on a.idgrupo=g.idgrupo and a.idcompany=g.idcompany and g.estado=1
	left join categoria cat on a.idcategoria=cat.idcategoria and a.idcompany=cat.idcompany and cat.estado=1
	left join produc_upre uc on e.idundpre_compra=uc.idpresen and e.idprodu=uc.idprodu and e.idcompany=uc.idcompany and uc.estado=1
	left join produc_upre uv on e.idundpre_vta=uv.idpresen and e.idprodu=uv.idprodu and e.idcompany=uv.idcompany and uv.estado=1
      where a.idcompany=pCompanyId
	and a.idprodu in (select pr.idprodu from precios pr
			  where pr.idempresa=pEmpresaId
			  and (pPuntoVta = 1 or cListaPrecio_canal is null or cListaPrecio_canal like '%'||ltrim(to_char(pr.idlprecio))||'%')
			  and pr.estado=1
			 )
	and a.estado=1
	and a.tipoprod=1
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('producto_codigo', r.PRODUCTO_CODIGO);
      apex_json.write('producto_descrip', r.PRODUCTO_DESCRIP);
      apex_json.write('subgrupo_descrip', r.SUBGRUPO_DESCRIP);
      apex_json.write('presentacion_descrip', r.PRESENTACION_DESCRIP);
      apex_json.write('unid_compra', r.UNID_COMPRA);
      apex_json.write('tipo_producto', r.TIPO_PRODUCTO);
      apex_json.write('unid_venta', r.UNID_VENTA);
      apex_json.write('tipo_fraccion', r.TIPO_FRACCION);
      apex_json.write('unid_minina_venta', r.UNID_MININA_VENTA);
      apex_json.write('unid_venta_descrip', r.UNID_VENTA_DESCRIP);
      apex_json.write('pesable', r.PESABLE);
      apex_json.write('peso', r.PESO);
      apex_json.write('path_image', r.PATH_IMAGE);
      apex_json.write('presentacion_id_compra', r.PRESENTACION_ID_COMPRA);
      apex_json.write('presentacion_descrip_compra', r.PRESENTACION_DESCRIP_COMPRA);
      apex_json.write('peso_compra', r.PESO_COMPRA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Presentaciones
    apex_json.open_array('productos_presentaciones');
    FOR r IN (
      select distinct e.idempresa EMPRESA_ID,
	a.idprodu PRODUCTO_ID,
	replace(uv.idpresen,'''') PRESENTACION_ID,
	uv.undpre FACTOR,
	upper(uv.upre_descripcion) FORMATO
      from product a
	join produc_empre e on a.idprodu=e.idprodu and e.estado=1
	join produc_upre uv on e.idundpre_vta=uv.idpresen and e.idprodu=uv.idprodu and e.idcompany=uv.idcompany and uv.estado=1
      where a.idcompany=pCompanyId and a.estado=1 and a.tipoprod=1
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('factor', r.FACTOR);
      apex_json.write('formato', r.FORMATO);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Precios (Con el filtro de canal aplicado)
    apex_json.open_array('precios');
    FOR r IN (
      select p.idempresa EMPRESA_ID,
	p.idprodu PRODUCTO_ID,
	p.idpresen PRESENTACION_ID,
	p.idlprecio LISTA_ID,
	round(p.pventa_conta,4) PRECIO_CONTADO,
	round(nvl(p.pventa, p.pventa_conta),4) PRECIO_CREDITO,
	nvl(p.dct_conta,0) DSCTO_CONTADO,
	nvl(p.dct_cred,0) DSCTO_CREDITO,
	nvl(p.idmoneda, 'PEN') IDMONEDA
      from precios p
	join produc_empre a on p.idprodu=a.idprodu and p.idempresa=a.idempresa and a.estado=1
	join product pr on p.idprodu=pr.idprodu and p.idcompany=pr.idcompany and pr.estado=1
	join produc_upre pu on pu.idpresen=p.idpresen and pu.idprodu=p.idprodu and pu.idcompany=p.idcompany
      where p.idempresa=pEmpresaId
	and p.idcompany=pCompanyId
	and p.estado=1
	and pr.tipoprod=1
	and nvl(p.pventa,0)>0
	and (pPuntoVta = 1 or cListaPrecio_canal is null or cListaPrecio_canal like '%'||ltrim(to_char(p.idlprecio))||'%')
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('lista_id', r.LISTA_ID);
      apex_json.write('precio_contado', r.PRECIO_CONTADO);
      apex_json.write('precio_credito', r.PRECIO_CREDITO);
      apex_json.write('dscto_contado', r.DSCTO_CONTADO);
      apex_json.write('dscto_credito', r.DSCTO_CREDITO);
      apex_json.write('idmoneda', r.IDMONEDA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Stock
    apex_json.open_array('stock');
    FOR r IN (
      select
	s.idempresa EMPRESA_ID,
	s.idprodu PRODUCTO_ID,
	e.idundpre_vta PRESENTACION_ID,
	round(sum(pack_stocks.f_conver_stock_undpre(e.idcompany,e.idempresa,e.idprodu,idundpre_vta,(nvl(s.stk_fisico,0)-abs(nvl(s.stk_reserva,0))))),3) STOCK,
	su.idalma_group ALMACEN_ID,
	al.codalmacen ALMACEN_CODIGO,
	NVL(al.color_alma,'#ffffff') ALMACEN_COLOR
      from stock s
	left join stock_status st on s.idprodu=st.idprodu and s.idempresa=st.idempresa and s.idalma=st.idalma and s.idubica=st.idubica
	join produc_empre e on s.idprodu=e.idprodu and s.idempresa=e.idempresa and e.estado=1
	join alma_suc su on s.idalma=su.idalma and s.idempresa=su.idempresa and su.estado=1
	join almacen al on s.idalma=al.idalma and s.idempresa=al.idempresa and al.flagvta=1 and NVL(al.tipoalma, 1)=1
      where s.idempresa=pEmpresaId
	and s.idcompany=pCompanyId
	and su.idsucu=pSucursalId
	and (nvl(s.stk_fisico,0)-abs(nvl(s.stk_reserva,0)))>0
	and nvl(st.flag_estado,1)=1
      group by s.idempresa, s.idprodu, e.idundpre_vta, su.idalma_group, al.codalmacen, al.color_alma
      order by s.idprodu
    ) LOOP
      apex_json.open_object;
      apex_json.write('empresa_id', r.EMPRESA_ID);
      apex_json.write('producto_id', r.PRODUCTO_ID);
      apex_json.write('presentacion_id', r.PRESENTACION_ID);
      apex_json.write('stock', r.STOCK);
      apex_json.write('almacen_id', r.ALMACEN_ID);
      apex_json.write('almacen_codigo', r.ALMACEN_CODIGO);
      apex_json.write('almacen_color', r.ALMACEN_COLOR);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Almacenes (Filtrado estricto por sucursal activa, flagvta=1 y tipoalma=1)
    apex_json.open_array('almacenes');
    FOR r IN (
      select al.idalma IDALMA, al.codalmacen CODALMACEN, al.nombre NOMBRE, NVL(al.color_alma,'#4CAF50') COLOR_ALMA, al.flagvta FLAGVTA, NVL(al.tipoalma, 1) TIPOALMA, NVL(al.docvta_auto, '') DOCVTA_AUTO, al.estado ESTADO, al.idcompany IDCOMPANY, al.idempresa IDEMPRESA
      from almacen al
      join alma_suc su on al.idalma=su.idalma and al.idempresa=su.idempresa and su.estado=1
      where al.idcompany=pCompanyId and al.idempresa=pEmpresaId and al.estado=1
	and su.idsucu=pSucursalId
	and al.flagvta=1 and NVL(al.tipoalma, 1)=1
      order by NVL(su.order_prio, 1) asc, al.idalma asc
    ) LOOP
      apex_json.open_object;
      apex_json.write('idalma', r.IDALMA);
      apex_json.write('codalmacen', r.CODALMACEN);
      apex_json.write('nombre', r.NOMBRE);
      apex_json.write('color_alma', r.COLOR_ALMA);
      apex_json.write('flagvta', r.FLAGVTA);
      apex_json.write('tipoalma', r.TIPOALMA);
      apex_json.write('docvta_auto', r.DOCVTA_AUTO);
      apex_json.write('estado', r.ESTADO);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('idempresa', r.IDEMPRESA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Alma_suc (Filtrado estricto por sucursal activa y almacenes de venta)
    apex_json.open_array('alma_suc');
    FOR r IN (
      select t.idalma IDALMA, t.idsucu IDSUCU, NVL(t.idalma_group, t.idalma) IDALMA_GROUP, NVL(t.order_prio, 1) ORDER_PRIO, t.estado ESTADO, t.idcompany IDCOMPANY, t.idempresa IDEMPRESA
      from alma_suc t
      join almacen al on t.idalma=al.idalma and t.idempresa=al.idempresa and al.estado=1
      where t.idcompany=pCompanyId and t.idempresa=pEmpresaId and t.estado=1
	and t.idsucu=pSucursalId
	and al.flagvta=1 and NVL(al.tipoalma, 1)=1
      order by NVL(t.order_prio, 1) asc, t.idalma asc
    ) LOOP
      apex_json.open_object;
      apex_json.write('idalma', r.IDALMA);
      apex_json.write('idsucu', r.IDSUCU);
      apex_json.write('idalma_group', r.IDALMA_GROUP);
      apex_json.write('order_prio', r.ORDER_PRIO);
      apex_json.write('estado', r.ESTADO);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('idempresa', r.IDEMPRESA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Tipo de cambio
    apex_json.open_array('tipo_cambio');
    FOR r IN (
      select idmone IDMONE, to_char(fecha, 'YYYY-MM-DD') FECHA, tcambio_compra TCAMBIO_COMPRA, tcambio_venta TCAMBIO_VENTA, estado ESTADO, idcompany IDCOMPANY, idempresa IDEMPRESA
      from tipocambio
      where idcompany=pCompanyId and idempresa=pEmpresaId and estado=1
	and trunc(fecha) = (select max(trunc(fecha)) from tipocambio where idcompany=pCompanyId and idempresa=pEmpresaId)
    ) LOOP
      apex_json.open_object;
      apex_json.write('idmone', r.IDMONE);
      apex_json.write('fecha', r.FECHA);
      apex_json.write('tcambio_compra', r.TCAMBIO_COMPRA);
      apex_json.write('tcambio_venta', r.TCAMBIO_VENTA);
      apex_json.write('estado', r.ESTADO);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('idempresa', r.IDEMPRESA);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    -- Codbarras
    apex_json.open_array('product_codbar');
    FOR r IN (
      select cb.idcodbar IDCODBAR, cb.codbar CODBAR, cb.idprodu IDPRODU, cb.idpresen IDPRESEN, cb.idcompany IDCOMPANY, cb.estado ESTADO
      from product_codbar cb
      join product p on cb.idprodu = p.idprodu and cb.idcompany = p.idcompany and p.estado = 1
      where cb.idcompany = pCompanyId and cb.estado = 1
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcodbar', r.IDCODBAR);
      apex_json.write('codbar', r.CODBAR);
      apex_json.write('idprodu', r.IDPRODU);
      apex_json.write('idpresen', r.IDPRESEN);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('estado', r.ESTADO);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- ========================================================================
    -- PROTOCOLO V2: CATALOGOS EXTENDIDOS PARA SINCRONIZACION LOCAL DEL BROKER
    -- ========================================================================

    -- A. EMPRESAS
    apex_json.open_array('empresas');
    FOR emp IN (
      SELECT e.idempresa, e.idcompany, e.razonsocial, e.ruc, e.direccion, e.ubigeo,
             NVL(e.idsucu_defa, pSucursalId) AS idsucu_defa, e.estado,
             NVL(e.monto_dni, 700) AS monto_dni
        FROM empresas e
       WHERE e.idcompany = pCompanyId
         AND (pEmpresaId IS NULL OR pEmpresaId = 0 OR e.idempresa = pEmpresaId)
         AND e.estado = 1
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcompany', emp.idcompany);
      apex_json.write('idempresa', emp.idempresa);
      apex_json.write('razonsocial', emp.razonsocial);
      apex_json.write('ruc', emp.ruc);
      apex_json.write('direccion', emp.direccion);
      apex_json.write('ubigeo', emp.ubigeo);
      apex_json.write('idsucu_defa', emp.idsucu_defa);
      apex_json.write('estado', emp.estado);
      apex_json.write('monto_dni', emp.monto_dni);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- B. SUCURSALES
    apex_json.open_array('sucursales');
    FOR suc IN (
      SELECT s.idsucu, s.idcompany, s.idempresa, s.nombresuc, s.idalma, s.idlprecio,
             s.idcondivta, s.idclie, NVL(s.idcaja_defa, 1) AS idcaja_defa,
             NVL(s.flag_ptovta, 1) AS flag_ptovta, NVL(s.flag_cobrar_pos, 1) AS flag_cobrar_pos,
             NVL(s.flag_modiprecio, 0) AS flag_modiprecio, NVL(s.flag_cambio_lp, 0) AS flag_cambio_lp,
             NVL(s.valida_stk, 1) AS valida_stk, s.estado,
             NVL(s.flag_genedoc_alma, 1) AS flag_genedoc_alma,
             s.serie_bol, s.serie_fac, s.serie_ped
        FROM sucursal s
       WHERE s.idcompany = pCompanyId
         AND s.idempresa = pEmpresaId
         AND s.idsucu = pSucursalId
         AND s.estado = 1
    ) LOOP
      apex_json.open_object;
      apex_json.write('idsucu', suc.idsucu);
      apex_json.write('idcompany', suc.idcompany);
      apex_json.write('idempresa', suc.idempresa);
      apex_json.write('nombresuc', suc.nombresuc);
      apex_json.write('idalma', suc.idalma);
      apex_json.write('idlprecio', suc.idlprecio);
      apex_json.write('idcondivta', suc.idcondivta);
      apex_json.write('idclie', suc.idclie);
      apex_json.write('idcaja_defa', suc.idcaja_defa);
      apex_json.write('flag_ptovta', suc.flag_ptovta);
      apex_json.write('flag_cobrar_pos', suc.flag_cobrar_pos);
      apex_json.write('flag_modiprecio', suc.flag_modiprecio);
      apex_json.write('flag_cambio_lp', suc.flag_cambio_lp);
      apex_json.write('valida_stk', suc.valida_stk);
      apex_json.write('estado', suc.estado);
      apex_json.write('flag_genedoc_alma', suc.flag_genedoc_alma);
      apex_json.write('serie_bol', suc.serie_bol);
      apex_json.write('serie_fac', suc.serie_fac);
      apex_json.write('serie_ped', suc.serie_ped);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- C. TIPOS DE DOCUMENTO
    apex_json.open_array('tipos_documento');
    FOR td IN (
      SELECT t.idcompany, t.idtdocu, t.codsunat, t.descripcion AS nombre, t.estado,
             CASE WHEN (t.codsunat IS NULL OR TRIM(t.codsunat) = '') AND (t.flagdocvta = 1 OR t.idtdocu IN (3, 30, 105, 132)) THEN 1 ELSE 0 END AS internal_control
        FROM tipodocumento t
       WHERE t.idcompany = pCompanyId
         AND t.estado = 1
         AND (t.flagdocvta = 1 OR t.idtdocu IN (3, 5, 12, 30, 105, 107, 114, 132))
       ORDER BY t.idtdocu
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcompany', td.idcompany);
      apex_json.write('idtdocu', td.idtdocu);
      apex_json.write('codsunat', td.codsunat);
      apex_json.write('nombre', td.nombre);
      apex_json.write('estado', td.estado);
      apex_json.write('internal_control', td.internal_control);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- D. DOCUMENT SERIES
    apex_json.open_array('document_series');
    FOR ds IN (
      SELECT n.idcompany, n.idempresa, NVL(n.idsucu, pSucursalId) AS idsucu,
             NVL(pPuntoVta, 1) AS idcaja, n.idtdocu, n.idnumf,
             n.numf_serie AS series_id, n.numf_estado AS estado
        FROM numefact n
       WHERE n.idcompany = pCompanyId
         AND n.idempresa = pEmpresaId
         AND (n.idsucu = pSucursalId OR n.idsucu IS NULL)
         AND n.numf_estado = 1
       ORDER BY n.idnumf
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcompany', ds.idcompany);
      apex_json.write('idempresa', ds.idempresa);
      apex_json.write('idsucu', ds.idsucu);
      apex_json.write('idcaja', ds.idcaja);
      apex_json.write('idtdocu', ds.idtdocu);
      apex_json.write('idnumf', ds.idnumf);
      apex_json.write('series_id', ds.series_id);
      apex_json.write('estado', ds.estado);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- E. UBICACIONES
    apex_json.open_array('ubicaciones');
    FOR ub IN (
      SELECT u.idcompany, u.idempresa, u.idalma, u.idubica, u.nombre, u.ordenmov, u.estado
        FROM alma_ubica u
       WHERE u.idcompany = pCompanyId
         AND u.idempresa = pEmpresaId
         AND u.estado = 1
         AND u.idalma IN (
           SELECT a.idalma FROM almacen a
            JOIN alma_suc s ON a.idalma = s.idalma AND a.idempresa = s.idempresa
           WHERE s.idsucu = pSucursalId AND s.estado = 1
         )
       ORDER BY u.idalma, u.ordenmov, u.idubica
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcompany', ub.idcompany);
      apex_json.write('idempresa', ub.idempresa);
      apex_json.write('idalma', ub.idalma);
      apex_json.write('idubica', ub.idubica);
      apex_json.write('nombre', ub.nombre);
      apex_json.write('ordenmov', ub.ordenmov);
      apex_json.write('estado', ub.estado);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- F. UBICACIONES_PRODUCTO
    apex_json.open_array('ubicaciones_producto');
    FOR up IN (
      SELECT ud.idcompany, ud.idempresa, ud.idprodu, ud.idalma, ud.idubica, ud.estado
        FROM produc_ubi_defa ud
       WHERE ud.idcompany = pCompanyId
         AND ud.idempresa = pEmpresaId
         AND ud.estado = 1
         AND ud.idalma IN (
           SELECT a.idalma FROM almacen a
            JOIN alma_suc s ON a.idalma = s.idalma AND a.idempresa = s.idempresa
           WHERE s.idsucu = pSucursalId AND s.estado = 1
         )
       ORDER BY ud.idprodu, ud.idalma
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcompany', up.idcompany);
      apex_json.write('idempresa', up.idempresa);
      apex_json.write('idprodu', up.idprodu);
      apex_json.write('idalma', up.idalma);
      apex_json.write('idubica', up.idubica);
      apex_json.write('estado', up.estado);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- G. WMS_STOCK
    apex_json.open_array('wms_stock');
    FOR ws IN (
      SELECT s.idcompany, s.idempresa, s.idprodu, s.idalma, s.idubica,
             NVL(TO_CHAR(s.idlote), '') AS lote_id,
             TO_CHAR(s.fecha_venci, 'YYYY-MM-DD') AS fecha_vencimiento,
             ROUND(GREATEST(0, NVL(s.stk_fisico, 0) - ABS(NVL(s.stk_reserva, 0))), 4) AS quantity
        FROM stock s
        LEFT JOIN stock_status st
          ON s.idprodu = st.idprodu AND s.idempresa = st.idempresa AND s.idalma = st.idalma AND s.idubica = st.idubica
       WHERE s.idcompany = pCompanyId
         AND s.idempresa = pEmpresaId
         AND s.idalma IN (
           SELECT a.idalma FROM almacen a
            JOIN alma_suc su ON a.idalma = su.idalma AND a.idempresa = su.idempresa
           WHERE su.idsucu = pSucursalId AND su.estado = 1
         )
         AND (NVL(s.stk_fisico, 0) - ABS(NVL(s.stk_reserva, 0))) > 0
         AND NVL(st.flag_estado, 1) = 1
       ORDER BY s.idprodu, s.idalma, s.idubica
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcompany', ws.idcompany);
      apex_json.write('idempresa', ws.idempresa);
      apex_json.write('idprodu', ws.idprodu);
      apex_json.write('idalma', ws.idalma);
      apex_json.write('idubica', ws.idubica);
      apex_json.write('lote_id', ws.lote_id);
      apex_json.write('fecha_vencimiento', ws.fecha_vencimiento);
      apex_json.write('quantity', ws.quantity);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;


    -- H. IDENTITY_DOCUMENT_TYPES (SUNAT Tabla 2 / Catalogo 06 / POS LOCAL_IDENTITY_TYPES)
    apex_json.open_array('identity_document_types');
    FOR idoc IN (
      SELECT pCompanyId AS idcompany, 1 AS idtipdoc, 'DNI' AS code, 'DNI' AS label, 8 AS min_length, 8 AS max_length, '^[0-9]{8}$' AS pattern, 1 AS estado, 'DNI' AS descripcion, 8 AS longitud, '1' AS codsunat, 'NATURAL' AS tipo_persona FROM dual UNION ALL
      SELECT pCompanyId AS idcompany, 6 AS idtipdoc, 'RUC' AS code, 'RUC' AS label, 11 AS min_length, 11 AS max_length, '^(10|20|15|16|17)[0-9]{9}$' AS pattern, 1 AS estado, 'RUC' AS descripcion, 11 AS longitud, '6' AS codsunat, 'JURIDICA_O_NATURAL' AS tipo_persona FROM dual UNION ALL
      SELECT pCompanyId AS idcompany, 4 AS idtipdoc, 'CE' AS code, 'Carnet de Extranjería' AS label, 4 AS min_length, 12 AS max_length, '^[A-Za-z0-9]{4,12}$' AS pattern, 1 AS estado, 'CARNET DE EXTRANJERIA' AS descripcion, 12 AS longitud, '4' AS codsunat, 'NATURAL' AS tipo_persona FROM dual UNION ALL
      SELECT pCompanyId AS idcompany, 7 AS idtipdoc, 'PAS' AS code, 'Pasaporte' AS label, 4 AS min_length, 12 AS max_length, '^[A-Za-z0-9]{4,12}$' AS pattern, 1 AS estado, 'PASAPORTE' AS descripcion, 12 AS longitud, '7' AS codsunat, 'NATURAL' AS tipo_persona FROM dual UNION ALL
      SELECT pCompanyId AS idcompany, 0 AS idtipdoc, 'SD' AS code, 'Doc. Trib. No Domiciliado' AS label, 1 AS min_length, 15 AS max_length, '^.*$' AS pattern, 1 AS estado, 'DOC.TRIB.NO.DOM' AS descripcion, 15 AS longitud, '0' AS codsunat, 'NO_DOMICILIADO' AS tipo_persona FROM dual
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcompany', idoc.idcompany);
      apex_json.write('idtipdoc', idoc.idtipdoc);
      apex_json.write('code', idoc.code);
      apex_json.write('label', idoc.label);
      apex_json.write('min_length', idoc.min_length);
      apex_json.write('max_length', idoc.max_length);
      apex_json.write('pattern', idoc.pattern);
      apex_json.write('estado', idoc.estado);
      apex_json.write('descripcion', idoc.descripcion);
      apex_json.write('longitud', idoc.longitud);
      apex_json.write('codsunat', idoc.codsunat);
      apex_json.write('tipo_persona', idoc.tipo_persona);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

  -- I. USER_CAJA (Permisos usuario - sucursal - caja para POS Offline)
  apex_json.open_array('user_caja');
  FOR uc IN (
    SELECT idusercaja, idcaja, iduser, idsucu, estado, idcompany, idempresa
      FROM fabrio.user_caja
     WHERE idcompany = pCompanyId
       AND idempresa = pEmpresaId
       AND estado = 1
     ORDER BY idusercaja
  ) LOOP
    apex_json.open_object;
    apex_json.write('idusercaja', uc.idusercaja);
    apex_json.write('idcaja', uc.idcaja);
    apex_json.write('iduser', uc.iduser);
    apex_json.write('idsucu', uc.idsucu);
    apex_json.write('estado', uc.estado);
    apex_json.write('idcompany', uc.idcompany);
    apex_json.write('idempresa', uc.idempresa);
    apex_json.close_object;
  END LOOP;
  apex_json.close_array;

  apex_json.close_object; -- close data
    apex_json.close_object; -- close root
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sincronizar_json', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sincronizar_json: ' || SQLERRM);
      apex_json.close_object;
  END p_sincronizar_json;
  -- SUCURSALES
  PROCEDURE p_get_sucursales(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER
  ) IS
    vLog VARCHAR2(4000);
  BEGIN
    vLog := 'pCompanyId:' || NVL(TO_CHAR(pCompanyId), 'NULL') ||
	    ' pEmpresaId:' || NVL(TO_CHAR(pEmpresaId), 'NULL');
    lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_get_sucursales', vLog, 'login');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sucursales recuperadas exitosamente.');
    apex_json.open_array('data');
    FOR r IN (
      SELECT
	t.idsucu,
	t.nombresuc,
	t.idalma,
	t.idlprecio,
	t.idcondivta,
	t.idruta_vta,
	t.serie_bol,
	t.serie_ped,
	t.serie_fac,
	t.serie_nc,
	t.serie_nc_ped,
	t.idclie,
	t.idguia_vta,
	t.serieguia_vta,
	t.idguia_ped,
	t.serieguia_ped,
	t.docvta_defa,
	t.idguia_anu,
	t.serieguia_anu,
	t.idguia_anu_ped,
	t.serieguia_anu_ope,
	t.promo_merca_tda,
	t.promo_dscto_tda,
	t.idcaja_defa,
	t.flag_modiprecio,
	t.flag_ptovta,
	t.serie_tomaped,
	t.serie_tomaped_tmp,
	t.flag_cobrar_pos
      FROM sucursal t
      WHERE t.idcompany = pCompanyId
	AND t.idempresa = pEmpresaId
	AND t.estado	= 1
      ORDER BY t.nombresuc
    ) LOOP
      apex_json.open_object;
      apex_json.write('idsucu', 	     r.idsucu);
      apex_json.write('nombresuc',	     r.nombresuc);
      apex_json.write('idalma', 	     r.idalma);
      apex_json.write('idlprecio',	     r.idlprecio);
      apex_json.write('idcondivta',	     r.idcondivta);
      apex_json.write('idruta_vta',	     r.idruta_vta);
      apex_json.write('serie_bol',	     r.serie_bol);
      apex_json.write('serie_ped',	     r.serie_ped);
      apex_json.write('serie_fac',	     r.serie_fac);
      apex_json.write('serie_nc',	     r.serie_nc);
      apex_json.write('serie_nc_ped',	     r.serie_nc_ped);
      apex_json.write('idclie', 	     r.idclie);
      apex_json.write('idguia_vta',	     r.idguia_vta);
      apex_json.write('serieguia_vta',	     r.serieguia_vta);
      apex_json.write('idguia_ped',	     r.idguia_ped);
      apex_json.write('serieguia_ped',	     r.serieguia_ped);
      apex_json.write('docvta_defa',	     r.docvta_defa);
      apex_json.write('idguia_anu',	     r.idguia_anu);
      apex_json.write('serieguia_anu',	     r.serieguia_anu);
      apex_json.write('idguia_anu_ped',      r.idguia_anu_ped);
      apex_json.write('serieguia_anu_ope',   r.serieguia_anu_ope);
      apex_json.write('promo_merca_tda',     r.promo_merca_tda);
      apex_json.write('promo_dscto_tda',     r.promo_dscto_tda);
      apex_json.write('idcaja_defa',	     r.idcaja_defa);
      apex_json.write('flag_modiprecio',     r.flag_modiprecio);
      apex_json.write('flag_ptovta',	     r.flag_ptovta);
      apex_json.write('serie_tomaped',	     r.serie_tomaped);
      apex_json.write('serie_tomaped_tmp',   r.serie_tomaped_tmp);
      apex_json.write('flag_cobrar_pos',     r.flag_cobrar_pos);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_get_sucursales', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status',  0);
      apex_json.write('message', 'Error al recuperar sucursales: ' || SQLERRM);
      apex_json.close_object;
  END p_get_sucursales;
  -- VALIDACION LOGIN
  PROCEDURE p_validate_login_sucu(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pUser	  IN VARCHAR2,
     pPass	  IN VARCHAR2,
     pSucuId	  IN NUMBER
  ) IS
    nIdUser	  NUMBER := 0;
    cPswDb	  VARCHAR2(255);
    nCountAcceso  NUMBER := 0;
    v_pwd_clear   VARCHAR2(255);
    bValid	  BOOLEAN := FALSE;
    nIdPersonal   NUMBER := 0;
    nIdAlma	  NUMBER := 0;
    nIdLPrecio	  NUMBER := 0;
    nFlagPtoVta   NUMBER := 0;
    vLog	  VARCHAR2(4000);
  BEGIN
    vLog := 'pCompanyId:' || NVL(TO_CHAR(pCompanyId), 'NULL') ||
	    ' pEmpresaId:' || NVL(TO_CHAR(pEmpresaId), 'NULL') ||
	    ' pUser:' || NVL(pUser, 'NULL') ||
	    ' pPass:********' ||
	    ' pSucuId:' || NVL(TO_CHAR(pSucuId), 'NULL');
    lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_validate_login_sucu', vLog, 'login');
    BEGIN
      SELECT u.iduser, u.psw_sys
	INTO nIdUser, cPswDb
	FROM usuarios u
       WHERE u.idcompany = pCompanyId
	 AND u.idempresa = pEmpresaId
	 AND UPPER(u.username) = UPPER(TRIM(pUser))
	 AND u.estado	 = 1
	 AND ROWNUM	 = 1;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
	nIdUser := 0;
    END;
    IF nIdUser > 0 THEN
      -- Validar primero con la funcion oficial del ERP que soporta HASH PBKDF2
      IF lib.p_login_user_APEX(pCompanyId, 0, TRIM(pUser), pPass, v_pwd_clear) = 1 THEN
	bValid := TRUE;
      ELSE
	BEGIN
	  v_pwd_clear := lib.f_dencrypt(cPswDb);
	  IF UPPER(TRIM(v_pwd_clear)) = UPPER(TRIM(pPass)) THEN
	    bValid := TRUE;
	  END IF;
	EXCEPTION
	  WHEN OTHERS THEN
	    IF cPswDb = pPass THEN
	      bValid := TRUE;
	    END IF;
	END;
      END IF;
      IF NOT bValid THEN
	nIdUser := 0;
      END IF;
    END IF;
    IF nIdUser = 0 THEN
      apex_json.open_object;
      apex_json.write('status',       0);
      apex_json.write('acceso_sucu',  0);
      apex_json.write('iduser',       0);
      apex_json.write('message',      'Usuario o contrasena incorrectos.');
      apex_json.close_object;
      RETURN;
    END IF;
    SELECT COUNT(1)
      INTO nCountAcceso
      FROM user_sucu t
     WHERE t.idempresa = pEmpresaId
       AND t.idsucu    = pSucuId
       AND t.iduser    = nIdUser
       AND t.estado    = 1;
    IF nCountAcceso = 0 THEN
      apex_json.open_object;
      apex_json.write('status',       0);
      apex_json.write('acceso_sucu',  0);
      apex_json.write('iduser',       nIdUser);
      apex_json.write('message',      'El usuario no tiene acceso a la sucursal seleccionada.');
      apex_json.close_object;
      RETURN;
    END IF;
    BEGIN
      SELECT u.idpersonal
	INTO nIdPersonal
	FROM usuarios u
       WHERE u.iduser = nIdUser;
      SELECT s.idalma, s.idlprecio, s.flag_ptovta
	INTO nIdAlma, nIdLPrecio, nFlagPtoVta
	FROM sucursal s
       WHERE s.idsucu = pSucuId
	 AND s.idcompany = pCompanyId
	 AND s.idempresa = pEmpresaId;
    EXCEPTION
      WHEN OTHERS THEN
	NULL;
    END;
    apex_json.open_object;
    apex_json.write('status',	    1);
    apex_json.write('acceso_sucu',  1);
    apex_json.write('iduser',	    nIdUser);
    apex_json.write('idsucu',	    pSucuId);
    apex_json.write('idpersonal',   nIdPersonal);
    apex_json.write('idalma',	    nIdAlma);
    apex_json.write('idlprecio',    nIdLPrecio);
    apex_json.write('flag_ptovta',  nFlagPtoVta);
    apex_json.write('message',	    'Login exitoso.');
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_validate_login_sucu', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status',       0);
      apex_json.write('acceso_sucu',  0);
      apex_json.write('iduser',       0);
      apex_json.write('message',      'Error en la validacion: ' || SQLERRM);
      apex_json.close_object;
  END p_validate_login_sucu;
  -- 15. CODBAR (CODIGOS DE BARRA)
  PROCEDURE p_sync_codbar(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pVendId	  IN NUMBER,
     pAlmacenId   IN NUMBER,
     pListPreId   IN NUMBER,
     pPuntoVta	  IN NUMBER,
     pFlag	  IN NUMBER
  ) IS
  BEGIN
    p_log_sync_call(pCompanyId, pEmpresaId, pSucursalId, pVendId, pAlmacenId, pListPreId, pPuntoVta, pFlag, 'PACK_APIREST_ERPYCLOUD.p_sync_codbar');
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de codbar exitosa.');
    apex_json.open_array('data');
    FOR r IN (
      select cb.idcodbar IDCODBAR, cb.codbar CODBAR, cb.idprodu IDPRODU, cb.idpresen IDPRESEN, cb.idcompany IDCOMPANY, cb.estado ESTADO
      from product_codbar cb
      join product p on cb.idprodu = p.idprodu and cb.idcompany = p.idcompany and p.estado = 1
      where cb.idcompany = pCompanyId and nvl(cb.estado, 1) = 1
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcodbar', r.IDCODBAR);
      apex_json.write('codbar', r.CODBAR);
      apex_json.write('idprodu', r.IDPRODU);
      apex_json.write('idpresen', r.IDPRESEN);
      apex_json.write('idcompany', r.IDCOMPANY);
      apex_json.write('estado', r.ESTADO);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_codbar', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_codbar: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_codbar;

  -- 16. RESERVA DE NUMERACION FISCAL (Protocolo V2 / R3-P2)
  PROCEDURE p_reserve_numbering(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER,
     pCajaId	  IN NUMBER,
     pBlockSize   IN NUMBER DEFAULT 50,
     pBrokerUuid  IN VARCHAR2 DEFAULT NULL
  ) IS
    vLog VARCHAR2(4000);
    v_start NUMBER;
    v_end   NUMBER;
    v_correl NUMBER;
    v_serie  VARCHAR2(20);
    v_idtdocu NUMBER;
    v_descri VARCHAR2(100);
    v_block_size NUMBER := NVL(pBlockSize, 50);
    v_broker_uuid VARCHAR2(64);
  BEGIN
    IF pCajaId IS NULL OR pCajaId <= 0 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'cajaId es requerido para reservar numeracion.');
      apex_json.close_object;
      RETURN;
    END IF;

    v_broker_uuid := TRIM(pBrokerUuid);
    IF v_broker_uuid IS NULL AND pCajaId IS NOT NULL THEN
      DECLARE
        v_dev_count NUMBER := 0;
      BEGIN
        SELECT COUNT(*), MAX(device_uuid)
          INTO v_dev_count, v_broker_uuid
          FROM pos_dispositivo
         WHERE idcompany = pCompanyId
           AND idempresa = pEmpresaId
           AND idsucu = pSucursalId
           AND idcaja_defa = pCajaId
           AND estado = 1;
        IF v_dev_count <> 1 THEN
          v_broker_uuid := NULL;
        END IF;
      EXCEPTION WHEN OTHERS THEN
        v_broker_uuid := NULL;
      END;
    END IF;

    IF v_broker_uuid IS NULL THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'BROKER_DEVICE_REQUIRED');
      apex_json.write('message', 'broker_uuid es requerido para reservar bloques en Protocolo POS V2.');
      apex_json.close_object;
      RETURN;
    END IF;

    vLog := 'pCompanyId:' || NVL(TO_CHAR(pCompanyId), 'NULL') ||
	    ' pEmpresaId:' || NVL(TO_CHAR(pEmpresaId), 'NULL') ||
	    ' pSucursalId:'|| NVL(TO_CHAR(pSucursalId), 'NULL') ||
	    ' pCajaId:' || NVL(TO_CHAR(pCajaId), 'NULL') ||
	    ' pBlockSize:' || NVL(TO_CHAR(pBlockSize), 'NULL') ||
	    ' broker_uuid:' || NVL(v_broker_uuid, 'NULL');
    lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_reserve_numbering', vLog, 'reserva_numeracion');



    IF v_block_size <= 0 THEN
      v_block_size := 50;
    END IF;

    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Bloques de numeracion reservados exitosamente.');
    apex_json.open_array('data');

    FOR c IN (
      SELECT 'BOLETA' TIPO_COMPROBANTE, s.serie_bol IDNUMF
	FROM sucursal s
       WHERE s.idcompany = pCompanyId AND s.idempresa = pEmpresaId AND s.idsucu = pSucursalId AND s.serie_bol IS NOT NULL AND s.serie_bol > 0
      UNION ALL
      SELECT 'FACTURA' TIPO_COMPROBANTE, s.serie_fac IDNUMF
	FROM sucursal s
       WHERE s.idcompany = pCompanyId AND s.idempresa = pEmpresaId AND s.idsucu = pSucursalId AND s.serie_fac IS NOT NULL AND s.serie_fac > 0
      UNION ALL
      SELECT 'NOTA_CREDITO_FAC' TIPO_COMPROBANTE, s.serie_nc IDNUMF
	FROM sucursal s
       WHERE s.idcompany = pCompanyId AND s.idempresa = pEmpresaId AND s.idsucu = pSucursalId AND s.serie_nc IS NOT NULL AND s.serie_nc > 0
      UNION ALL
      SELECT 'NOTA_CREDITO_BOL' TIPO_COMPROBANTE, s.serie_nc_ped IDNUMF
	FROM sucursal s
       WHERE s.idcompany = pCompanyId AND s.idempresa = pEmpresaId AND s.idsucu = pSucursalId AND s.serie_nc_ped IS NOT NULL AND s.serie_nc_ped > 0
      UNION ALL
      SELECT 'PEDIDO' TIPO_COMPROBANTE, s.serie_tomaped IDNUMF
	FROM sucursal s
       WHERE s.idcompany = pCompanyId AND s.idempresa = pEmpresaId AND s.idsucu = pSucursalId AND s.serie_tomaped IS NOT NULL AND s.serie_tomaped > 0
    ) LOOP
      BEGIN
	SELECT numf_correl, numf_serie, idtdocu, numf_descri
	  INTO v_correl, v_serie, v_idtdocu, v_descri
	  FROM numefact
	 WHERE idnumf = c.IDNUMF
	   AND idcompany = pCompanyId
	   AND idempresa = pEmpresaId
	   AND numf_estado = 1
	   FOR UPDATE;

	v_start := NVL(v_correl, 0) + 1;
	v_end	:= NVL(v_correl, 0) + v_block_size;

	UPDATE numefact
	   SET numf_correl = v_end,
	       fecmod	   = SYSDATE,
	       usumod	   = 'POS_BROKER'
	 WHERE idnumf = c.IDNUMF;

	-- Registrar bloque asignado en pos_bloques_reservados (R3-P2)
	INSERT INTO pos_bloques_reservados (
	  idcompany, idempresa, idsucu, idcaja, broker_uuid, idnumf, series_id, block_start, block_end, fecreserva, estado
	) VALUES (
	  pCompanyId, pEmpresaId, pSucursalId, pCajaId, v_broker_uuid, c.IDNUMF, v_serie, v_start, v_end, SYSDATE, 1
	);

	apex_json.open_object;
	apex_json.write('tipo_comprobante', c.TIPO_COMPROBANTE);
	apex_json.write('series_id', v_serie);
	apex_json.write('idnumf', c.IDNUMF);
	apex_json.write('idtdocu', v_idtdocu);
	apex_json.write('descripcion', v_descri);
	apex_json.write('block_start', v_start);
	apex_json.write('block_end', v_end);
	apex_json.write('last_used_number', NVL(v_correl, 0));
	apex_json.write('broker_uuid', v_broker_uuid);
	apex_json.close_object;
      EXCEPTION
	WHEN NO_DATA_FOUND THEN
	  NULL;
      END;
    END LOOP;

    apex_json.close_array;
    apex_json.close_object;
    COMMIT;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_reserve_numbering', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_reserve_numbering: ' || SQLERRM);
      apex_json.close_object;
  END p_reserve_numbering;

  -- 17. POS BOOTSTRAP (AUTORIZACION Y ASIGNACION INICIAL)
  PROCEDURE p_pos_bootstrap(
     pRuc	  IN VARCHAR2,
     pUser	  IN VARCHAR2,
     pPass	  IN VARCHAR2
  ) IS
    v_idcompany   NUMBER := 0;
    v_idempresa   NUMBER := 0;
    v_razon	  VARCHAR2(150);
    v_direccion   VARCHAR2(150);
    v_ubigeo	  VARCHAR2(30);
    v_idsucu_defa NUMBER := 0;
    v_res	  NUMBER := 0;
    v_msg	  VARCHAR2(1000) := 'OK';
    vLog	  VARCHAR2(4000);
  BEGIN
    vLog := 'pRuc:' || NVL(pRuc, 'NULL') || ' pUser:' || NVL(pUser, 'NULL');

    -- 1. Validar existencia del RUC en la base de datos
    BEGIN
      SELECT e.idcompany, e.idempresa, e.razonsocial, NVL(e.direccion, 'LIMA'), NVL(e.ubigeo, '150101'), NVL(e.idsucu_defa, 1)
	INTO v_idcompany, v_idempresa, v_razon, v_direccion, v_ubigeo, v_idsucu_defa
	FROM empresas e
       WHERE e.ruc = TRIM(pRuc)
	 AND e.estado = 1
	 AND ROWNUM = 1;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
	apex_json.open_object;
	apex_json.write('status', 0);
	apex_json.write('message', 'El RUC ingresado no se encuentra registrado o activo en el ERP.');
	apex_json.close_object;
	RETURN;
    END;

    lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_pos_bootstrap', vLog, 'bootstrap');

    -- 2. Validar credenciales con funcion oficial del ERP
    v_res := lib.p_login_user_APEX(
      ncompany => v_idcompany,
      cTipo    => 0,
      cUser    => TRIM(pUser),
      cPass    => pPass,
      cMsgErr  => v_msg
    );

    IF v_res <> 1 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Credenciales invalidas: ' || NVL(v_msg, 'Usuario o clave incorrectos.'));
      apex_json.close_object;
      RETURN;
    END IF;

    -- 3. Emitir JSON estructurado con datos reales de la BD
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Credenciales ERP validadas exitosamente.');

    -- Empresas
    apex_json.open_array('empresas');
    apex_json.open_object;
    apex_json.write('idcompany', v_idcompany);
    apex_json.write('idempresa', v_idempresa);
    apex_json.write('razonsocial', v_razon);
    apex_json.write('ruc', TRIM(pRuc));
    apex_json.write('direccion', v_direccion);
    apex_json.write('ubigeo', v_ubigeo);
    apex_json.write('idsucu_defa', v_idsucu_defa);
    apex_json.close_object;
    apex_json.close_array;

    -- Sucursales autorizadas para el usuario
    apex_json.open_array('sucursales');
    FOR s IN (
      SELECT s.idsucu, s.nombresuc, s.idalma, s.idlprecio, s.idcondivta, s.idcaja_defa,
	     s.flag_ptovta, s.flag_cobrar_pos, s.flag_modiprecio, s.flag_cambio_lp,
	     NVL(s.valida_stk, 1) valida_stk, s.idcompany, s.idempresa
	FROM sucursal s
	JOIN user_sucu us ON s.idsucu = us.idsucu AND s.idempresa = us.idempresa
	JOIN usuarios u ON us.iduser = u.iduser
       WHERE s.idempresa = v_idempresa
	 AND UPPER(u.username) = UPPER(TRIM(pUser))
	 AND s.estado = 1
	 AND us.estado = 1
       ORDER BY s.idsucu
    ) LOOP
      apex_json.open_object;
      apex_json.write('idsucu', s.idsucu);
      apex_json.write('nombresuc', s.nombresuc);
      apex_json.write('idalma', s.idalma);
      apex_json.write('idlprecio', s.idlprecio);
      apex_json.write('idcondivta', s.idcondivta);
      apex_json.write('idcaja_defa', s.idcaja_defa);
      apex_json.write('flag_ptovta', s.flag_ptovta);
      apex_json.write('flag_cobrar_pos', s.flag_cobrar_pos);
      apex_json.write('flag_modiprecio', s.flag_modiprecio);
      apex_json.write('flag_cambio_lp', s.flag_cambio_lp);
      apex_json.write('valida_stk', s.valida_stk);
      apex_json.write('idcompany', s.idcompany);
      apex_json.write('idempresa', s.idempresa);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- Cajas de la empresa
    apex_json.open_array('cajas');
    FOR c IN (
      SELECT c.idcaja, NVL(s.idsucu, v_idsucu_defa) idsucu, c.nombre nombrecaja, c.nombre descripcion
	FROM caja c
	LEFT JOIN sucursal s ON s.idempresa = c.idempresa AND s.idcaja_defa = c.idcaja
       WHERE c.idempresa = v_idempresa
	 AND c.estado = 1
       ORDER BY c.idcaja
    ) LOOP
      apex_json.open_object;
      apex_json.write('idcaja', c.idcaja);
      apex_json.write('idsucu', c.idsucu);
      apex_json.write('nombrecaja', c.nombrecaja);
      apex_json.write('descripcion', c.descripcion);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_pos_bootstrap', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_pos_bootstrap: ' || SQLERRM);
      apex_json.close_object;
  END p_pos_bootstrap;

  -- 18. SINCRONIZACION DE PROMOCIONES DEL ERP PARA MOTOR LOCAL
  PROCEDURE p_sync_promociones(
     pCompanyId   IN NUMBER,
     pEmpresaId   IN NUMBER,
     pSucursalId  IN NUMBER
  ) IS
    vLog VARCHAR2(4000);
  BEGIN
    vLog := 'pCompanyId:' || NVL(TO_CHAR(pCompanyId), 'NULL') ||
	    ' pEmpresaId:' || NVL(TO_CHAR(pEmpresaId), 'NULL') ||
	    ' pSucursalId:'|| NVL(TO_CHAR(pSucursalId), 'NULL');
    lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_promociones', vLog, 'sync_promociones');

    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Sincronizacion de promociones exitosa.');
    apex_json.open_object('data');

    -- 18.1 PROMO_CAB
    apex_json.open_array('promo_cab');
    FOR c IN (
      SELECT c.idpromo, c.nombre, c.fechaini, c.fechafin, c.horaini, c.horafin,
	     c.tipopromo, c.acumula, c.prioridadproce, c.acudscto_lpre, c.acudscto_otrapro,
	     c.rang_factor, c.rangrupoini, c.rangrupofin, c.grpsucursal, c.grpgironeg,
	     c.grprutas, c.grplprecio, c.grpcatecli, c.grpdistrito, c.grpfpago,
	     c.grpvendedor, c.grpcanal, c.grpclientes, c.fecharestricini, c.fecharestricfin,
	     c.restriclie, c.cantidad_restric, c.cantmaxpromo, c.acumula_y, c.grpalma,
	     c.idcompany, c.idempresa
	FROM promo_cab c
       WHERE c.idcompany = pCompanyId
	 AND c.idempresa = pEmpresaId
	 AND c.estado = 1
	 AND NVL(c.fechafin, SYSDATE + 1) >= TRUNC(SYSDATE)
       ORDER BY c.prioridadproce ASC, c.idpromo ASC
    ) LOOP
      apex_json.open_object;
      apex_json.write('idpromo', c.idpromo);
      apex_json.write('nombre', c.nombre);
      apex_json.write('fechaini', TO_CHAR(c.fechaini, 'YYYY-MM-DD'));
      apex_json.write('fechafin', TO_CHAR(c.fechafin, 'YYYY-MM-DD'));
      apex_json.write('horaini', NVL(c.horaini, '00:00'));
      apex_json.write('horafin', NVL(c.horafin, '23:59'));
      apex_json.write('tipopromo', c.tipopromo);
      apex_json.write('acumula', c.acumula);
      apex_json.write('prioridadproce', c.prioridadproce);
      apex_json.write('acudscto_lpre', c.acudscto_lpre);
      apex_json.write('acudscto_otrapro', c.acudscto_otrapro);
      apex_json.write('rang_factor', c.rang_factor);
      apex_json.write('rangrupoini', c.rangrupoini);
      apex_json.write('rangrupofin', c.rangrupofin);
      apex_json.write('grpsucursal', c.grpsucursal);
      apex_json.write('grpgironeg', c.grpgironeg);
      apex_json.write('grprutas', c.grprutas);
      apex_json.write('grplprecio', c.grplprecio);
      apex_json.write('grpcatecli', c.grpcatecli);
      apex_json.write('grpdistrito', c.grpdistrito);
      apex_json.write('grpfpago', c.grpfpago);
      apex_json.write('grpvendedor', c.grpvendedor);
      apex_json.write('grpcanal', c.grpcanal);
      apex_json.write('grpclientes', c.grpclientes);
      apex_json.write('restriclie', c.restriclie);
      apex_json.write('cantidad_restric', c.cantidad_restric);
      apex_json.write('cantmaxpromo', c.cantmaxpromo);
      apex_json.write('acumula_y', c.acumula_y);
      apex_json.write('grpalma', c.grpalma);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- 18.2 PROMO_DET
    apex_json.open_array('promo_det');
    FOR d IN (
      SELECT d.idpromodet, d.idpromo, d.condicional, d.incluexclu, d.tipocod,
	     d.codigo, d.factor, d.grupo, d.grupoitem, d.signo_fac, d.idprod, d.idregla_y
	FROM promo_det d
       WHERE d.idcompany = pCompanyId
	 AND d.idempresa = pEmpresaId
	 AND d.estado = 1
	 AND d.idpromo IN (
	   SELECT c.idpromo FROM promo_cab c
	    WHERE c.idcompany = pCompanyId
	      AND c.idempresa = pEmpresaId
	      AND c.estado = 1
	      AND NVL(c.fechafin, SYSDATE + 1) >= TRUNC(SYSDATE)
	 )
       ORDER BY d.idpromo, d.idpromodet
    ) LOOP
      apex_json.open_object;
      apex_json.write('idpromodet', d.idpromodet);
      apex_json.write('idpromo', d.idpromo);
      apex_json.write('condicional', d.condicional);
      apex_json.write('incluexclu', d.incluexclu);
      apex_json.write('tipocod', d.tipocod);
      apex_json.write('codigo', d.codigo);
      apex_json.write('factor', d.factor);
      apex_json.write('grupo', d.grupo);
      apex_json.write('grupoitem', d.grupoitem);
      apex_json.write('signo_fac', d.signo_fac);
      apex_json.write('idprod', d.idprod);
      apex_json.write('idregla_y', d.idregla_y);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- 18.3 PROMO_REGLA
    apex_json.open_array('promo_regla');
    FOR r IN (
      SELECT r.idregla, r.idpromo, r.rango1, r.rango2, r.factor,
	     r.tipodscprecio, r.valordscprecio, r.valordscprecio_conta, r.producboni_defa,
	     r.producboni, r.cantminimo, r.cantmaximo, r.idpresen,
	     r.codprod, r.nombre_regla, r.idregla_padre, r.tipovalida,
	     r.tipoacumulado, r.tiporule
	FROM promo_regla r
       WHERE r.idcompany = pCompanyId
	 AND r.idempresa = pEmpresaId
	 AND r.estado = 1
	 AND r.idpromo IN (
	   SELECT c.idpromo FROM promo_cab c
	    WHERE c.idcompany = pCompanyId
	      AND c.idempresa = pEmpresaId
	      AND c.estado = 1
	      AND NVL(c.fechafin, SYSDATE + 1) >= TRUNC(SYSDATE)
	 )
       ORDER BY r.idpromo, r.idregla
    ) LOOP
      apex_json.open_object;
      apex_json.write('idregla', r.idregla);
      apex_json.write('idpromo', r.idpromo);
      apex_json.write('rango1', r.rango1);
      apex_json.write('rango2', r.rango2);
      apex_json.write('factor', r.factor);
      apex_json.write('tipodscprecio', r.tipodscprecio);
      apex_json.write('valordscprecio', r.valordscprecio);
      apex_json.write('valordscprecio_conta', r.valordscprecio_conta);
      apex_json.write('producboni_defa', r.producboni_defa);
      apex_json.write('producboni', r.producboni);
      apex_json.write('cantminimo', r.cantminimo);
      apex_json.write('cantmaximo', r.cantmaximo);
      apex_json.write('idpresen', r.idpresen);
      apex_json.write('codprod', r.codprod);
      apex_json.write('nombre_regla', r.nombre_regla);
      apex_json.write('idregla_padre', r.idregla_padre);
      apex_json.write('tipovalida', r.tipovalida);
      apex_json.write('tipoacumulado', r.tipoacumulado);
      apex_json.write('tiporule', r.tiporule);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- 18.4 PROMO_PRODALTER
    apex_json.open_array('promo_prodalter');
    FOR pa IN (
      SELECT pa.idregla, pa.idpromo, pa.idprodalter, pa.producboni, pa.idpresen, pa.prod_defa
	FROM promo_prodalter pa
       WHERE pa.idcompany = pCompanyId
	 AND pa.idempresa = pEmpresaId
	 AND pa.estado = 1
	 AND pa.idpromo IN (
	   SELECT c.idpromo FROM promo_cab c
	    WHERE c.idcompany = pCompanyId
	      AND c.idempresa = pEmpresaId
	      AND c.estado = 1
	      AND NVL(c.fechafin, SYSDATE + 1) >= TRUNC(SYSDATE)
	 )
       ORDER BY pa.idpromo, pa.idregla, pa.idprodalter
    ) LOOP
      apex_json.open_object;
      apex_json.write('idregla', pa.idregla);
      apex_json.write('idpromo', pa.idpromo);
      apex_json.write('idprodalter', pa.idprodalter);
      apex_json.write('producboni', pa.producboni);
      apex_json.write('idpresen', pa.idpresen);
      apex_json.write('prod_defa', pa.prod_defa);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- 18.5 GRUPO_PROMO
    apex_json.open_array('grupo_promo');
    FOR g IN (
      SELECT g.idgrupo, g.tipogrupo, g.nombregrupo, g.codigos
	FROM grupo_promo g
       WHERE g.idcompany = pCompanyId
	 AND g.idempresa = pEmpresaId
	 AND g.estado = 1
       ORDER BY g.idgrupo
    ) LOOP
      apex_json.open_object;
      apex_json.write('idgrupo', g.idgrupo);
      apex_json.write('tipogrupo', g.tipogrupo);
      apex_json.write('nombregrupo', g.nombregrupo);
      apex_json.write('codigos', g.codigos);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    -- 18.6 GRUPO_PROMO_CLI
    apex_json.open_array('grupo_promo_cli');
    FOR gc IN (
      SELECT gc.idgrupo, gc.idcliente
	FROM grupo_promo_cli gc
       WHERE gc.idcompany = pCompanyId
	 AND gc.idempresa = pEmpresaId
	 AND gc.estado = 1
       ORDER BY gc.idgrupo, gc.idcliente
    ) LOOP
      apex_json.open_object;
      apex_json.write('idgrupo', gc.idgrupo);
      apex_json.write('idcliente', gc.idcliente);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    apex_json.close_object; -- data
    apex_json.close_object; -- root
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_sync_promociones', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error en p_sync_promociones: ' || SQLERRM);
      apex_json.close_object;
  END p_sync_promociones;

  -- 19. PROCESAMIENTO E INGESTA DE VENTAS OFFLINE (OUTBOX) CON IDEMPOTENCIA
  PROCEDURE p_procesar_evento_venta(
     pPayloadJson IN CLOB,
     pEventUuid   IN VARCHAR2 DEFAULT NULL
  ) IS
    v_event_uuid       VARCHAR2(64);
    v_idcompany        NUMBER := 0;
    v_idempresa        NUMBER := 0;
    v_idsucu	       NUMBER := 0;
    v_idcaja	       NUMBER := 0;
    v_idalma	       NUMBER := 0;
    v_idprovclie       NUMBER := 0;
    v_iddir	       NUMBER := 0;
    v_direntrega       VARCHAR2(200) := 'LIMA';
    v_idvend	       NUMBER := 0;
    v_idruta	       NUMBER := 0;
    v_tipdocident      VARCHAR2(10) := '1';
    v_nrodocident      VARCHAR2(20) := '00000000';
    v_idcondvta        NUMBER := 1;
    v_idmoneda	       VARCHAR2(5) := 'PEN';
    v_tipocambio       NUMBER := 1.0;
    v_idlprecio        NUMBER := 1;
    v_tipodocvta       NUMBER := 0;
    v_tipodocvta_req   NUMBER := 0;
    v_docvta_auto      VARCHAR2(100);
    v_idtdocu_fac      NUMBER := 0;
    v_idtdocu_bol      NUMBER := 0;
    v_idtdocu_np       NUMBER := 0;
    v_idserieped       NUMBER := 0;
    v_series_id        VARCHAR2(20);
    v_correlativo      NUMBER := 0;
    v_user	       VARCHAR2(50) := 'POS_OFFLINE';
    v_total	       NUMBER := 0;
    v_fecha	       DATE := TRUNC(SYSDATE);
    v_fec_str	       VARCHAR2(50);

    v_session_id       NUMBER := 0;
    v_idped_cab_tmp    NUMBER := 0;
    v_nropedcab        VARCHAR2(50);
    v_id_pedido_real   NUMBER := 0;
    v_id_nrodoc_gen    NUMBER := 0;
    v_tipodoc_vta_out  NUMBER := 0;
    v_idnrodocvta      NUMBER := 0;
    v_nrodocvta        VARCHAR2(50);
    v_nroope	       NUMBER := 0;
    v_status	       NUMBER := 0;
    v_message	       VARCHAR2(2000) := 'OK';

    v_existing_idped   NUMBER;
    v_existing_iddoc   NUMBER;
    v_existing_corr    VARCHAR2(50);
    v_existing_status  INTEGER;
    v_existing_msg     VARCHAR2(1000);

    v_count_lineas     NUMBER := 0;
    v_count_pagos      NUMBER := 0;

    v_line_idprodu     NUMBER;
    v_line_idpresen    NUMBER;
    v_line_idalma      NUMBER;
    v_line_cantped     NUMBER;
    v_line_preciounit  NUMBER;
    v_line_peso        NUMBER;
    v_line_total       NUMBER;
    v_line_dscto       NUMBER;
    v_line_flag_promo  NUMBER;
    v_line_nombprod    VARCHAR2(200);
    v_line_idlote      NUMBER;

    v_pago_idpago      NUMBER;
    v_pago_monto       NUMBER;
    v_pago_moneda      VARCHAR2(5);
    v_pago_tc	       NUMBER;
    v_pago_banco       NUMBER;
    v_pago_ctaban      NUMBER;
    v_pago_nroope      VARCHAR2(50);

    e_deadlock	       EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_deadlock, -60);
  BEGIN
    -- 1. Parsear JSON recibido
    BEGIN
      apex_json.parse(pPayloadJson);
    EXCEPTION
      WHEN OTHERS THEN
	apex_json.open_object;
	apex_json.write('status', 0);
	apex_json.write('message', 'Payload JSON invalido o corrupto: ' || SQLERRM);
	apex_json.close_object;
	RETURN;
    END;

    -- 2. Extraer event_uuid y cabecera
    v_event_uuid := NVL(pEventUuid, apex_json.get_varchar2('event_uuid'));
    IF v_event_uuid IS NULL THEN
      v_event_uuid := apex_json.get_varchar2('cabecera.event_uuid');
    END IF;
    IF v_event_uuid IS NULL THEN
      v_event_uuid := SYS_GUID();
    END IF;

    v_idcompany   := NVL(apex_json.get_number('cabecera.idcompany'), 0);
    v_idempresa   := NVL(apex_json.get_number('cabecera.idempresa'), 0);
    v_idsucu	  := NVL(apex_json.get_number('cabecera.idsucu'), 0);
    v_idcaja	  := NVL(apex_json.get_number('cabecera.idcaja'), 0);
    v_idalma	  := NVL(apex_json.get_number('cabecera.idalma'), 0);
    v_idprovclie  := NVL(apex_json.get_number('cabecera.idprovclie'), 0);
    v_idruta	  := NVL(apex_json.get_number('cabecera.idruta'), 0);
    v_idlprecio   := NVL(apex_json.get_number('cabecera.idlprecio'), 1);
    v_idcondvta   := NVL(apex_json.get_number('cabecera.idcondivta'), 1);
    v_idmoneda	  := NVL(apex_json.get_varchar2('cabecera.idmoneda'), 'PEN');
    v_tipocambio  := NVL(apex_json.get_number('cabecera.tipocambio'), 1.0);
    v_user	  := NVL(apex_json.get_varchar2('cabecera.user'), 'POS_OFFLINE');
    v_total	  := NVL(apex_json.get_number('cabecera.total'), 0);
    v_series_id   := NVL(apex_json.get_varchar2('series_id'), apex_json.get_varchar2('cabecera.serie'));
    v_correlativo := NVL(apex_json.get_number('correlativo'), 0);
    v_tipodocvta_req := NVL(apex_json.get_number('cabecera.tipodocvta'), 0);

    -- Fecha
    v_fec_str := apex_json.get_varchar2('cabecera.fecha');
    IF v_fec_str IS NOT NULL THEN
      BEGIN
	v_fecha := TO_DATE(SUBSTR(v_fec_str, 1, 10), 'YYYY-MM-DD');
      EXCEPTION
	WHEN OTHERS THEN
	  v_fecha := TRUNC(SYSDATE);
      END;
    ELSE
      v_fecha := TRUNC(SYSDATE);
    END IF;

    -- Validar datos minimos
    IF v_idcompany <= 0 OR v_idempresa <= 0 OR v_idsucu <= 0 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Parametros de cabecera incompletos: idcompany, idempresa, idsucu son obligatorios.');
      apex_json.close_object;
      RETURN;
    END IF;

    -- 3. Idempotencia: Verificar si el evento ya fue procesado
    BEGIN
      SELECT status, idpedcab, idnrodocvta, correlativo, msg_resultado
	INTO v_existing_status, v_existing_idped, v_existing_iddoc, v_existing_corr, v_existing_msg
	FROM pos_eventos_recibidos
       WHERE event_uuid = v_event_uuid;

      IF v_existing_status = 1 THEN
	-- Ya procesado exitosamente
	apex_json.open_object;
	apex_json.write('status', 1);
	apex_json.write('message', 'Evento ya procesado previamente (Idempotente).');
	apex_json.write('event_uuid', v_event_uuid);
	apex_json.write('idpedcab', v_existing_idped);
	apex_json.write('idnrodocvta', v_existing_iddoc);
	apex_json.write('nrodocvta', v_existing_corr);
	apex_json.close_object;
	RETURN;
      END IF;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
	-- Registrar intento
	INSERT INTO pos_eventos_recibidos (
	  event_uuid, idcompany, idempresa, idsucu, idcaja,
	  total_venta, payload_json, fecharecep, status, msg_resultado
	) VALUES (
	  v_event_uuid, v_idcompany, v_idempresa, v_idsucu, v_idcaja,
	  v_total, pPayloadJson, SYSDATE, 2, 'EN PROCESO'
	);
	COMMIT;
    END;

    -- Cliente por defecto si no se especifico
    IF v_idprovclie <= 0 THEN
      BEGIN
	SELECT NVL(s.idclie, 1)
	  INTO v_idprovclie
	  FROM sucursal s
	 WHERE s.idcompany = v_idcompany AND s.idempresa = v_idempresa AND s.idsucu = v_idsucu;
      EXCEPTION
	WHEN OTHERS THEN
	  v_idprovclie := 1;
      END;
    END IF;

    -- Datos fiscales del cliente
    BEGIN
      SELECT p.idtipdoc, NVL(p.ruc, NVL(p.nrodociden, '00000000'))
	INTO v_tipdocident, v_nrodocident
	FROM provclie p
       WHERE p.idcodprovcli = v_idprovclie
	 AND p.idcompany = v_idcompany
	 AND ROWNUM = 1;
    EXCEPTION
      WHEN OTHERS THEN
	v_tipdocident := '1';
	v_nrodocident := '00000000';
    END;

    v_iddir := pack_provclie.f_iddir_default(v_idcompany, v_idprovclie);
    IF v_iddir IS NULL OR v_iddir <= 0 THEN
      v_iddir := 0;
    END IF;

    BEGIN
      v_direntrega := pack_provclie.f_direccion(v_idcompany, v_idprovclie, v_iddir);
    EXCEPTION
      WHEN OTHERS THEN
	v_direntrega := 'LIMA';
    END;

    -- Validar y resolver idcondvta real activo de la empresa
    BEGIN
      SELECT c.idcondivta
	INTO v_idcondvta
	FROM condivta c
       WHERE c.idcompany = v_idcompany
	 AND c.idempresa = v_idempresa
	 AND (c.idcondivta = v_idcondvta OR (v_idcondvta <= 1 AND c.estado = 1))
	 AND c.estado = 1
	 AND ROWNUM = 1;
    EXCEPTION
      WHEN OTHERS THEN
	BEGIN
	  SELECT c.idcondivta
	    INTO v_idcondvta
	    FROM condivta c
	   WHERE c.idcompany = v_idcompany
	     AND c.idempresa = v_idempresa
	     AND c.estado = 1
	     AND ROWNUM = 1;
	EXCEPTION
	  WHEN OTHERS THEN
	    v_idcondvta := 1;
	END;
    END;

    -- Validar y resolver ruta de venta activa para la empresa y sucursal
    BEGIN
      SELECT r.idrutavta
	INTO v_idruta
	FROM rutavta r
       WHERE r.idcompany = v_idcompany
	 AND r.idempresa = v_idempresa
	 AND (r.idrutavta = v_idruta OR (v_idruta <= 1 AND r.idsucu = v_idsucu))
	 AND r.estado = 1
	 AND ROWNUM = 1;
    EXCEPTION
      WHEN OTHERS THEN
	BEGIN
	  SELECT r.idrutavta
	    INTO v_idruta
	    FROM rutavta r
	   WHERE r.idcompany = v_idcompany
	     AND r.idempresa = v_idempresa
	     AND r.idsucu = v_idsucu
	     AND r.estado = 1
	     AND ROWNUM = 1;
	EXCEPTION
	  WHEN OTHERS THEN
	    BEGIN
	      SELECT r.idrutavta
		INTO v_idruta
		FROM rutavta r
	       WHERE r.idcompany = v_idcompany
		 AND r.idempresa = v_idempresa
		 AND r.estado = 1
		 AND ROWNUM = 1;
	    EXCEPTION
	      WHEN OTHERS THEN
		v_idruta := 0;
	    END;
	END;
    END;

    -- 4. DETERMINAR TIPO DE DOCUMENTO DE VENTA SEGUN ALMACEN, CLIENTE Y SOLICITUD
    -- Buscar configuracion docvta_auto del almacen
    BEGIN
      SELECT NVL(al.docvta_auto, '')
	INTO v_docvta_auto
	FROM almacen al
       WHERE al.idalma = v_idalma
	 AND al.idcompany = v_idcompany
	 AND al.idempresa = v_idempresa;
    EXCEPTION
      WHEN OTHERS THEN
	v_docvta_auto := '';
    END;

    -- Obtener los idtdocu reales de la empresa para Factura, Boleta y Nota de Pedido
    BEGIN
      SELECT idtdocu INTO v_idtdocu_fac
	FROM tipodocumento
       WHERE idcompany = v_idcompany AND codsunat = '01' AND flagdocvta = 1 AND estado = 1 AND ROWNUM = 1;
    EXCEPTION WHEN OTHERS THEN v_idtdocu_fac := 0;
    END;

    BEGIN
      SELECT idtdocu INTO v_idtdocu_bol
	FROM tipodocumento
       WHERE idcompany = v_idcompany AND codsunat = '03' AND flagdocvta = 1 AND estado = 1 AND ROWNUM = 1;
    EXCEPTION WHEN OTHERS THEN v_idtdocu_bol := 0;
    END;

    BEGIN
      SELECT idtdocu INTO v_idtdocu_np
	FROM tipodocumento
       WHERE idcompany = v_idcompany AND codsunat IS NULL AND flagdocvta = 1 AND estado = 1 AND ROWNUM = 1;
    EXCEPTION WHEN OTHERS THEN v_idtdocu_np := 0;
    END;

    -- Evaluar segun reglas de negocio del ERP:
    -- A) Si el almacen tiene configurado docvta_auto exclusivamente para Nota de Pedido:
    IF v_docvta_auto IS NOT NULL AND TRIM(v_docvta_auto) IS NOT NULL
       AND INSTR(',' || v_docvta_auto || ',', ',' || TO_CHAR(v_idtdocu_fac) || ',') = 0
       AND INSTR(',' || v_docvta_auto || ',', ',' || TO_CHAR(v_idtdocu_bol) || ',') = 0
       AND (INSTR(',' || v_docvta_auto || ',', ',' || TO_CHAR(v_idtdocu_np) || ',') > 0 OR INSTR(',' || v_docvta_auto || ',', ',3,') > 0) THEN
      v_tipodocvta := v_idtdocu_np;

    -- B) Si fue solicitado expl├¡citamente como Nota de Pedido:
    ELSIF UPPER(SUBSTR(v_series_id, 1, 1)) = 'P' OR v_tipodocvta_req = v_idtdocu_np OR v_tipodocvta_req = 3 THEN
      v_tipodocvta := v_idtdocu_np;

    -- C) Venta fiscal: Cliente tiene RUC (6) o serie empieza con 'F' -> FACTURA
    ELSIF v_tipdocident = '6' OR UPPER(SUBSTR(v_series_id, 1, 1)) = 'F' OR v_tipodocvta_req = v_idtdocu_fac THEN
      v_tipodocvta := v_idtdocu_fac;

    -- D) Venta fiscal: Cliente no tiene RUC -> BOLETA
    ELSE
      v_tipodocvta := v_idtdocu_bol;
    END IF;

    -- Fallback de seguridad si no se resolvio ningun idtdocu
    IF v_tipodocvta <= 0 THEN
      IF v_tipdocident = '6' THEN
	v_tipodocvta := NVL(v_idtdocu_fac, 107);
      ELSE
	v_tipodocvta := NVL(v_idtdocu_bol, 114);
      END IF;
    END IF;

    -- Serie de pedido en sucursal
    BEGIN
      SELECT NVL(s.serie_tomaped_tmp, NVL(s.serie_tomaped, 1))
	INTO v_idserieped
	FROM sucursal s
       WHERE s.idcompany = v_idcompany AND s.idempresa = v_idempresa AND s.idsucu = v_idsucu;
    EXCEPTION
      WHEN OTHERS THEN
	v_idserieped := 1;
    END;

    -- Asegurar tipo de cambio activo del dia para la empresa
    BEGIN
      INSERT INTO tipocambio (idtcambio, idcompany, idempresa, idmone, fecha, tcambio_compra, tcambio_venta, estado)
      SELECT lib.f_genera_correlativo_ID(v_idcompany, 'TIPOCAMBIO', 'IDTCAMBIO', v_user, v_status, v_message),
	     v_idcompany, v_idempresa, t.idmone, TRUNC(v_fecha), t.tcambio_compra, t.tcambio_venta, 1
	FROM tipocambio t
       WHERE t.estado = 1
	 AND NOT EXISTS (
	   SELECT 1 FROM tipocambio x
	    WHERE x.idcompany = v_idcompany AND x.idempresa = v_idempresa AND TRUNC(x.fecha) = TRUNC(v_fecha) AND x.estado = 1
	 )
	 AND t.fecha = (SELECT MAX(fecha) FROM tipocambio WHERE estado = 1)
	 AND ROWNUM = 1;
    EXCEPTION
      WHEN OTHERS THEN NULL;
    END;

    -- Vendedor asignado o cajero
    BEGIN
      SELECT NVL(u.idpersonal, 0)
	INTO v_idvend
	FROM usuarios u
       WHERE UPPER(u.username) = UPPER(TRIM(v_user))
	 AND u.idempresa = v_idempresa
	 AND ROWNUM = 1;
    EXCEPTION
      WHEN OTHERS THEN
	v_idvend := 0;
    END;

    IF v_idvend <= 0 THEN
      BEGIN
	SELECT idpersonal
	  INTO v_idvend
	  FROM personal
	 WHERE idempresa = v_idempresa AND estado = 1 AND ROWNUM = 1;
      EXCEPTION
	WHEN OTHERS THEN
	  v_idvend := NULL;
      END;
    END IF;

    -- Sesion temporal unica
    SELECT SECU_ID_TMP.NEXTVAL INTO v_session_id FROM DUAL;

    -- 5. Invocar PACK_PEDIDOS.p_pedido_cab_tmp
    pack_pedidos.p_pedido_cab_tmp (
      nidcompany       => v_idcompany,
      nidempresa       => v_idempresa,
      nidsuc	       => v_idsucu,
      dfechemi	       => v_fecha,
      dfechenv	       => v_fecha,
      nidrutavta       => v_idruta,
      nidrutadesp      => v_idruta,
      nidcodprovcli    => v_idprovclie,
      niddir	       => v_iddir,
      cdirentrega      => v_direntrega,
      nidvend	       => v_idvend,
      nidsup	       => 0,
      nidjefevta       => 0,
      ctipdocident     => v_tipdocident,
      cnrodocident     => v_nrodocident,
      nidcondvta       => v_idcondvta,
      cidmoneda        => v_idmoneda,
      nidtipocamb      => v_tipocambio,
      nidlistprecio    => v_idlprecio,
      nflagpronpago    => 0,
      nidtipodocmov    => NULL,
      ntipodocvta      => v_tipodocvta,
      nidnrodocvta     => 0,
      nidzona	       => 0,
      ngpslat	       => 0,
      ngpslon	       => 0,
      pidalmacen       => v_idalma,
      nidcotiz	       => NULL,
      nidordcomp       => NULL,
      nidtransp        => 0,
      nflagdocman      => 0,
      ntipodocman      => NULL,
      nnrodocman       => NULL,
      nidnropedori     => 0,
      nflagdsctoprom   => 0,
      nflagbonif       => 0,
      cnrotoken        => '',
      cuser	       => v_user,
      nidserieped      => v_idserieped,
      vtipovta	       => 1,
      nstaerr	       => v_status,
      cmsgerr	       => v_message,
      nidped	       => v_idped_cab_tmp,
      nnropedcab       => v_nropedcab
    );

    IF v_status <> 0 OR v_idped_cab_tmp <= 0 THEN
      ROLLBACK;
      UPDATE pos_eventos_recibidos
	 SET status = 0, msg_resultado = 'Error en p_pedido_cab_tmp: ' || v_message
       WHERE event_uuid = v_event_uuid;
      COMMIT;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error creando cabecera temporal: ' || v_message);
      apex_json.close_object;
      RETURN;
    END IF;

    -- 6. Agregar lineas de productos
    v_count_lineas := NVL(apex_json.get_count(p_path => 'lineas'), 0);
    FOR i IN 1..v_count_lineas LOOP
      v_line_idprodu	:= apex_json.get_number(p_path => 'lineas[%d].idprodu', p0 => i);
      v_line_idpresen	:= apex_json.get_number(p_path => 'lineas[%d].idpresen', p0 => i);
      v_line_idalma	:= apex_json.get_number(p_path => 'lineas[%d].idalma', p0 => i);
      v_line_cantped	:= apex_json.get_number(p_path => 'lineas[%d].cantped', p0 => i);
      v_line_preciounit := apex_json.get_number(p_path => 'lineas[%d].preciounit', p0 => i);
      v_line_peso	:= NVL(apex_json.get_number(p_path => 'lineas[%d].peso', p0 => i), 1);
      v_line_total	:= apex_json.get_number(p_path => 'lineas[%d].total', p0 => i);
      v_line_dscto	:= NVL(apex_json.get_number(p_path => 'lineas[%d].descuento_monto', p0 => i), 0);
      v_line_flag_promo := NVL(apex_json.get_number(p_path => 'lineas[%d].flag_promo', p0 => i), 0);
      v_line_nombprod	:= apex_json.get_varchar2(p_path => 'lineas[%d].nombreprod', p0 => i);
      v_line_idlote	:= apex_json.get_number(p_path => 'lineas[%d].idlote', p0 => i);
      IF v_line_idlote <= 0 THEN
	v_line_idlote := NULL;
      END IF;

      IF v_line_idalma IS NULL OR v_line_idalma <= 0 THEN
	v_line_idalma := v_idalma;
      END IF;

      IF v_line_total IS NULL OR v_line_total <= 0 THEN
	v_line_total := ROUND(v_line_cantped * v_line_preciounit, 2);
      END IF;

      IF v_line_nombprod IS NULL OR TRIM(v_line_nombprod) IS NULL THEN
	BEGIN
	  SELECT nombreprod INTO v_line_nombprod
	    FROM product
	   WHERE idprodu = v_line_idprodu AND idcompany = v_idcompany;
	EXCEPTION
	  WHEN OTHERS THEN
	    v_line_nombprod := 'PRODUCTO ' || v_line_idprodu;
	END;
      END IF;

      IF v_line_idpresen IS NULL OR v_line_idpresen <= 0 THEN
	BEGIN
	  SELECT idundpre_vta INTO v_line_idpresen
	    FROM produc_empre
	   WHERE idprodu = v_line_idprodu AND idempresa = v_idempresa;
	EXCEPTION
	  WHEN OTHERS THEN
	    v_line_idpresen := 1;
	END;
      END IF;

      IF v_line_flag_promo = 1 THEN
	-- Es producto bonificado / regalo (no requiere existencia en PRECIOS con venta regular)
	DECLARE
	  v_id_peddet_boni NUMBER;
	  v_item_boni NUMBER;
	  v_boni_status NUMBER := 0;
	  v_boni_msg VARCHAR2(500);
	BEGIN
	  v_id_peddet_boni := lib.f_genera_correlativo_ID(v_idcompany, 'PEDIDO_DET_TMP', 'IDPEDDET', v_user, v_boni_status, v_boni_msg);
	  SELECT NVL(MAX(t.item), 0) + 1 INTO v_item_boni FROM pedido_det_tmp t WHERE t.idpedcab = v_idped_cab_tmp;

	  INSERT INTO pedido_det_tmp (
	    idpeddet, idpedcab, idprodu, idpresen, idcompany,
	    idempresa, estado, situacion, idlprecio, tipprod,
	    cantped, cantdespa, cantfac, valafe, valina, valexo, valgratuito,
	    pdcto1, pdcto2, pdcto3, pdcto4, pdcto5, pdcto6, pdctotot, vdctotot,
	    preciouni, idimpu, valimpu, pisc, valisc, undpre, periodo, producto,
	    item, flagboni, idicbper, picbper, valicbper, peso, flagpesable,
	    usuadd, fecadd, total,
	    pigv, tipoimpovta, flag_precio_man, idalmacen, idalma_group
	  ) VALUES (
	    v_id_peddet_boni, v_idped_cab_tmp, v_line_idprodu, v_line_idpresen, v_idcompany,
	    v_idempresa, 1, 1, v_idlprecio, 2,
	    v_line_cantped, 0, 0, 0, 0, 0, 0,
	    0, 0, 0, 0, 0, 0, 0, 0,
	    0, 0, 0, 0, 0, 1, TO_CHAR(SYSDATE, 'YYYYMM'), v_line_nombprod,
	    v_item_boni, 1, NULL, NULL, NULL, NVL(v_line_peso, 0), 0,
	    v_user, SYSDATE, 0,
	    18, 'INA', 1, v_line_idalma, v_line_idalma
	  );
	END;
      ELSE
	pack_pedidos.p_add_product_tmp(
	  nidped	   => v_idped_cab_tmp,
	  nidprod	   => v_line_idprodu,
	  nidundpre	   => v_line_idpresen,
	  nidcompany	   => v_idcompany,
	  nidempresa	   => v_idempresa,
	  nidlistpre	   => v_idlprecio,
	  ncantped	   => v_line_cantped,
	  npeso 	   => v_line_peso,
	  nprecunit	   => v_line_preciounit,
	  cuser 	   => v_user,
	  nidsuc	   => v_idsucu,
	  cflagmant	   => 'I',
	  ntotal	   => v_line_total,
	  ndsctoespec	   => v_line_dscto,
	  cnombprod	   => v_line_nombprod,
	  nflagprecioman   => 0,
	  nidpeddet	   => 0,
	  nflagboni	   => 0,
	  nidalmacen	   => v_line_idalma,
	  nidlote	   => v_line_idlote,
	  nStaErr           => v_status,
        cMsgErr           => v_message
      );
      IF NVL(v_status, 0) = 0 THEN
        DECLARE
          v_idope_pag NUMBER;
          v_tipomov_pag NUMBER := 1;
          v_tipofpag_pag NUMBER := 0;
        BEGIN
          BEGIN
            SELECT NVL(f.tipomov, 1), NVL(f.tipoformapag, 0)
              INTO v_tipomov_pag, v_tipofpag_pag
              FROM formapago f
             WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.idpago = v_pago_idpago AND ROWNUM = 1;
          EXCEPTION WHEN NO_DATA_FOUND THEN NULL;
          END;
          IF v_tipofpag_pag IN (4, 5) THEN
            pack_cobranzas.p_Valida_NroOperacion(
              nidcompany      => v_idcompany,
              nidempresa      => v_idempresa,
              nTipoFormaPag   => v_tipofpag_pag,
              nidbanco        => v_pago_banco,
              nidctaban       => v_pago_ctaban,
              cnroope_chqlet  => v_pago_nroope,
              dfechamov       => v_fecha,
              dfechadepo_dife => NULL,
              nIdProvCli      => v_idprovclie,
              nidope_sesion   => NULL,
              nStaErr         => v_status,
              cMsgErr         => v_message,
              cFlujo          => 'CXC'
            );
            IF NVL(v_status, 0) <> 0 THEN
              RAISE_APPLICATION_ERROR(-20009, 'Validacion nro_operacion: ' || v_message);
            END IF;
          END IF;
          v_idope_pag := lib.f_genera_correlativo_ID(v_idcompany, 'DOCUMENTOS_PAGOS', 'IDOPE', v_user, v_status, v_message);
          INSERT INTO documentos_pagos (
            idope, idcompany, idempresa, idsucu, tipodocpago, idnroordenpago, idtdocu, idnrodoc_cab, estado,
            idpago, fechamov, idmoneda, tipocambio, idcaja, importe, conversion, dife_cambio, idbanco,
            idctaban, nroope_chqlet, fechadepo_dife, seccion, agencia, idtdocu_ref, idnrodoccab_refe,
            nrodocumento_ref, fecha_ref, saldo_ref, glosa, idpersonal, idtransporte, gps_latitud, gps_longitud,
            valor_retencion, tipomov, tipoformapag, nroope_caja, flag_aplica, vuelto, useradd, fecadd, stationadd, idnroped
          ) VALUES (
            v_idope_pag, v_idcompany, v_idempresa, v_idsucu, 7, v_id_pedido_real, v_tipodoc_vta_out, v_idnrodocvta, 1,
            TO_CHAR(v_pago_idpago), v_fecha, v_pago_moneda, v_pago_tc, v_idcaja, v_pago_monto, v_pago_monto * v_pago_tc, 0,
            CASE WHEN v_pago_banco > 0 THEN v_pago_banco ELSE NULL END,
            CASE WHEN v_pago_ctaban > 0 THEN v_pago_ctaban ELSE NULL END,
            v_pago_nroope, NULL, '', '', NULL, NULL,
            '', NULL, 0, 'VENTA POS OFFLINE ' || v_event_uuid, v_idvend, NULL, 0, 0,
            0, v_tipomov_pag, v_tipofpag_pag, v_nroope, 1, 0, v_user, SYSDATE, 'POS_OFFLINE', v_id_pedido_real
          );
        END;
      END IF;
      END IF;

      IF v_status <> 0 THEN
	ROLLBACK;
	UPDATE pos_eventos_recibidos
	   SET status = 0, msg_resultado = 'Error en p_add_product_tmp: ' || v_message
	 WHERE event_uuid = v_event_uuid;
	COMMIT;
	apex_json.open_object;
	apex_json.write('status', 0);
	apex_json.write('message', 'Error agregando producto ' || v_line_idprodu || ': ' || v_message);
	apex_json.close_object;
	RETURN;
      END IF;
    END LOOP;

    -- 7. Convertir Pedido Temporal a Definitivo
    pack_pedidos.p_add_update_pedido (
      nidcompany   => v_idcompany,
      nidempresa   => v_idempresa,
      nidsuc	   => v_idsucu,
      nidpedtmp    => v_idped_cab_tmp,
      cuser	   => v_user,
      cflagmant    => 'N',
      nidserieped  => v_idserieped,
      nstaerr	   => v_status,
      cmsgerr	   => v_message,
      nidped	   => v_id_pedido_real
    );

    IF v_status <> 0 OR v_id_pedido_real <= 0 THEN
      ROLLBACK;
      UPDATE pos_eventos_recibidos
	 SET status = 0, msg_resultado = 'Error en p_add_update_pedido: ' || v_message
       WHERE event_uuid = v_event_uuid;
      COMMIT;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error consolidando pedido: ' || v_message);
      apex_json.close_object;
      RETURN;
    END IF;

    -- 8. Generar Documento de Venta y Movimiento de Almacen (Kardex)
    pack_pedidos.p_genera_pedido (
      nidcompany   => v_idcompany,
      nidemp	   => v_idempresa,
      nidsuc	   => v_idsucu,
      nidpedido    => v_id_pedido_real,
      dfechadocvta => v_fecha,
      dfechapago   => v_fecha,
      cuser	   => v_user,
      nidsesion    => v_session_id,
      nidnrodoc    => v_id_nrodoc_gen,
      nStaErr           => v_status,
        cMsgErr           => v_message
      );
      IF NVL(v_status, 0) = 0 THEN
        DECLARE
          v_idope_pag NUMBER;
          v_tipomov_pag NUMBER := 1;
          v_tipofpag_pag NUMBER := 0;
        BEGIN
          BEGIN
            SELECT NVL(f.tipomov, 1), NVL(f.tipoformapag, 0)
              INTO v_tipomov_pag, v_tipofpag_pag
              FROM formapago f
             WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.idpago = v_pago_idpago AND ROWNUM = 1;
          EXCEPTION WHEN NO_DATA_FOUND THEN NULL;
          END;
          IF v_tipofpag_pag IN (4, 5) THEN
            pack_cobranzas.p_Valida_NroOperacion(
              nidcompany      => v_idcompany,
              nidempresa      => v_idempresa,
              nTipoFormaPag   => v_tipofpag_pag,
              nidbanco        => v_pago_banco,
              nidctaban       => v_pago_ctaban,
              cnroope_chqlet  => v_pago_nroope,
              dfechamov       => v_fecha,
              dfechadepo_dife => NULL,
              nIdProvCli      => v_idprovclie,
              nidope_sesion   => NULL,
              nStaErr         => v_status,
              cMsgErr         => v_message,
              cFlujo          => 'CXC'
            );
            IF NVL(v_status, 0) <> 0 THEN
              RAISE_APPLICATION_ERROR(-20009, 'Validacion nro_operacion: ' || v_message);
            END IF;
          END IF;
          v_idope_pag := lib.f_genera_correlativo_ID(v_idcompany, 'DOCUMENTOS_PAGOS', 'IDOPE', v_user, v_status, v_message);
          INSERT INTO documentos_pagos (
            idope, idcompany, idempresa, idsucu, tipodocpago, idnroordenpago, idtdocu, idnrodoc_cab, estado,
            idpago, fechamov, idmoneda, tipocambio, idcaja, importe, conversion, dife_cambio, idbanco,
            idctaban, nroope_chqlet, fechadepo_dife, seccion, agencia, idtdocu_ref, idnrodoccab_refe,
            nrodocumento_ref, fecha_ref, saldo_ref, glosa, idpersonal, idtransporte, gps_latitud, gps_longitud,
            valor_retencion, tipomov, tipoformapag, nroope_caja, flag_aplica, vuelto, useradd, fecadd, stationadd, idnroped
          ) VALUES (
            v_idope_pag, v_idcompany, v_idempresa, v_idsucu, 7, v_id_pedido_real, v_tipodoc_vta_out, v_idnrodocvta, 1,
            TO_CHAR(v_pago_idpago), v_fecha, v_pago_moneda, v_pago_tc, v_idcaja, v_pago_monto, v_pago_monto * v_pago_tc, 0,
            CASE WHEN v_pago_banco > 0 THEN v_pago_banco ELSE NULL END,
            CASE WHEN v_pago_ctaban > 0 THEN v_pago_ctaban ELSE NULL END,
            v_pago_nroope, NULL, '', '', NULL, NULL,
            '', NULL, 0, 'VENTA POS OFFLINE ' || v_event_uuid, v_idvend, NULL, 0, 0,
            0, v_tipomov_pag, v_tipofpag_pag, v_nroope, 1, 0, v_user, SYSDATE, 'POS_OFFLINE', v_id_pedido_real
          );
        END;
      END IF;

    IF v_status <> 0 THEN
      pack_pedidos.p_delete_pedido(v_idcompany, v_idempresa, v_id_pedido_real, v_user, v_status, v_message);
      ROLLBACK;
      UPDATE pos_eventos_recibidos
	 SET status = 0, msg_resultado = 'Error en p_genera_pedido: ' || v_message
       WHERE event_uuid = v_event_uuid;
      COMMIT;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error generando documento de venta: ' || v_message);
      apex_json.close_object;
      RETURN;
    END IF;

    -- 9. Obtener ID del Documento Fiscal generado (DOCUMENTOS_CAB.iddocumento)
    BEGIN
      SELECT v.idtdocu, v.idnrodocvta_cxc, v.nrodocvta
	INTO v_tipodoc_vta_out, v_idnrodocvta, v_nrodocvta
	FROM pedido_cab p
       INNER JOIN ventas_cab v ON (p.idnrodocvta = v.idnrodocvta AND p.idempresa = v.idempresa)
       WHERE p.idpedcab = v_id_pedido_real AND p.idempresa = v_idempresa;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
	v_idnrodocvta := v_id_nrodoc_gen;
	v_nrodocvta := v_series_id || '-' || LPAD(TO_CHAR(v_correlativo), 8, '0');
    END;

    -- 10. Registrar pagos y amortizaciones directamente sobre el documento de venta
    v_count_pagos := NVL(apex_json.get_count(p_path => 'pagos'), 0);
    IF v_count_pagos > 0 THEN
      FOR j IN 1..v_count_pagos LOOP
	v_pago_idpago := NVL(apex_json.get_number(p_path => 'pagos[%d].idpago', p0 => j), 1);
	v_pago_monto  := apex_json.get_number(p_path => 'pagos[%d].monto', p0 => j);
	v_pago_moneda := NVL(apex_json.get_varchar2(p_path => 'pagos[%d].idmoneda', p0 => j), v_idmoneda);
	v_pago_tc     := NVL(apex_json.get_number(p_path => 'pagos[%d].tipo_cambio', p0 => j), v_tipocambio);
	v_pago_banco  := NVL(apex_json.get_number(p_path => 'pagos[%d].idbanco', p0 => j), 0);
	v_pago_ctaban := NVL(apex_json.get_number(p_path => 'pagos[%d].idctaban', p0 => j), 0);
	v_pago_nroope := apex_json.get_varchar2(p_path => 'pagos[%d].nroope', p0 => j);

	BEGIN
	  SELECT f.idpago
	    INTO v_pago_idpago
	    FROM formapago f
	   WHERE f.idcompany = v_idcompany
	     AND f.idempresa = v_idempresa
	     AND (f.idpago = v_pago_idpago OR (v_pago_idpago <= 1 AND UPPER(f.descripcion) LIKE '%EFECTIVO%'))
	     AND f.estado = 1
	     AND ROWNUM = 1;
	EXCEPTION
	  WHEN OTHERS THEN
	    BEGIN
	      SELECT f.idpago INTO v_pago_idpago
		FROM formapago f
	       WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND UPPER(f.descripcion) LIKE '%EFECTIVO%' AND f.estado = 1 AND ROWNUM = 1;
	    EXCEPTION
	      WHEN OTHERS THEN
		SELECT f.idpago INTO v_pago_idpago
		  FROM formapago f
		 WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.estado = 1 AND ROWNUM = 1;
	    END;
	END;

	-- p_Add_Cobranza_TMP omitted to avoid non-autonomous intermediate commit
            pack_cta_cobrar_pagar.p_AddDetaMovi(
	  nidcompany	    => v_idcompany,
	  nidempresa	    => v_idempresa,
	  nidsuc	    => v_idsucu,
	  ntipodocpago	    => 7,
	  nidnroordenpago   => v_id_pedido_real,
	  nidtdocu	    => v_tipodoc_vta_out,
	  nidnrodoc_cab     => v_idnrodocvta,
	  nestado	    => 1,
	  nidpago	    => v_pago_idpago,
	  dfechamov	    => v_fecha,
	  cidmoneda	    => v_pago_moneda,
	  ntipocambio	    => v_pago_tc,
	  nidcaja	    => v_idcaja,
	  nimporte	    => v_pago_monto,
	  nconversion	    => v_pago_monto * v_pago_tc,
	  nidbanco	    => CASE WHEN v_pago_banco > 0 THEN v_pago_banco ELSE NULL END,
	  nidctaban	    => CASE WHEN v_pago_ctaban > 0 THEN v_pago_ctaban ELSE NULL END,
	  cnroope_chqlet    => v_pago_nroope,
	  dfechadepo_dife   => NULL,
	  cseccion	    => '',
	  cagencia	    => '',
	  nidtdocu_ref	    => NULL,
	  nidnrodoccab_refe => NULL,
	  cnrodocumento_ref => '',
	  dfecha_ref	    => NULL,
	  nsaldo_ref	    => 0,
	  cglosa	    => 'VENTA POS OFFLINE ' || v_event_uuid,
	  nidpersonal	    => v_idvend,
	  nidtransporte     => NULL,
	  ngps_latitud	    => 0,
	  ngps_longitud     => 0,
	  nvalor_retencion  => 0,
	  ntipomov	    => 1,
	  ntipoformapag     => 0,
	  nnroope_caja	    => v_nroope,
	  nflag_aplica	    => 1,
	  nvuelto	    => 0,
	  nidnroped	    => v_id_pedido_real,
	  cUsuaccion	    => v_user,
	  nFlagCOMMIT	    => 0,
	  nIdNroOpe	    => v_nroope,
	  nStaErr           => v_status,
        cMsgErr           => v_message
      );
      IF NVL(v_status, 0) = 0 THEN
        DECLARE
          v_idope_pag NUMBER;
          v_tipomov_pag NUMBER := 1;
          v_tipofpag_pag NUMBER := 0;
        BEGIN
          BEGIN
            SELECT NVL(f.tipomov, 1), NVL(f.tipoformapag, 0)
              INTO v_tipomov_pag, v_tipofpag_pag
              FROM formapago f
             WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.idpago = v_pago_idpago AND ROWNUM = 1;
          EXCEPTION WHEN NO_DATA_FOUND THEN NULL;
          END;
          IF v_tipofpag_pag IN (4, 5) THEN
            pack_cobranzas.p_Valida_NroOperacion(
              nidcompany      => v_idcompany,
              nidempresa      => v_idempresa,
              nTipoFormaPag   => v_tipofpag_pag,
              nidbanco        => v_pago_banco,
              nidctaban       => v_pago_ctaban,
              cnroope_chqlet  => v_pago_nroope,
              dfechamov       => v_fecha,
              dfechadepo_dife => NULL,
              nIdProvCli      => v_idprovclie,
              nidope_sesion   => NULL,
              nStaErr         => v_status,
              cMsgErr         => v_message,
              cFlujo          => 'CXC'
            );
            IF NVL(v_status, 0) <> 0 THEN
              RAISE_APPLICATION_ERROR(-20009, 'Validacion nro_operacion: ' || v_message);
            END IF;
          END IF;
          v_idope_pag := lib.f_genera_correlativo_ID(v_idcompany, 'DOCUMENTOS_PAGOS', 'IDOPE', v_user, v_status, v_message);
          INSERT INTO documentos_pagos (
            idope, idcompany, idempresa, idsucu, tipodocpago, idnroordenpago, idtdocu, idnrodoc_cab, estado,
            idpago, fechamov, idmoneda, tipocambio, idcaja, importe, conversion, dife_cambio, idbanco,
            idctaban, nroope_chqlet, fechadepo_dife, seccion, agencia, idtdocu_ref, idnrodoccab_refe,
            nrodocumento_ref, fecha_ref, saldo_ref, glosa, idpersonal, idtransporte, gps_latitud, gps_longitud,
            valor_retencion, tipomov, tipoformapag, nroope_caja, flag_aplica, vuelto, useradd, fecadd, stationadd, idnroped
          ) VALUES (
            v_idope_pag, v_idcompany, v_idempresa, v_idsucu, 7, v_id_pedido_real, v_tipodoc_vta_out, v_idnrodocvta, 1,
            TO_CHAR(v_pago_idpago), v_fecha, v_pago_moneda, v_pago_tc, v_idcaja, v_pago_monto, v_pago_monto * v_pago_tc, 0,
            CASE WHEN v_pago_banco > 0 THEN v_pago_banco ELSE NULL END,
            CASE WHEN v_pago_ctaban > 0 THEN v_pago_ctaban ELSE NULL END,
            v_pago_nroope, NULL, '', '', NULL, NULL,
            '', NULL, 0, 'VENTA POS OFFLINE ' || v_event_uuid, v_idvend, NULL, 0, 0,
            0, v_tipomov_pag, v_tipofpag_pag, v_nroope, 1, 0, v_user, SYSDATE, 'POS_OFFLINE', v_id_pedido_real
          );
        END;
      END IF;
      END LOOP;
    ELSE
      BEGIN
	SELECT f.idpago INTO v_pago_idpago
	  FROM formapago f
	 WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND UPPER(f.descripcion) LIKE '%EFECTIVO%' AND f.estado = 1 AND ROWNUM = 1;
      EXCEPTION
	WHEN OTHERS THEN
	  SELECT f.idpago INTO v_pago_idpago
	    FROM formapago f
	   WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.estado = 1 AND ROWNUM = 1;
      END;

      -- p_Add_Cobranza_TMP omitted to avoid non-autonomous intermediate commit
            pack_cta_cobrar_pagar.p_AddDetaMovi(
	nidcompany	  => v_idcompany,
	nidempresa	  => v_idempresa,
	nidsuc		  => v_idsucu,
	ntipodocpago	  => 7,
	nidnroordenpago   => v_id_pedido_real,
	nidtdocu	  => v_tipodoc_vta_out,
	nidnrodoc_cab	  => v_idnrodocvta,
	nestado 	  => 1,
	nidpago 	  => v_pago_idpago,
	dfechamov	  => v_fecha,
	cidmoneda	  => v_idmoneda,
	ntipocambio	  => v_tipocambio,
	nidcaja 	  => v_idcaja,
	nimporte	  => v_total,
	nconversion	  => v_total * v_tipocambio,
	nidbanco	  => NULL,
	nidctaban	  => NULL,
	cnroope_chqlet	  => '',
	dfechadepo_dife   => NULL,
	cseccion	  => '',
	cagencia	  => '',
	nidtdocu_ref	  => NULL,
	nidnrodoccab_refe => NULL,
	cnrodocumento_ref => '',
	dfecha_ref	  => NULL,
	nsaldo_ref	  => 0,
	cglosa		  => 'VENTA POS OFFLINE ' || v_event_uuid,
	nidpersonal	  => v_idvend,
	nidtransporte	  => NULL,
	ngps_latitud	  => 0,
	ngps_longitud	  => 0,
	nvalor_retencion  => 0,
	ntipomov	  => 1,
	ntipoformapag	  => 0,
	nnroope_caja	  => v_nroope,
	nflag_aplica	  => 1,
	nvuelto 	  => 0,
	nidnroped	  => v_id_pedido_real,
	cUsuaccion	  => v_user,
	nFlagCOMMIT	  => 0,
	nIdNroOpe	  => v_nroope,
	nStaErr           => v_status,
        cMsgErr           => v_message
      );
      IF NVL(v_status, 0) = 0 THEN
        DECLARE
          v_idope_pag NUMBER;
          v_tipomov_pag NUMBER := 1;
          v_tipofpag_pag NUMBER := 0;
        BEGIN
          BEGIN
            SELECT NVL(f.tipomov, 1), NVL(f.tipoformapag, 0)
              INTO v_tipomov_pag, v_tipofpag_pag
              FROM formapago f
             WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.idpago = v_pago_idpago AND ROWNUM = 1;
          EXCEPTION WHEN NO_DATA_FOUND THEN NULL;
          END;
          IF v_tipofpag_pag IN (4, 5) THEN
            pack_cobranzas.p_Valida_NroOperacion(
              nidcompany      => v_idcompany,
              nidempresa      => v_idempresa,
              nTipoFormaPag   => v_tipofpag_pag,
              nidbanco        => v_pago_banco,
              nidctaban       => v_pago_ctaban,
              cnroope_chqlet  => v_pago_nroope,
              dfechamov       => v_fecha,
              dfechadepo_dife => NULL,
              nIdProvCli      => v_idprovclie,
              nidope_sesion   => NULL,
              nStaErr         => v_status,
              cMsgErr         => v_message,
              cFlujo          => 'CXC'
            );
            IF NVL(v_status, 0) <> 0 THEN
              RAISE_APPLICATION_ERROR(-20009, 'Validacion nro_operacion: ' || v_message);
            END IF;
          END IF;
          v_idope_pag := lib.f_genera_correlativo_ID(v_idcompany, 'DOCUMENTOS_PAGOS', 'IDOPE', v_user, v_status, v_message);
          INSERT INTO documentos_pagos (
            idope, idcompany, idempresa, idsucu, tipodocpago, idnroordenpago, idtdocu, idnrodoc_cab, estado,
            idpago, fechamov, idmoneda, tipocambio, idcaja, importe, conversion, dife_cambio, idbanco,
            idctaban, nroope_chqlet, fechadepo_dife, seccion, agencia, idtdocu_ref, idnrodoccab_refe,
            nrodocumento_ref, fecha_ref, saldo_ref, glosa, idpersonal, idtransporte, gps_latitud, gps_longitud,
            valor_retencion, tipomov, tipoformapag, nroope_caja, flag_aplica, vuelto, useradd, fecadd, stationadd, idnroped
          ) VALUES (
            v_idope_pag, v_idcompany, v_idempresa, v_idsucu, 7, v_id_pedido_real, v_tipodoc_vta_out, v_idnrodocvta, 1,
            TO_CHAR(v_pago_idpago), v_fecha, v_pago_moneda, v_pago_tc, v_idcaja, v_pago_monto, v_pago_monto * v_pago_tc, 0,
            CASE WHEN v_pago_banco > 0 THEN v_pago_banco ELSE NULL END,
            CASE WHEN v_pago_ctaban > 0 THEN v_pago_ctaban ELSE NULL END,
            v_pago_nroope, NULL, '', '', NULL, NULL,
            '', NULL, 0, 'VENTA POS OFFLINE ' || v_event_uuid, v_idvend, NULL, 0, 0,
            0, v_tipomov_pag, v_tipofpag_pag, v_nroope, 1, 0, v_user, SYSDATE, 'POS_OFFLINE', v_id_pedido_real
          );
        END;
      END IF;
    END IF;

    -- 11. Grabar amortizaciones oficiales en DOCUMENTOS_PAGOS
    pack_cobranzas.P_graba_Amortiza_DocPagos (
      nidcompany      => v_idcompany,
      nidempresa      => v_idempresa,
      nidsuc	      => v_idsucu,
      nidope_sesion   => v_session_id,
      tipodocpago     => 7,
      idnroordenpago  => v_id_pedido_real,
      niddocvta       => v_idnrodocvta,
      cusuaccion      => v_user,
      nflagcommit     => 0,
      nStaErr           => v_status,
        cMsgErr           => v_message
      );
      IF NVL(v_status, 0) = 0 THEN
        DECLARE
          v_idope_pag NUMBER;
          v_tipomov_pag NUMBER := 1;
          v_tipofpag_pag NUMBER := 0;
        BEGIN
          BEGIN
            SELECT NVL(f.tipomov, 1), NVL(f.tipoformapag, 0)
              INTO v_tipomov_pag, v_tipofpag_pag
              FROM formapago f
             WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.idpago = v_pago_idpago AND ROWNUM = 1;
          EXCEPTION WHEN NO_DATA_FOUND THEN NULL;
          END;
          IF v_tipofpag_pag IN (4, 5) THEN
            pack_cobranzas.p_Valida_NroOperacion(
              nidcompany      => v_idcompany,
              nidempresa      => v_idempresa,
              nTipoFormaPag   => v_tipofpag_pag,
              nidbanco        => v_pago_banco,
              nidctaban       => v_pago_ctaban,
              cnroope_chqlet  => v_pago_nroope,
              dfechamov       => v_fecha,
              dfechadepo_dife => NULL,
              nIdProvCli      => v_idprovclie,
              nidope_sesion   => NULL,
              nStaErr         => v_status,
              cMsgErr         => v_message,
              cFlujo          => 'CXC'
            );
            IF NVL(v_status, 0) <> 0 THEN
              RAISE_APPLICATION_ERROR(-20009, 'Validacion nro_operacion: ' || v_message);
            END IF;
          END IF;
          v_idope_pag := lib.f_genera_correlativo_ID(v_idcompany, 'DOCUMENTOS_PAGOS', 'IDOPE', v_user, v_status, v_message);
          INSERT INTO documentos_pagos (
            idope, idcompany, idempresa, idsucu, tipodocpago, idnroordenpago, idtdocu, idnrodoc_cab, estado,
            idpago, fechamov, idmoneda, tipocambio, idcaja, importe, conversion, dife_cambio, idbanco,
            idctaban, nroope_chqlet, fechadepo_dife, seccion, agencia, idtdocu_ref, idnrodoccab_refe,
            nrodocumento_ref, fecha_ref, saldo_ref, glosa, idpersonal, idtransporte, gps_latitud, gps_longitud,
            valor_retencion, tipomov, tipoformapag, nroope_caja, flag_aplica, vuelto, useradd, fecadd, stationadd, idnroped
          ) VALUES (
            v_idope_pag, v_idcompany, v_idempresa, v_idsucu, 7, v_id_pedido_real, v_tipodoc_vta_out, v_idnrodocvta, 1,
            TO_CHAR(v_pago_idpago), v_fecha, v_pago_moneda, v_pago_tc, v_idcaja, v_pago_monto, v_pago_monto * v_pago_tc, 0,
            CASE WHEN v_pago_banco > 0 THEN v_pago_banco ELSE NULL END,
            CASE WHEN v_pago_ctaban > 0 THEN v_pago_ctaban ELSE NULL END,
            v_pago_nroope, NULL, '', '', NULL, NULL,
            '', NULL, 0, 'VENTA POS OFFLINE ' || v_event_uuid, v_idvend, NULL, 0, 0,
            0, v_tipomov_pag, v_tipofpag_pag, v_nroope, 1, 0, v_user, SYSDATE, 'POS_OFFLINE', v_id_pedido_real
          );
        END;
      END IF;

    -- 12. Actualizar saldo oficial en DOCUMENTOS_CAB y PEDIDO_CAB
    UPDATE documentos_cab
       SET saldo = GREATEST(0, NVL(saldo, 0) - v_total)
     WHERE iddocumento = v_idnrodocvta;

    UPDATE pedido_cab
       SET saldo = 0
     WHERE idpedcab = v_id_pedido_real;

    -- 13. Actualizar Registro de Evento Exitoso
    UPDATE pos_eventos_recibidos
       SET idpedcab	 = v_id_pedido_real,
	   idnrodocvta	 = v_idnrodocvta,
	   correlativo	 = v_nrodocvta,
	   total_venta	 = v_total,
	   status	 = 1,
	   msg_resultado = 'PROCESADO EXITOSAMENTE'
     WHERE event_uuid	 = v_event_uuid;

    COMMIT;

    lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_procesar_evento_venta',
      'Exito event_uuid:' || v_event_uuid || ' Ped:' || v_id_pedido_real || ' Doc:' || v_idnrodocvta || ' Nro:' || v_nrodocvta, 'venta_offline');

    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Venta offline procesada y consolidada exitosamente en el ERP.');
    apex_json.write('event_uuid', v_event_uuid);
    apex_json.write('idpedcab', v_id_pedido_real);
    apex_json.write('idnrodocvta', v_idnrodocvta);
    apex_json.write('nrodocvta', v_nrodocvta);
    apex_json.close_object;

  EXCEPTION
    WHEN e_deadlock THEN
      ROLLBACK;
      UPDATE pos_eventos_recibidos
	 SET status = 0, msg_resultado = 'Deadlock al procesar venta: Por favor reintentar.'
       WHERE event_uuid = v_event_uuid;
      COMMIT;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Bloqueo temporal en base de datos. Reintento programado.');
      apex_json.close_object;
    WHEN OTHERS THEN
      ROLLBACK;
      v_message := SUBSTR(SQLERRM || ' ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE, 1, 950);
      lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_procesar_evento_venta', 'Error: '||v_message, 'error');
      UPDATE pos_eventos_recibidos
	 SET status = 0, msg_resultado = 'Error: ' || v_message
       WHERE event_uuid = v_event_uuid;
      COMMIT;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error interno procesando evento de venta: ' || v_message);
      apex_json.close_object;
  END p_procesar_evento_venta;

  -- 20. REGISTRO Y ACTUALIZACION DE DISPOSITIVOS POS
  PROCEDURE p_registrar_dispositivo_pos(
     pDeviceUuid       IN VARCHAR2,
     pCompanyId        IN NUMBER,
     pEmpresaId        IN NUMBER,
     pSucursalId       IN NUMBER,
     pCodDispositivo   IN VARCHAR2 DEFAULT NULL,
     pNombreEquipo     IN VARCHAR2 DEFAULT NULL,
     pTipoEquipo       IN VARCHAR2 DEFAULT 'PC_WINDOWS',
     pModoOperativo    IN VARCHAR2 DEFAULT 'PUNTO_VENTA',
     pIdCajaDefa       IN NUMBER DEFAULT NULL,
     pIdAlmaDefa       IN NUMBER DEFAULT NULL,
     pTemaVisual       IN VARCHAR2 DEFAULT 'DARK',
     pFlagTactil       IN NUMBER DEFAULT 1,
     pTecladoVirtual   IN VARCHAR2 DEFAULT 'AUTO',
     pEscalaFuente     IN NUMBER DEFAULT 1.0,
     pImpresoraNombre  IN VARCHAR2 DEFAULT NULL,
     pImpresoraAncho   IN NUMBER DEFAULT 80,
     pNroCopias        IN NUMBER DEFAULT 1,
     pBalanzaPuerto    IN VARCHAR2 DEFAULT NULL,
     pVersionApp       IN VARCHAR2 DEFAULT NULL,
     pUser	       IN VARCHAR2 DEFAULT 'POS_OFFLINE'
  ) IS
    v_iddispositivo NUMBER := 0;
    vLog VARCHAR2(4000);
  BEGIN
    vLog := 'device_uuid:'||pDeviceUuid||' sucursal:'||pSucursalId||' modo:'||pModoOperativo;
    lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_registrar_dispositivo_pos', vLog, 'pos_device');

    BEGIN
      SELECT iddispositivo INTO v_iddispositivo
	FROM pos_dispositivo
       WHERE device_uuid = pDeviceUuid;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
	v_iddispositivo := 0;
    END;

    IF v_iddispositivo > 0 THEN
      UPDATE pos_dispositivo
	 SET idcompany	      = pCompanyId,
	     idempresa	      = pEmpresaId,
	     idsucu	      = pSucursalId,
	     cod_dispositivo  = NVL(pCodDispositivo, cod_dispositivo),
	     nombre_equipo    = NVL(pNombreEquipo, nombre_equipo),
	     tipo_equipo      = NVL(pTipoEquipo, tipo_equipo),
	     modo_operativo   = NVL(pModoOperativo, modo_operativo),
	     idcaja_defa      = pIdCajaDefa,
	     idalma_defa      = pIdAlmaDefa,
	     tema_visual      = NVL(pTemaVisual, tema_visual),
	     flag_tactil      = NVL(pFlagTactil, flag_tactil),
	     teclado_virtual  = NVL(pTecladoVirtual, teclado_virtual),
	     escala_fuente    = NVL(pEscalaFuente, escala_fuente),
	     impresora_nombre = NVL(pImpresoraNombre, impresora_nombre),
	     impresora_ancho  = NVL(pImpresoraAncho, impresora_ancho),
	     nro_copias       = NVL(pNroCopias, nro_copias),
	     balanza_puerto   = NVL(pBalanzaPuerto, balanza_puerto),
	     version_app      = NVL(pVersionApp, version_app),
	     ult_sync_ts      = SYSDATE,
	     usumod	      = pUser,
	     fecmod	      = SYSDATE,
	     stationmod       = 'POS_WAN'
       WHERE iddispositivo    = v_iddispositivo;
    ELSE
      SELECT secu_pos_dispositivo.NEXTVAL INTO v_iddispositivo FROM dual;
      INSERT INTO pos_dispositivo (
	iddispositivo, device_uuid, idcompany, idempresa, idsucu,
	cod_dispositivo, nombre_equipo, tipo_equipo, modo_operativo,
	idcaja_defa, idalma_defa, tema_visual, flag_tactil, teclado_virtual,
	escala_fuente, impresora_nombre, impresora_ancho, nro_copias,
	balanza_puerto, ult_sync_ts, version_app, estado,
	usuadd, fecadd, stationadd
      ) VALUES (
	v_iddispositivo, pDeviceUuid, pCompanyId, pEmpresaId, pSucursalId,
	NVL(pCodDispositivo, 'POS-'||pSucursalId||'-'||v_iddispositivo),
	NVL(pNombreEquipo, 'Terminal '||v_iddispositivo),
	NVL(pTipoEquipo, 'PC_WINDOWS'),
	NVL(pModoOperativo, 'PUNTO_VENTA'),
	pIdCajaDefa, pIdAlmaDefa,
	NVL(pTemaVisual, 'DARK'),
	NVL(pFlagTactil, 1),
	NVL(pTecladoVirtual, 'AUTO'),
	NVL(pEscalaFuente, 1.0),
	pImpresoraNombre,
	NVL(pImpresoraAncho, 80),
	NVL(pNroCopias, 1),
	pBalanzaPuerto,
	SYSDATE, pVersionApp, 1,
	pUser, SYSDATE, 'POS_WAN'
      );
    END IF;
    COMMIT;

    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('message', 'Dispositivo POS registrado y configurado exitosamente.');
    apex_json.open_object('data');
    apex_json.write('iddispositivo', v_iddispositivo);
    apex_json.write('device_uuid', pDeviceUuid);
    apex_json.write('modo_operativo', pModoOperativo);
    apex_json.write('idcaja_defa', pIdCajaDefa);
    apex_json.write('tema_visual', pTemaVisual);
    apex_json.write('flag_tactil', pFlagTactil);
    apex_json.write('teclado_virtual', pTecladoVirtual);
    apex_json.close_object;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      lib.p_log_transac(pCompanyId, pEmpresaId, 'PACK_APIREST_ERPYCLOUD.p_registrar_dispositivo_pos', 'Error: '||SQLERRM, 'error');
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error registrando dispositivo: ' || SQLERRM);
      apex_json.close_object;
  END p_registrar_dispositivo_pos;

  -- 21. CONSULTA DE DISPOSITIVOS POS
  PROCEDURE p_get_dispositivo_pos(
     pDeviceUuid       IN VARCHAR2,
     pCompanyId        IN NUMBER,
     pEmpresaId        IN NUMBER,
     pSucursalId       IN NUMBER
  ) IS
    v_found BOOLEAN := FALSE;
  BEGIN
    FOR d IN (
      SELECT *
	FROM pos_dispositivo
       WHERE device_uuid = pDeviceUuid
	 AND idcompany = pCompanyId
	 AND idempresa = pEmpresaId
	 AND estado = 1
	 AND ROWNUM = 1
    ) LOOP
      v_found := TRUE;
      apex_json.open_object;
      apex_json.write('status', 1);
      apex_json.write('message', 'Configuracion de dispositivo POS recuperada.');
      apex_json.open_object('data');
      apex_json.write('iddispositivo', d.iddispositivo);
      apex_json.write('device_uuid', d.device_uuid);
      apex_json.write('cod_dispositivo', d.cod_dispositivo);
      apex_json.write('nombre_equipo', d.nombre_equipo);
      apex_json.write('tipo_equipo', d.tipo_equipo);
      apex_json.write('modo_operativo', d.modo_operativo);
      apex_json.write('idcaja_defa', d.idcaja_defa);
      apex_json.write('idalma_defa', d.idalma_defa);
      apex_json.write('tema_visual', d.tema_visual);
      apex_json.write('flag_tactil', d.flag_tactil);
      apex_json.write('teclado_virtual', d.teclado_virtual);
      apex_json.write('escala_fuente', d.escala_fuente);
      apex_json.write('impresora_nombre', d.impresora_nombre);
      apex_json.write('impresora_ancho', d.impresora_ancho);
      apex_json.write('nro_copias', d.nro_copias);
      apex_json.write('balanza_puerto', d.balanza_puerto);
      apex_json.write('version_app', d.version_app);
      apex_json.close_object;
      apex_json.close_object;
    END LOOP;

    IF NOT v_found THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Dispositivo no encontrado en el ERP.');
      apex_json.close_object;
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', 'Error al consultar dispositivo: ' || SQLERRM);
      apex_json.close_object;
  END p_get_dispositivo_pos;

  -- ==========================================================================
  -- 22. CAPABILITIES DEL RECEPTOR ERP (GET /pos/capabilities)
  -- ==========================================================================
  PROCEDURE p_get_capabilities IS
  BEGIN
    apex_json.open_object;
    apex_json.write('bundle_protocol', 2);
    apex_json.write('atomic_bundle', true);
    apex_json.write('preserve_numbering', true);
    apex_json.write('preserve_totals', true);
    apex_json.write('physical_allocations', true);
    apex_json.write('api_version', '2.0.0');
    apex_json.write('schema_revision', '2026-10-26');
    apex_json.write('server_time', TO_CHAR(SYSTIMESTAMP AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"'));
    apex_json.close_object;
  END p_get_capabilities;

  -- ==========================================================================
  -- 23. RECEPCION ATOMICA DE CONJUNTOS DE VENTA (POST /sales/bundles)
  -- ==========================================================================

  -- --------------------------------------------------------------------------
  -- 23.0 FUNCION DE VALIDACION DE AUTENTICACION Y SCOPE (ERP-V2-05)
  -- --------------------------------------------------------------------------
  FUNCTION f_validate_auth(
    p_authorization IN VARCHAR2,
    p_company_id    IN NUMBER,
    p_empresa_id    IN NUMBER,
    p_sucu_id       IN NUMBER,
    p_caja_id       IN NUMBER,
    p_broker_uuid   IN VARCHAR2,
    p_error_code    OUT VARCHAR2,
    p_error_msg     OUT VARCHAR2,
    p_is_v2         IN BOOLEAN DEFAULT FALSE
  ) RETURN BOOLEAN IS
    v_token VARCHAR2(1000);
    v_count NUMBER := 0;
    v_tok_company NUMBER;
    v_tok_empresa NUMBER;
  BEGIN
    -- 1. Verificar presencia de cabecera Authorization
    IF p_authorization IS NULL OR LENGTH(TRIM(p_authorization)) = 0 THEN
      p_error_code := 'UNAUTHORIZED';
      p_error_msg  := 'Cabecera Authorization (Bearer Token) requerida.';
      RETURN FALSE;
    END IF;

    -- 2. Extraer token
    IF UPPER(SUBSTR(TRIM(p_authorization), 1, 7)) = 'BEARER ' THEN
      v_token := TRIM(SUBSTR(TRIM(p_authorization), 8));
    ELSE
      v_token := TRIM(p_authorization);
    END IF;

    IF v_token IS NULL OR LENGTH(v_token) = 0 THEN
      p_error_code := 'UNAUTHORIZED';
      p_error_msg  := 'Token Bearer vacio o formato invalido.';
      RETURN FALSE;
    END IF;

    -- 3. Validar token contra USUARIOS_WEB_TOKEN
    BEGIN
      SELECT idcompany, idempresa
        INTO v_tok_company, v_tok_empresa
        FROM usuarios_web_token
       WHERE token = v_token
         AND (expirydate IS NULL OR expirydate >= SYSDATE)
         AND ROWNUM = 1;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
        p_error_code := 'UNAUTHORIZED';
        p_error_msg  := 'Token invalido o expirado.';
        RETURN FALSE;
    END;

    -- Si se paso company/empresa especifica, verificar pertenencia
    IF p_company_id IS NOT NULL AND p_company_id > 0 THEN
      IF v_tok_company <> p_company_id THEN
        p_error_code := 'FORBIDDEN_SCOPE';
        p_error_msg  := 'Token no corresponde a company ' || p_company_id;
        RETURN FALSE;
      END IF;
    END IF;

    IF p_empresa_id IS NOT NULL AND p_empresa_id > 0 THEN
      IF v_tok_empresa <> p_empresa_id THEN
        p_error_code := 'FORBIDDEN_SCOPE';
        p_error_msg  := 'Token no corresponde a empresa ' || p_empresa_id;
        RETURN FALSE;
      END IF;
    END IF;

    -- 4. Validar scope de sucursal
    IF p_sucu_id IS NOT NULL AND p_sucu_id > 0 THEN
      SELECT COUNT(*)
        INTO v_count
        FROM sucursal
       WHERE idcompany = v_tok_company
         AND idempresa = v_tok_empresa
         AND idsucu = p_sucu_id
         AND estado = 1;
      IF v_count = 0 THEN
        p_error_code := 'FORBIDDEN_SCOPE';
        p_error_msg  := 'Sucursal ' || p_sucu_id || ' no valida o inactiva en la empresa ' || v_tok_empresa;
        RETURN FALSE;
      END IF;
    END IF;

    -- 5. Validar scope de caja y asignacion a sucursal en CAJA_SUC (R3-P1)
    IF p_caja_id IS NOT NULL AND p_caja_id > 0 THEN
      SELECT COUNT(*)
        INTO v_count
        FROM caja
       WHERE idcompany = v_tok_company
         AND idempresa = v_tok_empresa
         AND idcaja = p_caja_id
         AND estado = 1;
      IF v_count = 0 THEN
        p_error_code := 'FORBIDDEN_SCOPE';
        p_error_msg  := 'Caja ' || p_caja_id || ' no autorizada o inactiva en la empresa ' || v_tok_empresa;
        RETURN FALSE;
      END IF;

      IF p_sucu_id IS NOT NULL AND p_sucu_id > 0 THEN
        SELECT COUNT(*)
          INTO v_count
          FROM caja_suc
         WHERE idcompany = v_tok_company
           AND idempresa = v_tok_empresa
           AND idsucu = p_sucu_id
           AND idcaja = p_caja_id
           AND estado = 1;
        IF v_count = 0 THEN
          p_error_code := 'FORBIDDEN_SCOPE';
          p_error_msg  := 'Caja ' || p_caja_id || ' no esta asignada a la sucursal ' || p_sucu_id;
          RETURN FALSE;
        END IF;
      END IF;
    END IF;

    -- 6. Validar asignacion de terminal/broker en POS_DISPOSITIVO (R3-P1)
    IF p_is_v2 THEN
      IF p_broker_uuid IS NULL OR LENGTH(TRIM(p_broker_uuid)) = 0 THEN
        p_error_code := 'BROKER_DEVICE_REQUIRED';
        p_error_msg  := 'Cabecera X-Broker-UUID o broker_uuid requerida para endpoints V2.';
        RETURN FALSE;
      END IF;

      DECLARE
        v_disp_sucu NUMBER;
        v_disp_caja NUMBER;
        v_disp_estado NUMBER;
      BEGIN
        SELECT idsucu, idcaja_defa, estado
          INTO v_disp_sucu, v_disp_caja, v_disp_estado
          FROM pos_dispositivo
         WHERE idcompany = v_tok_company
           AND idempresa = v_tok_empresa
           AND device_uuid = TRIM(p_broker_uuid)
           AND ROWNUM = 1;

        IF v_disp_estado <> 1 THEN
          p_error_code := 'DEVICE_INACTIVE';
          p_error_msg  := 'Dispositivo ' || p_broker_uuid || ' se encuentra inactivo (estado=' || v_disp_estado || ').';
          RETURN FALSE;
        END IF;

        IF p_sucu_id IS NOT NULL AND v_disp_sucu IS NOT NULL AND v_disp_sucu <> p_sucu_id THEN
          p_error_code := 'FORBIDDEN_SCOPE';
          p_error_msg  := 'Dispositivo ' || p_broker_uuid || ' esta asignado a la sucursal ' || v_disp_sucu || ', no a ' || p_sucu_id;
          RETURN FALSE;
        END IF;

        IF p_caja_id IS NOT NULL AND v_disp_caja IS NOT NULL AND v_disp_caja <> p_caja_id THEN
          p_error_code := 'FORBIDDEN_SCOPE';
          p_error_msg  := 'Dispositivo ' || p_broker_uuid || ' esta asignado a la caja ' || v_disp_caja || ', no a ' || p_caja_id;
          RETURN FALSE;
        END IF;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN
          p_error_code := 'DEVICE_NOT_ENROLLED';
          p_error_msg  := 'Dispositivo ' || p_broker_uuid || ' no enrolado en la empresa ' || v_tok_empresa;
          RETURN FALSE;
      END;
    ELSE
      IF p_broker_uuid IS NOT NULL AND LENGTH(TRIM(p_broker_uuid)) > 0 THEN
        DECLARE
          v_disp_sucu NUMBER;
          v_disp_caja NUMBER;
        BEGIN
          SELECT idsucu, idcaja_defa
            INTO v_disp_sucu, v_disp_caja
            FROM pos_dispositivo
           WHERE idcompany = v_tok_company
             AND idempresa = v_tok_empresa
             AND device_uuid = TRIM(p_broker_uuid)
             AND estado = 1
             AND ROWNUM = 1;

          IF p_sucu_id IS NOT NULL AND v_disp_sucu IS NOT NULL AND v_disp_sucu <> p_sucu_id THEN
            p_error_code := 'FORBIDDEN_SCOPE';
            p_error_msg  := 'Dispositivo ' || p_broker_uuid || ' esta asignado a la sucursal ' || v_disp_sucu || ', no a ' || p_sucu_id;
            RETURN FALSE;
          END IF;

          IF p_caja_id IS NOT NULL AND v_disp_caja IS NOT NULL AND v_disp_caja <> p_caja_id THEN
            p_error_code := 'FORBIDDEN_SCOPE';
            p_error_msg  := 'Dispositivo ' || p_broker_uuid || ' esta asignado a la caja ' || v_disp_caja || ', no a ' || p_caja_id;
            RETURN FALSE;
          END IF;
        EXCEPTION
          WHEN NO_DATA_FOUND THEN
            NULL;
        END;
      END IF;
    END IF;

    RETURN TRUE;
  EXCEPTION
    WHEN OTHERS THEN
      p_error_code := 'AUTH_ERROR';
      p_error_msg  := 'Error en f_validate_auth: ' || SQLERRM;
      RETURN FALSE;
  END f_validate_auth;

  -- --------------------------------------------------------------------------
  -- 23.0.1 FUNCION DE HASH CANONICO SHA-256 PARA CLOB (ERP-V2-01)
  -- --------------------------------------------------------------------------
  FUNCTION f_hash_clob(p_clob IN CLOB) RETURN VARCHAR2 IS
    v_blob       BLOB;
    v_dest_off   INTEGER := 1;
    v_src_off    INTEGER := 1;
    v_lang_ctx   INTEGER := DBMS_LOB.DEFAULT_LANG_CTX;
    v_warning    INTEGER;
    v_hash       RAW(32);
  BEGIN
    IF p_clob IS NULL OR DBMS_LOB.GETLENGTH(p_clob) = 0 THEN
      RETURN NULL;
    END IF;
    DBMS_LOB.CREATETEMPORARY(v_blob, TRUE);
    DBMS_LOB.CONVERTTOBLOB(
      dest_lob     => v_blob,
      src_clob     => p_clob,
      amount       => DBMS_LOB.LOBMAXSIZE,
      dest_offset  => v_dest_off,
      src_offset   => v_src_off,
      blob_csid    => 873,
      lang_context => v_lang_ctx,
      warning      => v_warning
    );
    v_hash := DBMS_CRYPTO.HASH(v_blob, DBMS_CRYPTO.HASH_SH256);
    DBMS_LOB.FREETEMPORARY(v_blob);
    RETURN LOWER(RAWTOHEX(v_hash));
  EXCEPTION
    WHEN OTHERS THEN
      IF DBMS_LOB.ISTEMPORARY(v_blob) = 1 THEN
        DBMS_LOB.FREETEMPORARY(v_blob);
      END IF;
      RAISE;
  END f_hash_clob;

  -- --------------------------------------------------------------------------
  -- 23.1 SOBRECARGA 1: RETROCOMPATIBILIDAD
  -- --------------------------------------------------------------------------
  PROCEDURE p_procesar_sales_bundle(
     pPayloadJson IN CLOB,
     pBrokerUuid  IN VARCHAR2 DEFAULT NULL,
     pBundleUuid  IN VARCHAR2 DEFAULT NULL
  ) IS
    v_http_status NUMBER;
  BEGIN
    p_procesar_sales_bundle(pPayloadJson, pBrokerUuid, pBundleUuid, NULL, v_http_status);
  END p_procesar_sales_bundle;

  -- --------------------------------------------------------------------------
  -- 23.2 SOBRECARGA PRINCIPAL: RECEPCION ATOMICA Y REGLAS DE NEGOCIO (ERP-V2-01..11)
  -- --------------------------------------------------------------------------
  PROCEDURE p_procesar_sales_bundle(
     pPayloadJson   IN CLOB,
     pBrokerUuid    IN VARCHAR2,
     pBundleUuid    IN VARCHAR2,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  ) IS
    v_protocol_version   NUMBER := 0;
    v_bundle_uuid        VARCHAR2(64);
    v_broker_uuid        VARCHAR2(64);
    v_declared_hash      VARCHAR2(256);
    v_calculated_hash    VARCHAR2(256);
    v_payload_hash       VARCHAR2(256);
    v_clean_clob         CLOB;
    v_preserve_num       BOOLEAN := TRUE;
    v_count_events       NUMBER := 0;

    v_existing_status    NUMBER;
    v_existing_hash      VARCHAR2(256);
    v_existing_ack       CLOB;

    v_existing_ev_bundle VARCHAR2(64);
    v_existing_ev_status NUMBER;

    v_ev_uuid            VARCHAR2(64);
    v_ev_index           NUMBER;
    v_ev_count           NUMBER;
    v_ev_idtdocu         NUMBER;
    v_ev_idnumf          NUMBER;
    v_ev_codsunat        VARCHAR2(10);
    v_ev_series_id       VARCHAR2(20);
    v_ev_correlativo     NUMBER;
    v_ev_fulfillment     VARCHAR2(50);
    v_ev_idped_local     NUMBER;

    -- Cabecera
    v_idcompany          NUMBER;
    v_idempresa          NUMBER;
    v_idsucu             NUMBER;
    v_idcaja             NUMBER;
    v_idalma             NUMBER;
    v_idprovclie         NUMBER;
    v_iddir              NUMBER;
    v_idlprecio          NUMBER;
    v_idcondvta          NUMBER;
    v_idruta             NUMBER;
    v_idvende            NUMBER;
    v_idmoneda           VARCHAR2(5);
    v_tipocambio         NUMBER;
    v_subtotal           NUMBER;
    v_descuento          NUMBER;
    v_impuesto           NUMBER;
    v_total              NUMBER;
    v_user               VARCHAR2(50);
    v_fecha              DATE;
    v_fec_str            VARCHAR2(50);
    v_diaplazo           NUMBER := 0;
    v_fechavenci         DATE;
    v_situacion_cxc      NUMBER := 1;
    v_saldo_inicial      NUMBER := 0;

    -- Cliente
    v_tipdocident        VARCHAR2(10);
    v_nrodocident        VARCHAR2(20);
    v_codprovcli         VARCHAR2(50);
    v_direntrega         VARCHAR2(200);

    -- Numeracion y series
    v_numf_max_correl    NUMBER;
    v_colliding_num      NUMBER := 0;

    -- Generated IDs
    v_idpedcab           NUMBER;
    v_idpeddet           NUMBER;
    v_idnrodocvta        NUMBER;
    v_idventadet         NUMBER;
    v_iddocumento        NUMBER;
    v_doc_nro_str        VARCHAR2(30);

    -- Lineas
    v_count_lineas       NUMBER := 0;
    v_l_idprodu          NUMBER;
    v_l_idpresen         NUMBER;
    v_l_idalma           NUMBER;
    v_l_undpre           NUMBER;
    v_l_cantped          NUMBER;
    v_l_preciounit       NUMBER;
    v_l_total            NUMBER;
    v_l_descuento        NUMBER;
    v_l_flagpromo        NUMBER;
    v_l_taxcode          VARCHAR2(20);

    -- Allocations
    v_count_alloc        NUMBER := 0;
    v_al_idprodu         NUMBER;
    v_al_idalma          NUMBER;
    v_al_idubica         NUMBER;
    v_al_lote            VARCHAR2(100);
    v_al_qty             NUMBER;
    v_sum_alloc_base     NUMBER := 0;
    v_count_valid        NUMBER := 0;

    -- Pagos
    v_count_pagos        NUMBER := 0;
    v_p_idpago           NUMBER;
    v_p_metodo           VARCHAR2(50);
    v_p_monto            NUMBER;
    v_p_mone             VARCHAR2(5);
    v_p_tc               NUMBER;
    v_idope              NUMBER;
    v_total_pagos_hijo   NUMBER := 0;

    -- Auditoria y supervisor
    v_supervisor_uuid    VARCHAR2(64);
    v_supervisor_user    VARCHAR2(100);
    v_supervisor_reason  VARCHAR2(4000);
    v_supervisor_hash    VARCHAR2(64);

    -- Control de transaccion y errores
    v_status             NUMBER;
    v_message            VARCHAR2(4000);
    v_auth_code          VARCHAR2(50);
    v_auth_msg           VARCHAR2(4000);
    v_ack_clob           CLOB;
    v_committed          BOOLEAN := FALSE;

    TYPE t_doc_result IS RECORD (
      event_uuid        VARCHAR2(64),
      erp_idped         NUMBER,
      series_id         VARCHAR2(20),
      assigned_number   NUMBER,
      erp_document_id   NUMBER,
      erp_movement_id   NUMBER
    );
    TYPE t_doc_list IS TABLE OF t_doc_result INDEX BY PLS_INTEGER;
    v_docs t_doc_list;
  BEGIN
    -- 0. ERP-V2-05: Validar presencia y validez inmediata de cabecera Authorization
    IF NOT f_validate_auth(pAuthorization, NULL, NULL, NULL, NULL, NULL, v_auth_code, v_auth_msg, p_is_v2 => FALSE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('committed', false);
      apex_json.write('bundle_uuid', pBundleUuid);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      pHttpStatus := 401;
      RETURN;
    END IF;

    -- 1. Parsear JSON recibido
    BEGIN
      apex_json.parse(pPayloadJson);
    EXCEPTION
      WHEN OTHERS THEN
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('committed', false);
        apex_json.write('code', 'MALFORMED_JSON');
        apex_json.write('message', 'JSON malformado o no parseable: ' || SQLERRM);
        apex_json.close_object;
        pHttpStatus := 400;
        RETURN;
    END;

    -- 2. Parametros basicos del sobre
    v_protocol_version := NVL(apex_json.get_number('protocol_version'), 0);
    v_bundle_uuid      := NVL(pBundleUuid, apex_json.get_varchar2('bundle_uuid'));
    v_broker_uuid      := COALESCE(pBrokerUuid, apex_json.get_varchar2('broker_uuid'));
    v_count_events     := NVL(apex_json.get_count('events'), 0);

    IF v_broker_uuid IS NULL OR LENGTH(TRIM(v_broker_uuid)) = 0 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('committed', false);
      apex_json.write('bundle_uuid', v_bundle_uuid);
      apex_json.write('code', 'BROKER_DEVICE_REQUIRED');
      apex_json.write('message', 'Cabecera X-Broker-UUID o broker_uuid requerida para endpoints V2.');
      apex_json.close_object;
      pHttpStatus := 403;
      RETURN;
    END IF;

    IF v_protocol_version <> 2 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('committed', false);
      apex_json.write('bundle_uuid', v_bundle_uuid);
      apex_json.write('code', 'UNSUPPORTED_PROTOCOL');
      apex_json.write('message', 'Solo protocol_version=2 es soportado por este endpoint');
      apex_json.close_object;
      pHttpStatus := 400;
      RETURN;
    END IF;

    IF v_bundle_uuid IS NULL OR LENGTH(v_bundle_uuid) < 10 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('committed', false);
      apex_json.write('code', 'MISSING_BUNDLE_UUID');
      apex_json.write('message', 'bundle_uuid es obligatorio en el sobre o cabecera X-Bundle-UUID');
      apex_json.close_object;
      pHttpStatus := 400;
      RETURN;
    END IF;

    IF v_count_events = 0 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('committed', false);
      apex_json.write('bundle_uuid', v_bundle_uuid);
      apex_json.write('code', 'EMPTY_BUNDLE');
      apex_json.write('message', 'El conjunto no contiene eventos en events[]');
      apex_json.close_object;
      pHttpStatus := 400;
      RETURN;
    END IF;

    -- 3. ERP-V2-01: Recalcular Hash Canonico Server-Side y Validar Mismatch
    v_declared_hash := apex_json.get_varchar2('payload_hash');

    -- Limpiar payload_hash del JSON para obtener el sobre canonico
    v_clean_clob := REGEXP_REPLACE(pPayloadJson, ',\s*"payload_hash"\s*:\s*"[^"]*"', '');
    v_clean_clob := REGEXP_REPLACE(v_clean_clob, '"payload_hash"\s*:\s*"[^"]*"\s*,?', '');
    v_clean_clob := REGEXP_REPLACE(v_clean_clob, ',\s*}', '}');

    v_calculated_hash := f_hash_clob(v_clean_clob);

    IF v_declared_hash IS NOT NULL AND v_declared_hash <> v_calculated_hash THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('committed', false);
      apex_json.write('bundle_uuid', v_bundle_uuid);
      apex_json.write('code', 'HASH_MISMATCH');
      apex_json.write('message', 'El payload_hash declarado (' || v_declared_hash || ') no coincide con el hash canonico server-side (' || v_calculated_hash || ')');
      apex_json.close_object;
      pHttpStatus := 422;
      RETURN;
    END IF;

    v_payload_hash := NVL(v_declared_hash, v_calculated_hash);

    -- 4. Extraer tenant y validar ambito en todos los eventos (ERP-V2 / R2-04)
    v_idcompany  := NVL(apex_json.get_number('events[1].cabecera.idcompany'), 1);
    v_idempresa  := NVL(apex_json.get_number('events[1].cabecera.idempresa'), 1);
    v_idsucu     := NVL(apex_json.get_number('events[1].cabecera.idsucu'), 1);
    v_idcaja     := NVL(apex_json.get_number('events[1].cabecera.idcaja'), 1);

    FOR k IN 1..v_count_events LOOP
      DECLARE
        v_k_comp NUMBER := apex_json.get_number(p_path => 'events[%d].cabecera.idcompany', p0 => k);
        v_k_empr NUMBER := apex_json.get_number(p_path => 'events[%d].cabecera.idempresa', p0 => k);
        v_k_sucu NUMBER := apex_json.get_number(p_path => 'events[%d].cabecera.idsucu', p0 => k);
        v_k_caja NUMBER := apex_json.get_number(p_path => 'events[%d].cabecera.idcaja', p0 => k);
      BEGIN
        IF v_k_comp IS NULL OR v_k_empr IS NULL OR v_k_sucu IS NULL OR v_k_caja IS NULL THEN
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'INCOMPLETE_EVENT_SCOPE');
          apex_json.write('message', 'Evento ' || k || ' no especifica company, empresa, sucursal o caja');
          apex_json.close_object;
          pHttpStatus := 422;
          RETURN;
        END IF;
        IF v_k_comp <> v_idcompany OR v_k_empr <> v_idempresa OR v_k_sucu <> v_idsucu OR v_k_caja <> v_idcaja THEN
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'INCONSISTENT_BUNDLE_SCOPE');
          apex_json.write('message', 'Inconsistencia de ambito en evento ' || k || ': todos los eventos deben pertenecer a la misma empresa (' || v_idempresa || '), sucursal (' || v_idsucu || ') y caja (' || v_idcaja || ')');
          apex_json.close_object;
          pHttpStatus := 422;
          RETURN;
        END IF;
      END;
    END LOOP;

    -- ERP-V2-05: Validar Autenticacion Bearer y Scope
    IF NOT f_validate_auth(pAuthorization, v_idcompany, v_idempresa, v_idsucu, v_idcaja, v_broker_uuid, v_auth_code, v_auth_msg, p_is_v2 => TRUE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('committed', false);
      apex_json.write('bundle_uuid', v_bundle_uuid);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      IF v_auth_code = 'UNAUTHORIZED' THEN
        pHttpStatus := 401;
      ELSE
        pHttpStatus := 403;
      END IF;
      RETURN;
    END IF;

    -- 5. ERP-V2-07: Idempotencia y Reclamo Concurrente con FOR UPDATE
    BEGIN
      SELECT status, payload_hash, ack_json
        INTO v_existing_status, v_existing_hash, v_existing_ack
        FROM pos_bundle_recibidos
       WHERE bundle_uuid = v_bundle_uuid
         FOR UPDATE;

      IF v_existing_status = 1 THEN
        -- Ya consolidado previamente
        IF v_payload_hash IS NOT NULL AND v_existing_hash IS NOT NULL AND v_payload_hash <> v_existing_hash THEN
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'CONFLICT_HASH_MISMATCH');
          apex_json.write('message', 'El bundle_uuid ya fue consolidado con un contenido diferente');
          apex_json.close_object;
          pHttpStatus := 409;
          RETURN;
        ELSE
          pHttpStatus := 200;
          htp.p(v_existing_ack);
          RETURN;
        END IF;
      END IF;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
        BEGIN
          -- Reclamo inicial en estado 2 (EN PROCESO)
          INSERT INTO pos_bundle_recibidos (
            bundle_uuid, payload_hash, idcompany, idempresa, idsucu, idcaja,
            document_count, status, fecharecep, msg_resultado
          ) VALUES (
            v_bundle_uuid, v_payload_hash, v_idcompany, v_idempresa, v_idsucu, v_idcaja,
            v_count_events, 2, SYSDATE, 'EN PROCESO'
          );
        EXCEPTION
          WHEN DUP_VAL_ON_INDEX THEN
            -- Carrera concurrente en primer insert (R2-06): otra sesion gano el reclamo simultaneamente
            SELECT status, payload_hash, ack_json
              INTO v_existing_status, v_existing_hash, v_existing_ack
              FROM pos_bundle_recibidos
             WHERE bundle_uuid = v_bundle_uuid
               FOR UPDATE;

            IF v_existing_status = 1 THEN
              IF v_payload_hash IS NOT NULL AND v_existing_hash IS NOT NULL AND v_payload_hash <> v_existing_hash THEN
                apex_json.open_object;
                apex_json.write('status', 0);
                apex_json.write('committed', false);
                apex_json.write('bundle_uuid', v_bundle_uuid);
                apex_json.write('code', 'CONFLICT_HASH_MISMATCH');
                apex_json.write('message', 'El bundle_uuid ya fue consolidado con un contenido diferente');
                apex_json.close_object;
                pHttpStatus := 409;
                RETURN;
              ELSE
                pHttpStatus := 200;
                htp.p(v_existing_ack);
                RETURN;
              END IF;
            ELSE
              apex_json.open_object;
              apex_json.write('status', 0);
              apex_json.write('committed', false);
              apex_json.write('bundle_uuid', v_bundle_uuid);
              apex_json.write('code', 'CONCURRENT_PROCESSING');
              apex_json.write('message', 'El conjunto esta siendo procesado concurrentemente');
              apex_json.close_object;
              pHttpStatus := 409;
              RETURN;
            END IF;
        END;
    END;

    -- 6. ERP-V2-07: Validar que ningun event_uuid pertenezca a otro bundle
    FOR i IN 1..v_count_events LOOP
      v_ev_uuid := apex_json.get_varchar2(p_path => 'events[%d].event_uuid', p0 => i);
      BEGIN
        SELECT bundle_uuid, status
          INTO v_existing_ev_bundle, v_existing_ev_status
          FROM pos_eventos_recibidos
         WHERE event_uuid = v_ev_uuid;

        IF v_existing_ev_bundle <> v_bundle_uuid THEN
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'CONFLICT_EVENT_REASSIGNMENT');
          apex_json.write('message', 'El event_uuid ' || v_ev_uuid || ' ya fue asignado previamente al bundle ' || v_existing_ev_bundle);
          apex_json.close_object;
          pHttpStatus := 409;
          ROLLBACK;
          RETURN;
        END IF;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN NULL;
      END;
    END LOOP;

    -- 7. PROCESAMIENTO ATOMICO DE CADA EVENTO HIJO
    FOR i IN 1..v_count_events LOOP
      v_ev_uuid        := apex_json.get_varchar2(p_path => 'events[%d].event_uuid', p0 => i);
      v_ev_index       := NVL(apex_json.get_number(p_path => 'events[%d].document_index', p0 => i), i - 1);
      v_ev_count       := NVL(apex_json.get_number(p_path => 'events[%d].document_count', p0 => i), v_count_events);
      v_ev_idtdocu     := apex_json.get_number(p_path => 'events[%d].idtdocu', p0 => i);
      v_ev_idnumf      := apex_json.get_number(p_path => 'events[%d].idnumf', p0 => i);
      v_ev_codsunat    := apex_json.get_varchar2(p_path => 'events[%d].codsunat', p0 => i);
      v_ev_series_id   := UPPER(TRIM(apex_json.get_varchar2(p_path => 'events[%d].series_id', p0 => i)));
      v_ev_correlativo := apex_json.get_number(p_path => 'events[%d].correlativo', p0 => i);
      IF v_ev_correlativo IS NULL THEN
        v_ev_correlativo := apex_json.get_number(p_path => 'events[%d].cabecera.correlativo', p0 => i);
      END IF;

      IF v_ev_correlativo IS NULL OR v_ev_correlativo <= 0 THEN
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('committed', false);
        apex_json.write('bundle_uuid', v_bundle_uuid);
        apex_json.write('code', 'INVALID_CORRELATIVE');
        apex_json.write('message', 'El correlativo del evento ' || v_ev_uuid || ' debe ser un numero entero positivo');
        apex_json.close_object;
        pHttpStatus := 422;
        ROLLBACK;
        RETURN;
      END IF;

      v_ev_fulfillment := NVL(apex_json.get_varchar2(p_path => 'events[%d].fulfillment_mode', p0 => i), 'DIRECT_NO_PICKING');
      v_ev_idped_local := apex_json.get_number(p_path => 'events[%d].idped_local', p0 => i);

      -- Extraer Cabecera del hijo
      v_idcompany   := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idcompany', p0 => i), v_idcompany);
      v_idempresa   := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idempresa', p0 => i), v_idempresa);
      v_idsucu      := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idsucu', p0 => i), v_idsucu);
      v_idcaja      := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idcaja', p0 => i), v_idcaja);
      v_idalma      := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idalma', p0 => i), 31);
      v_idprovclie  := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idprovclie', p0 => i), 1);
      v_iddir       := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.iddireccion', p0 => i), 0);
      v_idlprecio   := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idlprecio', p0 => i), 1);
      v_idcondvta   := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idcondivta', p0 => i), 1);
      v_idruta      := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idruta', p0 => i), 0);
      v_idvende     := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.idvendedor', p0 => i), 1);
      v_idmoneda    := NVL(apex_json.get_varchar2(p_path => 'events[%d].cabecera.idmoneda', p0 => i), 'PEN');
      v_tipocambio  := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.tipocambio', p0 => i), 1.0);
      v_subtotal    := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.subtotal', p0 => i), 0);
      v_descuento   := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.descuento', p0 => i), 0);
      v_impuesto    := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.impuesto', p0 => i), 0);
      v_total       := NVL(apex_json.get_number(p_path => 'events[%d].cabecera.total', p0 => i), 0);
      v_user        := NVL(apex_json.get_varchar2(p_path => 'events[%d].audit.user_id', p0 => i), 'POS_BROKER');
      v_fec_str     := apex_json.get_varchar2(p_path => 'events[%d].cabecera.fecha', p0 => i);

      -- Extraer supervisor approval si aplica (R3-P4: soporta array de objetos o string con discriminacion de tipo)
      v_supervisor_uuid   := COALESCE(
        apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.approval_uuid', p0 => i),
        apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.id_autorizacion', p0 => i)
      );
      v_supervisor_user   := COALESCE(
        apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.supervisor_id', p0 => i),
        apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.authorized_by', p0 => i),
        apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.approved_by_user_id', p0 => i)
      );
      v_supervisor_hash   := COALESCE(
        apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.request_hash', p0 => i),
        apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.approval_hash', p0 => i)
      );

      DECLARE
        v_chg_kind   NUMBER;
        v_chg_count  NUMBER := 0;
        v_chg_str    VARCHAR2(4000);
        v_c_prod     NUMBER;
        v_c_pres     NUMBER;
        v_c_ref      NUMBER;
        v_c_quoted   NUMBER;
        v_c_undsc    NUMBER;
        v_c_dscto    NUMBER;
        v_reason_txt VARCHAR2(4000);
      BEGIN
        v_reason_txt := apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.reason', p0 => i);
        v_chg_kind   := apex_json.get_value_kind(p_path => 'events[%d].supervisor_approval.approved_changes', p0 => i);

        IF v_chg_kind IS NULL OR v_chg_kind = apex_json.c_null THEN
          v_supervisor_reason := SUBSTR(v_reason_txt, 1, 4000);

        ELSIF v_chg_kind = apex_json.c_varchar2 THEN
          v_chg_str := apex_json.get_varchar2(p_path => 'events[%d].supervisor_approval.approved_changes', p0 => i);
          IF v_reason_txt IS NOT NULL THEN
            v_supervisor_reason := SUBSTR(v_reason_txt || ' | ' || v_chg_str, 1, 4000);
          ELSE
            v_supervisor_reason := SUBSTR(v_chg_str, 1, 4000);
          END IF;

        ELSIF v_chg_kind = apex_json.c_array THEN
          v_chg_count := apex_json.get_count(p_path => 'events[%d].supervisor_approval.approved_changes', p0 => i);
          IF v_chg_count = 0 THEN
            v_supervisor_reason := SUBSTR(v_reason_txt, 1, 4000);
          ELSE
            IF v_reason_txt IS NOT NULL THEN
              v_chg_str := v_reason_txt || ' | ';
            END IF;
            FOR c_idx IN 1..v_chg_count LOOP
              v_c_prod   := apex_json.get_number(p_path => 'events[%d].supervisor_approval.approved_changes[%d].idprodu', p0 => i, p1 => c_idx);
              v_c_pres   := apex_json.get_number(p_path => 'events[%d].supervisor_approval.approved_changes[%d].idpresen', p0 => i, p1 => c_idx);
              v_c_ref    := apex_json.get_number(p_path => 'events[%d].supervisor_approval.approved_changes[%d].reference_price', p0 => i, p1 => c_idx);
              v_c_quoted := apex_json.get_number(p_path => 'events[%d].supervisor_approval.approved_changes[%d].quoted_price', p0 => i, p1 => c_idx);
              v_c_undsc  := apex_json.get_number(p_path => 'events[%d].supervisor_approval.approved_changes[%d].manual_unit_discount', p0 => i, p1 => c_idx);
              v_c_dscto  := apex_json.get_number(p_path => 'events[%d].supervisor_approval.approved_changes[%d].manual_percentage', p0 => i, p1 => c_idx);

              IF c_idx > 1 THEN v_chg_str := v_chg_str || '; '; END IF;
              v_chg_str := v_chg_str || 'Prod:' || v_c_prod;
              IF v_c_pres IS NOT NULL THEN v_chg_str := v_chg_str || ' Pres:' || v_c_pres; END IF;
              v_chg_str := v_chg_str || ' Ref:' || v_c_ref || '->' || v_c_quoted;
              IF v_c_undsc IS NOT NULL THEN v_chg_str := v_chg_str || ' DscU:' || v_c_undsc; END IF;
              IF v_c_dscto IS NOT NULL THEN v_chg_str := v_chg_str || ' (' || v_c_dscto || '%)'; END IF;
            END LOOP;
            v_supervisor_reason := SUBSTR(v_chg_str, 1, 4000);
          END IF;

        ELSE
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'INVALID_SUPERVISOR_CHANGES_FORMAT');
          apex_json.write('message', 'Formato invalido en approved_changes: debe ser array de objetos o string.');
          apex_json.close_object;
          pHttpStatus := 422;
          ROLLBACK;
          RETURN;
        END IF;
      END;

      IF v_fec_str IS NOT NULL THEN
        BEGIN
          v_fecha := TO_DATE(SUBSTR(v_fec_str, 1, 19), 'YYYY-MM-DD"T"HH24:MI:SS');
        EXCEPTION WHEN OTHERS THEN
          BEGIN
            v_fecha := TO_DATE(SUBSTR(v_fec_str, 1, 10), 'YYYY-MM-DD');
          EXCEPTION WHEN OTHERS THEN v_fecha := SYSDATE;
          END;
        END;
      ELSE
        v_fecha := SYSDATE;
      END IF;

      -- ERP-V2-09: Validar Serie, IDNUMF y Bloque Reservado
      BEGIN
        SELECT numf_correl
          INTO v_numf_max_correl
          FROM numefact
         WHERE idcompany = v_idcompany
           AND idempresa = v_idempresa
           AND idsucu = v_idsucu
           AND idtdocu = v_ev_idtdocu
           AND numf_serie = v_ev_series_id
           AND idnumf = v_ev_idnumf
           AND numf_estado = '1';
      EXCEPTION
        WHEN NO_DATA_FOUND THEN
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'INVALID_SERIES');
          apex_json.write('message', 'La serie ' || v_ev_series_id || ' (idnumf: ' || v_ev_idnumf || ') no pertenece a la sucursal ' || v_idsucu || ' o esta inactiva');
          apex_json.close_object;
          pHttpStatus := 422;
          ROLLBACK;
          RETURN;
      END;

      -- Validar pertenencia estricta del correlativo al bloque reservado para la caja y broker (R3-P2)
      DECLARE
        v_in_block NUMBER := 0;
      BEGIN
        SELECT COUNT(1)
          INTO v_in_block
          FROM pos_bloques_reservados
         WHERE idcompany = v_idcompany
           AND idempresa = v_idempresa
           AND idsucu = v_idsucu
           AND idcaja = v_idcaja
           AND broker_uuid = v_broker_uuid
           AND idnumf = v_ev_idnumf
           AND v_ev_correlativo BETWEEN block_start AND block_end
           AND estado = 1;

        IF v_in_block = 0 THEN
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'NUMBER_NOT_IN_RESERVED_BLOCK');
          apex_json.write('message', 'El correlativo ' || v_ev_correlativo || ' para serie ' || v_ev_series_id || ' no pertenece a ningun bloque reservado activo para la caja ' || v_idcaja || ' y broker ' || NVL(v_broker_uuid, 'N/A'));
          apex_json.close_object;
          pHttpStatus := 422;
          ROLLBACK;
          RETURN;
        END IF;
      END;

      IF v_ev_correlativo > v_numf_max_correl THEN
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('committed', false);
        apex_json.write('bundle_uuid', v_bundle_uuid);
        apex_json.write('code', 'NUMBER_OUT_OF_RESERVED_RANGE');
        apex_json.write('message', 'El correlativo ' || v_ev_correlativo || ' para serie ' || v_ev_series_id || ' excede el maximo bloque reservado (' || v_numf_max_correl || ')');
        apex_json.close_object;
        pHttpStatus := 422;
        ROLLBACK;
        RETURN;
      END IF;

      -- Validar no duplicidad en ventas_cab
      SELECT COUNT(1) INTO v_colliding_num
        FROM ventas_cab
       WHERE idcompany = v_idcompany
         AND idempresa = v_idempresa
         AND idsucu = v_idsucu
         AND idtdocu = v_ev_idtdocu
         AND serie = v_ev_series_id
         AND correlativo = LPAD(TO_CHAR(v_ev_correlativo), 8, '0');

      IF v_colliding_num > 0 THEN
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('committed', false);
        apex_json.write('bundle_uuid', v_bundle_uuid);
        apex_json.write('code', 'DUPLICATE_NUMBER');
        apex_json.write('message', 'El documento ' || v_ev_series_id || '-' || LPAD(TO_CHAR(v_ev_correlativo), 8, '0') || ' ya existe en ventas_cab');
        apex_json.close_object;
        pHttpStatus := 409;
        ROLLBACK;
        RETURN;
      END IF;

      -- Validar Cliente
      BEGIN
        SELECT p.idtipdoc, NVL(p.nrodociden, p.ruc), p.codprovcli, NVL(p.razonsoc, 'CLIENTE')
          INTO v_tipdocident, v_nrodocident, v_codprovcli, v_direntrega
          FROM provclie p
          JOIN provclie_empresa pe ON (pe.idcodprovcli = p.idcodprovcli AND pe.idcompany = v_idcompany AND pe.idempresa = v_idempresa)
         WHERE p.idcodprovcli = v_idprovclie
           AND pe.estado = 1
           AND ROWNUM = 1;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('committed', false);
          apex_json.write('bundle_uuid', v_bundle_uuid);
          apex_json.write('code', 'INVALID_CUSTOMER');
          apex_json.write('message', 'Cliente ID ' || v_idprovclie || ' no existe o esta inactivo en la empresa');
          apex_json.close_object;
          pHttpStatus := 422;
          ROLLBACK;
          RETURN;
      END;

      -- ERP-V2-11: Validacion fiscal SUNAT de Tipo de Documento vs Cliente
      IF (v_ev_idtdocu = 107 OR v_ev_codsunat = '01') AND v_tipdocident <> '6' THEN
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('committed', false);
        apex_json.write('bundle_uuid', v_bundle_uuid);
        apex_json.write('code', 'CUSTOMER_REQUIRES_RUC');
        apex_json.write('message', 'La Factura ' || v_ev_series_id || ' requiere cliente con RUC valido (idtipdoc=6). Cliente enviado tiene tipo ' || v_tipdocident);
        apex_json.close_object;
        pHttpStatus := 422;
        ROLLBACK;
        RETURN;
      END IF;

      -- ERP-V2-12: Validacion fiscal SUNAT umbral estricto Boleta > monto_dni (default 700 PEN)
      IF v_ev_codsunat = '03' AND NVL(v_total, 0) > 0 THEN
        DECLARE
          v_monto_dni NUMBER := 700;
          v_total_pen NUMBER := NVL(v_total, 0);
        BEGIN
          BEGIN
            SELECT NVL(e.monto_dni, 700) INTO v_monto_dni
              FROM empresas e
             WHERE e.idcompany = v_idcompany AND e.idempresa = v_idempresa AND ROWNUM = 1;
          EXCEPTION WHEN NO_DATA_FOUND THEN v_monto_dni := 700;
          END;
          IF UPPER(NVL(v_idmoneda, 'PEN')) <> 'PEN' AND NVL(v_tipocambio, 0) > 0 THEN
            v_total_pen := v_total * v_tipocambio;
          END IF;
          IF ROUND(v_total_pen, 2) > ROUND(v_monto_dni, 2)
             AND (v_tipdocident IS NULL
                  OR v_nrodocident IS NULL
                  OR LENGTH(TRIM(v_nrodocident)) = 0
                  OR REGEXP_LIKE(TRIM(v_nrodocident), '^0+$')) THEN
            apex_json.open_object;
            apex_json.write('status', 0);
            apex_json.write('committed', false);
            apex_json.write('bundle_uuid', v_bundle_uuid);
            apex_json.write('code', 'BOLETA_REQUIRES_CUSTOMER_ID');
            apex_json.write('message', 'La Boleta ' || v_ev_series_id || ' supera S/ ' || TRIM(TO_CHAR(v_monto_dni, '999990.00')) || ' y requiere documento de identidad valido.');
            apex_json.close_object;
            pHttpStatus := 422;
            ROLLBACK;
            RETURN;
          END IF;
        END;
      END IF;

      -- Resolver ruta y vendedor
      IF v_idruta = 0 THEN
        SELECT NVL(MIN(r.idrutavta), 0) INTO v_idruta
          FROM rutavta r
         WHERE r.idcompany = v_idcompany AND r.idempresa = v_idempresa AND r.idsucu = v_idsucu AND r.estado = 1;
      END IF;
      IF v_idvende = 0 THEN v_idvende := 1; END IF;

      -- Generar IDs
      SELECT secu_id_tmp.NEXTVAL INTO v_idpedcab FROM dual;
      SELECT secu_id_tmp.NEXTVAL INTO v_idnrodocvta FROM dual;
      SELECT secu_id_tmp.NEXTVAL INTO v_iddocumento FROM dual;

      v_doc_nro_str := v_ev_series_id || '-' || LPAD(TO_CHAR(v_ev_correlativo), 8, '0');

      -- Insertar PEDIDO_CAB
      INSERT INTO pedido_cab (
        idcompany, idempresa, idsucu, idpedcab, nroped,
        idcodprovcli, tipdociden, nrodociden, iddir, direntrega,
        fechaemi, fechaenv, idrutavta, idvende, idlprecio, idcondivta, idmone,
        totvalafecto, totimpuesto, totdscto, total,
        estado, situacion, usuadd, fecadd, stationadd, tipocambio,
        glosa
      ) VALUES (
        v_idcompany, v_idempresa, v_idsucu, v_idpedcab, 'POS-' || LPAD(TO_CHAR(v_idpedcab), 8, '0'),
        v_idprovclie, v_tipdocident, v_nrodocident, v_iddir, SUBSTR(v_direntrega, 1, 200),
        v_fecha, v_fecha, v_idruta, v_idvende, v_idlprecio, v_idcondvta, v_idmoneda,
        v_subtotal, v_impuesto, v_descuento, v_total,
        1, 7, v_user, SYSDATE, 'POS_BROKER', v_tipocambio,
        'POS Offline V2 ' || v_doc_nro_str
      );

      -- Insertar VENTAS_CAB
      INSERT INTO ventas_cab (
        idcompany, idempresa, idsucu, idnrodocvta, idtdocu, serie, correlativo,
        nrodocvta, fechaemi, fechavenci, idcodprovcli, idrutavta, idvende,
        idlprecio, idmone, tipocambio, totvalafecto, totdscto, totimpuesto, total,
        estado, situacion, useradd, fecadd, stationadd, idpedcab, idcondivta,
        glosa
      ) VALUES (
        v_idcompany, v_idempresa, v_idsucu, v_idnrodocvta, v_ev_idtdocu, v_ev_series_id, LPAD(TO_CHAR(v_ev_correlativo), 8, '0'),
        v_doc_nro_str, v_fecha, v_fecha, v_idprovclie, v_idruta, v_idvende,
        v_idlprecio, v_idmoneda, v_tipocambio, v_subtotal, v_descuento, v_impuesto, v_total,
        1, 1, v_user, SYSDATE, 'POS_BROKER', v_idpedcab, v_idcondvta,
        'POS Offline V2 ' || v_doc_nro_str
      );

      -- Procesar Lineas y Allocations
      v_count_lineas := NVL(apex_json.get_count(p_path => 'events[%d].lineas', p0 => i), 0);
      FOR j IN 1..v_count_lineas LOOP
        SELECT secu_id_tmp.NEXTVAL INTO v_idpeddet FROM dual;
        SELECT secu_id_tmp.NEXTVAL INTO v_idventadet FROM dual;

        v_l_idprodu    := apex_json.get_number(p_path => 'events[%d].lineas[%d].idprodu', p0 => i, p1 => j);
        v_l_idpresen   := apex_json.get_number(p_path => 'events[%d].lineas[%d].idpresen', p0 => i, p1 => j);
        v_l_idalma     := NVL(apex_json.get_number(p_path => 'events[%d].lineas[%d].idalma', p0 => i, p1 => j), v_idalma);
        v_l_undpre     := NVL(apex_json.get_number(p_path => 'events[%d].lineas[%d].undpre', p0 => i, p1 => j), 1.0);
        v_l_cantped    := NVL(apex_json.get_number(p_path => 'events[%d].lineas[%d].cantped', p0 => i, p1 => j), 1.0);
        v_l_preciounit := NVL(apex_json.get_number(p_path => 'events[%d].lineas[%d].preciounit', p0 => i, p1 => j), 0);
        v_l_total      := NVL(apex_json.get_number(p_path => 'events[%d].lineas[%d].total', p0 => i, p1 => j), 0);
        v_l_descuento  := NVL(apex_json.get_number(p_path => 'events[%d].lineas[%d].descuento_monto', p0 => i, p1 => j), 0);
        v_l_flagpromo  := NVL(apex_json.get_number(p_path => 'events[%d].lineas[%d].flag_promo', p0 => i, p1 => j), 0);
        v_l_taxcode    := NVL(apex_json.get_varchar2(p_path => 'events[%d].lineas[%d].tax_code', p0 => i, p1 => j), 'IGV');

        -- Validar producto en BD
        SELECT COUNT(1) INTO v_count_valid
          FROM product p
         WHERE p.idcompany = v_idcompany AND p.idprodu = v_l_idprodu AND p.estado = 1;

        IF v_count_valid = 0 THEN
          RAISE_APPLICATION_ERROR(-20005, 'Producto ID ' || v_l_idprodu || ' no existe o esta inactivo en el ERP');
        END IF;

        -- Insertar PEDIDO_DET
        INSERT INTO pedido_det (
          idcompany, idempresa, idpedcab, idpeddet, idprodu, idpresen,
          undpre, cantped, cantfac, preciouni, total, vdctotot,
          estado, usuadd, fecadd, stationadd, idlprecio, flagboni
        ) VALUES (
          v_idcompany, v_idempresa, v_idpedcab, v_idpeddet, v_l_idprodu, v_l_idpresen,
          v_l_undpre, v_l_cantped, v_l_cantped, v_l_preciounit, v_l_total, v_l_descuento,
          1, v_user, SYSDATE, 'POS_BROKER', v_idlprecio, v_l_flagpromo
        );

        -- Insertar VENTAS_DET
        INSERT INTO ventas_det (
          idcompany, idempresa, idnrodocvta, idventadet, idtdocu, idprodu, idpresen,
          undpre, cantidad, cantfac, preciouni, total, vdctotot,
          estado, useradd, fecadd, stationadd, flagboni
        ) VALUES (
          v_idcompany, v_idempresa, v_idnrodocvta, v_idventadet, v_ev_idtdocu, v_l_idprodu, v_l_idpresen,
          v_l_undpre, v_l_cantped, v_l_cantped, v_l_preciounit, v_l_total, v_l_descuento,
          1, v_user, SYSDATE, 'POS_BROKER', v_l_flagpromo
        );

        -- ERP-V2-06: Validacion y Descarga Exacta de Allocations Fisicas
        v_count_alloc := NVL(apex_json.get_count(p_path => 'events[%d].lineas[%d].allocations', p0 => i, p1 => j), 0);
        v_sum_alloc_base := 0;

        IF v_count_alloc > 0 THEN
          FOR a IN 1..v_count_alloc LOOP
            v_al_idprodu := apex_json.get_number(p_path => 'events[%d].lineas[%d].allocations[%d].idprodu', p0 => i, p1 => j, p2 => a);
            v_al_idalma  := apex_json.get_number(p_path => 'events[%d].lineas[%d].allocations[%d].idalma', p0 => i, p1 => j, p2 => a);
            v_al_idubica := apex_json.get_number(p_path => 'events[%d].lineas[%d].allocations[%d].idubica', p0 => i, p1 => j, p2 => a);
            v_al_lote    := TRIM(apex_json.get_varchar2(p_path => 'events[%d].lineas[%d].allocations[%d].lote_id', p0 => i, p1 => j, p2 => a));
            v_al_qty     := apex_json.get_number(p_path => 'events[%d].lineas[%d].allocations[%d].quantity_base', p0 => i, p1 => j, p2 => a);

            -- 1. Validar cantidad positiva
            IF v_al_qty IS NULL OR v_al_qty <= 0 THEN
              RAISE_APPLICATION_ERROR(-20012, 'Cantidad en allocation debe ser estrictamente positiva (producto ' || v_l_idprodu || ')');
            END IF;

            -- 2. Validar identidad producto y almacen
            IF v_al_idprodu <> v_l_idprodu OR v_al_idalma <> v_l_idalma THEN
              RAISE_APPLICATION_ERROR(-20013, 'Producto o almacen en allocation no coincide con la linea vendida (producto ' || v_l_idprodu || ')');
            END IF;

            -- 3. Validar ubicacion autorizada y activa
            SELECT COUNT(*) INTO v_count_valid
              FROM alma_ubica
             WHERE idcompany = v_idcompany
               AND idempresa = v_idempresa
               AND idalma = v_al_idalma
               AND idubica = v_al_idubica
               AND estado = 1;

            IF v_count_valid = 0 THEN
              RAISE_APPLICATION_ERROR(-20014, 'Ubicacion ID ' || v_al_idubica || ' no existe o esta inactiva en almacen ' || v_al_idalma);
            END IF;

            -- 4. Validar lote (si se suministra)
            IF v_al_lote IS NOT NULL AND LENGTH(v_al_lote) > 0 THEN
              SELECT COUNT(*) INTO v_count_valid
                FROM lote_serie ls
               WHERE ls.idcompany = v_idcompany
                 AND ls.idempresa = v_idempresa
                 AND ls.idprodu = v_al_idprodu
                 AND (TO_CHAR(ls.idlote) = v_al_lote OR UPPER(ls.nombre) = UPPER(v_al_lote))
                 AND ls.estado = 1;

              IF v_count_valid = 0 THEN
                SELECT COUNT(*) INTO v_count_valid
                  FROM stock s
                 WHERE s.idcompany = v_idcompany
                   AND s.idempresa = v_idempresa
                   AND s.idprodu = v_al_idprodu
                   AND s.idalma = v_al_idalma
                   AND TO_CHAR(s.idlote) = v_al_lote;
              END IF;

              IF v_count_valid = 0 THEN
                RAISE_APPLICATION_ERROR(-20015, 'Lote "' || v_al_lote || '" no existe o no pertenece al producto ' || v_l_idprodu || ' en almacen ' || v_al_idalma);
              END IF;
            END IF;

            -- 5. ERP-V2-02 (R2-02): Validar disponibilidad y Descargar Stock fisico bloqueando la fila exacta con ROWID
            DECLARE
              v_cur_stk NUMBER;
              v_stk_rowid ROWID;
            BEGIN
              IF v_al_lote IS NOT NULL AND TRIM(v_al_lote) NOT IN ('', '0') THEN
                SELECT rowid, stk_fisico INTO v_stk_rowid, v_cur_stk
                  FROM stock
                 WHERE idcompany = v_idcompany
                   AND idempresa = v_idempresa
                   AND idprodu = v_al_idprodu
                   AND idalma = v_al_idalma
                   AND idubica = v_al_idubica
                   AND (TO_CHAR(idlote) = TRIM(v_al_lote) OR idlote = TO_NUMBER(REGEXP_SUBSTR(TRIM(v_al_lote), '^\d+$')))
                   AND ROWNUM = 1
                   FOR UPDATE;
              ELSE
                SELECT rowid, stk_fisico INTO v_stk_rowid, v_cur_stk
                  FROM stock
                 WHERE idcompany = v_idcompany
                   AND idempresa = v_idempresa
                   AND idprodu = v_al_idprodu
                   AND idalma = v_al_idalma
                   AND idubica = v_al_idubica
                   AND (idlote IS NULL OR idlote = 0)
                   AND ROWNUM = 1
                   FOR UPDATE;
              END IF;

              IF v_cur_stk < v_al_qty THEN
                RAISE_APPLICATION_ERROR(-20017, 'Stock fisico insuficiente para producto ' || v_al_idprodu || ' en almacen ' || v_al_idalma || ' ubicacion ' || v_al_idubica || ' (disponible: ' || v_cur_stk || ', solicitado: ' || v_al_qty || ')');
              END IF;

              UPDATE stock
                 SET stk_fisico = stk_fisico - v_al_qty,
                     fecmod = SYSDATE,
                     usumod = v_user
               WHERE rowid = v_stk_rowid;

            EXCEPTION
              WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20018, 'Registro de stock no encontrado para producto ' || v_al_idprodu || ' en almacen ' || v_al_idalma || ' ubicacion ' || v_al_idubica || CASE WHEN v_al_lote IS NOT NULL THEN ' lote ' || v_al_lote ELSE ' sin lote' END);
            END;

            v_sum_alloc_base := v_sum_alloc_base + v_al_qty;
          END LOOP;

          -- Validar que la suma coincida con la cantidad requerida
          IF ABS(v_sum_alloc_base - (v_l_cantped * v_l_undpre)) > 0.0001 THEN
            RAISE_APPLICATION_ERROR(-20016, 'La suma de allocations (' || v_sum_alloc_base || ') no coincide con cantidad requerida (' || (v_l_cantped * v_l_undpre) || ') para producto ' || v_l_idprodu);
          END IF;
        ELSE
          -- Descarga directa por defecto si no enviaron allocations detalladas (R2-02)
          DECLARE
            v_cur_stk NUMBER;
            v_stk_rowid ROWID;
          BEGIN
            SELECT rowid, stk_fisico INTO v_stk_rowid, v_cur_stk
              FROM stock
             WHERE idcompany = v_idcompany
               AND idempresa = v_idempresa
               AND idprodu = v_l_idprodu
               AND idalma = v_l_idalma
               AND ROWNUM = 1
               FOR UPDATE;

            IF v_cur_stk < (v_l_cantped * v_l_undpre) THEN
              RAISE_APPLICATION_ERROR(-20017, 'Stock fisico insuficiente para producto ' || v_l_idprodu || ' en almacen ' || v_l_idalma || ' (disponible: ' || v_cur_stk || ', solicitado: ' || (v_l_cantped * v_l_undpre) || ')');
            END IF;

            UPDATE stock
               SET stk_fisico = stk_fisico - (v_l_cantped * v_l_undpre),
                   fecmod = SYSDATE,
                   usumod = v_user
             WHERE rowid = v_stk_rowid;

          EXCEPTION
            WHEN NO_DATA_FOUND THEN
              RAISE_APPLICATION_ERROR(-20018, 'Registro de stock no encontrado para producto ' || v_l_idprodu || ' en almacen ' || v_l_idalma);
          END;
        END IF;
      END LOOP;

      -- ERP-V2-02: Cobranzas, Documentos Cab y Propagacion de Errores OUT
      -- 1. Calcular plazo segun condivta real
      BEGIN
        SELECT NVL(diaplazo, 0) INTO v_diaplazo
          FROM condivta
         WHERE idcompany = v_idcompany
           AND idempresa = v_idempresa
           AND idcondivta = v_idcondvta;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN v_diaplazo := 0;
      END;
      v_fechavenci := v_fecha + v_diaplazo;

      -- 2. Sumar pagos
      v_count_pagos := NVL(apex_json.get_count(p_path => 'events[%d].pagos', p0 => i), 0);
      v_total_pagos_hijo := 0;
      FOR p IN 1..v_count_pagos LOOP
        v_total_pagos_hijo := v_total_pagos_hijo + NVL(apex_json.get_number(p_path => 'events[%d].pagos[%d].monto', p0 => i, p1 => p), 0);
      END LOOP;

      v_saldo_inicial := GREATEST(0, v_total - v_total_pagos_hijo);
      IF v_total_pagos_hijo >= v_total THEN
        v_situacion_cxc := 3; -- Cancelado / Pagado en su totalidad
      ELSIF v_total_pagos_hijo > 0 THEN
        v_situacion_cxc := 2; -- Amortizado parcial
      ELSE
        v_situacion_cxc := 1; -- Pendiente
      END IF;

      -- Insertar DOCUMENTOS_CAB
      INSERT INTO documentos_cab (
        idcompany, idempresa, idsucu, iddocumento, idtdocu,
        serie, correlativo, nrodocumento, idnrodoc_cab, periodo,
        estado, situacion, fechaemi, fechaenv, fechavenci,
        idcondivta, diaplazo, idcodprovcli, tipdociden, nrodociden,
        idrutavta, idvende, idlprecio, idmone, tipocambio,
        subtotal, totimpuesto, total, total_pagar, saldo,
        tipoanalisis, tipomov, useradd, fecadd, stationadd
      ) VALUES (
        v_idcompany, v_idempresa, v_idsucu, v_iddocumento, v_ev_idtdocu,
        v_ev_series_id, LPAD(TO_CHAR(v_ev_correlativo), 8, '0'), v_doc_nro_str, v_idnrodocvta, TO_NUMBER(TO_CHAR(v_fecha, 'YYYYMM')),
        1, v_situacion_cxc, v_fecha, v_fecha, v_fechavenci,
        v_idcondvta, v_diaplazo, v_idprovclie, v_tipdocident, v_nrodocident,
        v_idruta, v_idvende, v_idlprecio, v_idmoneda, v_tipocambio,
        v_subtotal, v_impuesto, v_total, v_total, v_saldo_inicial,
        1, 1, v_user, SYSDATE, 'POS_BROKER'
      );

      UPDATE ventas_cab SET idnrodocvta_cxc = v_iddocumento WHERE idnrodocvta = v_idnrodocvta;
      UPDATE pedido_cab SET idnrodocvta = v_idnrodocvta WHERE idpedcab = v_idpedcab;

      -- 3. Registrar amortizaciones en DOCUMENTOS_DET, validar nro_operacion y grabar DOCUMENTOS_PAGOS
      FOR p IN 1..v_count_pagos LOOP
        v_p_idpago := NVL(apex_json.get_number(p_path => 'events[%d].pagos[%d].idpago', p0 => i, p1 => p), 1);
        v_p_metodo := NVL(apex_json.get_varchar2(p_path => 'events[%d].pagos[%d].metodo', p0 => i, p1 => p), 'EFECTIVO');
        v_p_monto  := NVL(apex_json.get_number(p_path => 'events[%d].pagos[%d].monto', p0 => i, p1 => p), 0);
        v_p_mone   := NVL(apex_json.get_varchar2(p_path => 'events[%d].pagos[%d].idmoneda', p0 => i, p1 => p), v_idmoneda);
        v_p_tc     := NVL(apex_json.get_number(p_path => 'events[%d].pagos[%d].tipo_cambio', p0 => i, p1 => p), 1.0);

        IF v_p_monto > 0 THEN
          DECLARE
            v_p_idbanco    NUMBER := NVL(apex_json.get_number(p_path => 'events[%d].pagos[%d].idbanco', p0 => i, p1 => p), 0);
            v_p_idctaban   NUMBER := NVL(apex_json.get_number(p_path => 'events[%d].pagos[%d].idctaban', p0 => i, p1 => p), 0);
            v_p_nroope     VARCHAR2(100) := COALESCE(
                               apex_json.get_varchar2(p_path => 'events[%d].pagos[%d].nro_operacion', p0 => i, p1 => p),
                               apex_json.get_varchar2(p_path => 'events[%d].pagos[%d].referencia', p0 => i, p1 => p),
                               ''
                             );
            v_p_tipomov    NUMBER := 1;
            v_p_tipofpag   NUMBER := 0;
            v_idope_pag    NUMBER;
          BEGIN
            BEGIN
              SELECT NVL(f.tipomov, 1), NVL(f.tipoformapag, 0)
                INTO v_p_tipomov, v_p_tipofpag
                FROM formapago f
               WHERE f.idcompany = v_idcompany AND f.idempresa = v_idempresa AND f.idpago = v_p_idpago AND ROWNUM = 1;
            EXCEPTION WHEN NO_DATA_FOUND THEN
              v_p_tipomov := 1;
              v_p_tipofpag := 0;
            END;

            IF v_p_tipofpag IN (4, 5) THEN
              pack_cobranzas.p_Valida_NroOperacion(
                nidcompany      => v_idcompany,
                nidempresa      => v_idempresa,
                nTipoFormaPag   => v_p_tipofpag,
                nidbanco        => v_p_idbanco,
                nidctaban       => v_p_idctaban,
                cnroope_chqlet  => v_p_nroope,
                dfechamov       => v_fecha,
                dfechadepo_dife => NULL,
                nIdProvCli      => v_idprovclie,
                nidope_sesion   => NULL,
                nStaErr         => v_status,
                cMsgErr         => v_message,
                cFlujo          => 'CXC'
              );
              IF NVL(v_status, 0) <> 0 THEN
                RAISE_APPLICATION_ERROR(-20009, 'Validacion nro_operacion: ' || v_message);
              END IF;
            END IF;

            pack_cta_cobrar_pagar.p_AddDetaMovi(
              nidcompany        => v_idcompany,
              nidempresa        => v_idempresa,
              nIdSuc            => v_idsucu,
              ntipodocpago      => 1,
              nidnroordenpago   => 0,
              nidtdocu          => v_ev_idtdocu,
              nidnrodoc_cab     => v_iddocumento,
              nestado           => 1,
              nidpago           => v_p_idpago,
              dfechamov         => v_fecha,
              cidmoneda         => v_p_mone,
              ntipocambio       => v_p_tc,
              nidcaja           => v_idcaja,
              nimporte          => v_p_monto,
              nconversion       => v_p_monto * v_p_tc,
              nidbanco          => CASE WHEN v_p_idbanco > 0 THEN v_p_idbanco ELSE NULL END,
              nidctaban         => CASE WHEN v_p_idctaban > 0 THEN v_p_idctaban ELSE NULL END,
              cnroope_chqlet    => v_p_nroope,
              dfechadepo_dife   => NULL,
              cseccion          => '',
              cagencia          => '',
              nidtdocu_ref      => 0,
              nidnrodoccab_refe => 0,
              cnrodocumento_ref => '',
              dfecha_ref        => NULL,
              nsaldo_ref        => 0,
              cglosa            => 'Pago POS V2 ' || v_doc_nro_str,
              nidpersonal       => v_idvende,
              nidtransporte     => 0,
              ngps_latitud      => 0,
              ngps_longitud     => 0,
              nvalor_retencion  => 0,
              ntipomov          => v_p_tipomov,
              ntipoformapag     => v_p_tipofpag,
              nnroope_caja      => 0,
              nflag_aplica      => 1,
              nvuelto           => 0,
              nidnroped         => v_idpedcab,
              cUsuaccion        => v_user,
              nFlagCOMMIT       => 0,
              nIdNroOpe         => v_idope,
              nStaErr           => v_status,
              cMsgErr           => v_message
            );

            IF v_status <> 0 THEN
              RAISE_APPLICATION_ERROR(-20008, 'Fallo registro de cobranza p_AddDetaMovi: ' || v_message);
            END IF;

            v_idope_pag := lib.f_genera_correlativo_ID(v_idcompany, 'DOCUMENTOS_PAGOS', 'IDOPE', v_user, v_status, v_message);
            INSERT INTO documentos_pagos (
              idope, idcompany, idempresa, idsucu, tipodocpago, idnroordenpago, idtdocu, idnrodoc_cab, estado,
              idpago, fechamov, idmoneda, tipocambio, idcaja, importe, conversion, dife_cambio, idbanco,
              idctaban, nroope_chqlet, fechadepo_dife, seccion, agencia, idtdocu_ref, idnrodoccab_refe,
              nrodocumento_ref, fecha_ref, saldo_ref, glosa, idpersonal, idtransporte, gps_latitud, gps_longitud,
              valor_retencion, tipomov, tipoformapag, nroope_caja, flag_aplica, vuelto, useradd, fecadd, stationadd, idnroped
            ) VALUES (
              v_idope_pag, v_idcompany, v_idempresa, v_idsucu, 1, 0, v_ev_idtdocu, v_iddocumento, 1,
              TO_CHAR(v_p_idpago), v_fecha, v_p_mone, v_p_tc, v_idcaja, v_p_monto, v_p_monto * v_p_tc, 0,
              CASE WHEN v_p_idbanco > 0 THEN v_p_idbanco ELSE NULL END,
              CASE WHEN v_p_idctaban > 0 THEN v_p_idctaban ELSE NULL END,
              v_p_nroope, NULL, '', '', 0, 0,
              '', NULL, 0, 'Pago POS V2 ' || v_doc_nro_str, v_idvende, 0, 0, 0,
              0, v_p_tipomov, v_p_tipofpag, v_idope, 1, 0, v_user, SYSDATE, 'POS_BROKER', v_idpedcab
            );
          END;
        END IF;
      END LOOP;

      -- Registrar auditoria en POS_EVENTOS_RECIBIDOS
      INSERT INTO pos_eventos_recibidos (
        event_uuid, bundle_uuid, series_id, correlativo, idcompany, idempresa, idsucu, idcaja,
        idpedcab, idnrodocvta, total_venta, status, fecharecep, msg_resultado,
        supervisor_uuid, supervisor_id, supervisor_hash, supervisor_reason, payload_json
      ) VALUES (
        v_ev_uuid, v_bundle_uuid, v_ev_series_id, LPAD(TO_CHAR(v_ev_correlativo), 8, '0'),
        v_idcompany, v_idempresa, v_idsucu, v_idcaja,
        v_idpedcab, v_idnrodocvta, v_total, 1, SYSDATE,
        CASE WHEN v_supervisor_user IS NOT NULL THEN 'CONSOLIDADO - SUP_ID:' || v_supervisor_user ELSE 'CONSOLIDADO EXITOSAMENTE' END,
        v_supervisor_uuid, v_supervisor_user, v_supervisor_hash, v_supervisor_reason,
        TO_CLOB(v_supervisor_reason)
      );

      v_docs(i).event_uuid := v_ev_uuid;
      v_docs(i).erp_idped := v_idpedcab;
      v_docs(i).series_id := v_ev_series_id;
      v_docs(i).assigned_number := v_ev_correlativo;
      v_docs(i).erp_document_id := v_idnrodocvta;
      v_docs(i).erp_movement_id := v_idnrodocvta;
    END LOOP;

    -- 8. Construccion del ACK Oficial Idempotente
    v_ack_clob := '{"status":1,"committed":true,"bundle_uuid":"' || v_bundle_uuid || '","payload_hash":"' || v_payload_hash || '","documents":[';
    FOR i IN 1..v_docs.COUNT LOOP
      IF i > 1 THEN v_ack_clob := v_ack_clob || ','; END IF;
      v_ack_clob := v_ack_clob || '{"event_uuid":"' || v_docs(i).event_uuid || '",'
                                || '"erp_idped":' || v_docs(i).erp_idped || ','
                                || '"series_id":"' || v_docs(i).series_id || '",'
                                || '"assigned_number":' || v_docs(i).assigned_number || ','
                                || '"erp_document_id":' || v_docs(i).erp_document_id || ','
                                || '"erp_movements":[' || v_docs(i).erp_movement_id || ']}';
    END LOOP;
    v_ack_clob := v_ack_clob || ']}';

    -- Actualizar cabecera de bundle con el ACK oficial
    UPDATE pos_bundle_recibidos
       SET status = 1,
           ack_json = v_ack_clob,
           fechaproc = SYSDATE,
           msg_resultado = 'CONSOLIDADO EXITOSAMENTE'
     WHERE bundle_uuid = v_bundle_uuid;

    -- ERP-V2-08: UNICO COMMIT ATOMICO IRREVOCABLE
    COMMIT;
    v_committed := TRUE;
    pHttpStatus := 201;

    -- Acciones posteriores al COMMIT aisladas de la transaccion
    BEGIN
      lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_procesar_sales_bundle',
        'Exito bundle_uuid:' || v_bundle_uuid || ' docs:' || v_docs.COUNT, 'bundle_offline');
    EXCEPTION
      WHEN OTHERS THEN NULL;
    END;

    BEGIN
      htp.p(v_ack_clob);
    EXCEPTION
      WHEN OTHERS THEN NULL;
    END;

  EXCEPTION
    WHEN OTHERS THEN
      -- ERP-V2-08: Si la transaccion ya fue comprometida, NUNCA degradar estado
      IF NOT v_committed THEN
        ROLLBACK;
        v_message := SUBSTR(SQLERRM || ' ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE, 1, 950);
        lib.p_log_transac(NVL(v_idcompany, 1), NVL(v_idempresa, 1), 'PACK_APIREST_ERPYCLOUD.p_procesar_sales_bundle',
          'ROLLBACK bundle_uuid:' || v_bundle_uuid || ' Error: ' || v_message, 'error');

        -- ERP-V2-07: Solo marcar status 0 si la fila estaba en 2 (EN PROCESO)
        BEGIN
          UPDATE pos_bundle_recibidos
             SET status = 0,
                 fechaproc = SYSDATE,
                 msg_resultado = 'Error: ' || v_message
           WHERE bundle_uuid = v_bundle_uuid
             AND status = 2;
          COMMIT;
        EXCEPTION WHEN OTHERS THEN NULL;
        END;

        pHttpStatus := 422;
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('committed', false);
        apex_json.write('bundle_uuid', v_bundle_uuid);
        apex_json.write('code', 'BUNDLE_PROCESSING_FAILED');
        apex_json.write('message', 'Error procesando conjunto: ' || v_message);
        apex_json.close_object;
      ELSE
        pHttpStatus := 201;
        htp.p(v_ack_clob);
      END IF;
  END p_procesar_sales_bundle;

  -- ==========================================================================
  -- 24. CONCILIACION CONSISTENTE DE STOCK CON SCN WATERMARK (ERP-V2-03, 04, 05)
  -- ==========================================================================
  PROCEDURE p_stock_reconcile(
     pPayloadJson IN CLOB
  ) IS
    v_http_status NUMBER;
  BEGIN
    p_stock_reconcile(pPayloadJson, NULL, NULL, v_http_status);
  END p_stock_reconcile;

  PROCEDURE p_stock_reconcile(
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pBrokerUuid    IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  ) IS
    v_broker_uuid      VARCHAR2(64);
    v_idcompany        NUMBER;
    v_idempresa        NUMBER;
    v_idsucu           NUMBER;
    v_idcaja           NUMBER;
    v_idalma_filter    NUMBER;
    v_idprodu_filter   NUMBER;
    v_request_scn_str  VARCHAR2(64);
    v_offset           NUMBER := 0;
    v_limit            NUMBER := 500;
    v_total_stock_rows NUMBER := 0;
    v_count_candidates NUMBER := 0;
    v_cand_uuid        VARCHAR2(64);
    v_is_applied       NUMBER;
    v_snapshot_uuid    VARCHAR2(64) := LOWER(SYS_GUID());
    v_scn              NUMBER;
    v_auth_code        VARCHAR2(50);
    v_auth_msg         VARCHAR2(4000);
  BEGIN
    -- ERP-V2-05: Validar presencia inmediata de cabecera Authorization
    IF pAuthorization IS NULL OR LENGTH(TRIM(pAuthorization)) = 0 THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'UNAUTHORIZED');
      apex_json.write('message', 'Cabecera Authorization (Bearer Token) requerida.');
      apex_json.close_object;
      pHttpStatus := 401;
      RETURN;
    END IF;

    BEGIN
      apex_json.parse(pPayloadJson);
    EXCEPTION
      WHEN OTHERS THEN
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('message', 'JSON malformado en stock_reconcile: ' || SQLERRM);
        apex_json.close_object;
        pHttpStatus := 400;
        RETURN;
    END;

    v_broker_uuid     := NVL(pBrokerUuid, apex_json.get_varchar2('broker_uuid'));
    v_idcompany       := NVL(apex_json.get_number('idcompany'), 11);
    v_idempresa       := NVL(apex_json.get_number('idempresa'), 11);
    v_idsucu          := NVL(apex_json.get_number('idsucu'), 6);
    v_idcaja          := NVL(apex_json.get_number('idcaja'), 16);
    v_idalma_filter   := apex_json.get_number('idalma');
    v_idprodu_filter  := apex_json.get_number('idprodu');
    v_request_scn_str := apex_json.get_varchar2('as_of_scn');
    v_offset          := NVL(apex_json.get_number('offset'), 0);
    v_limit           := NVL(apex_json.get_number('limit'), 500);
    v_count_candidates := NVL(apex_json.get_count('candidate_event_uuids'), 0);

    -- ERP-V2-05: Validar autenticacion
    IF NOT f_validate_auth(pAuthorization, v_idcompany, v_idempresa, v_idsucu, v_idcaja, v_broker_uuid, v_auth_code, v_auth_msg, p_is_v2 => TRUE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      IF v_auth_code = 'UNAUTHORIZED' THEN
        pHttpStatus := 401;
      ELSE
        pHttpStatus := 403;
      END IF;
      RETURN;
    END IF;

    -- ERP-V2-03: SCN consistente (reutilizar si se envio en solicitud paginada)
    IF v_request_scn_str IS NOT NULL AND LENGTH(TRIM(v_request_scn_str)) > 0 THEN
      v_scn := TO_NUMBER(TRIM(v_request_scn_str));
    ELSE
      SELECT TIMESTAMP_TO_SCN(SYSTIMESTAMP) INTO v_scn FROM dual;
    END IF;

    -- ERP-V2-04: Conteo total para paginacion bajo el mismo SCN
    SELECT COUNT(*)
      INTO v_total_stock_rows
      FROM stock AS OF SCN v_scn s
     WHERE s.idcompany = v_idcompany
       AND s.idempresa = v_idempresa
       AND (v_idalma_filter IS NULL OR s.idalma = v_idalma_filter)
       AND (v_idprodu_filter IS NULL OR s.idprodu = v_idprodu_filter);

    pHttpStatus := 200;
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('snapshot_uuid', v_snapshot_uuid);
    apex_json.write('snapshot_watermark', TO_CHAR(v_scn));
    apex_json.write('as_of', TO_CHAR(SYSTIMESTAMP AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"'));
    apex_json.open_object('scope');
    apex_json.write('idcompany', v_idcompany);
    apex_json.write('idempresa', v_idempresa);
    apex_json.write('idsucu', v_idsucu);
    apex_json.write('idcaja', v_idcaja);
    IF v_idalma_filter IS NOT NULL THEN
      apex_json.write('idalma', v_idalma_filter);
    END IF;
    apex_json.close_object;

    -- Paginacion metadata
    apex_json.open_object('pagination');
    apex_json.write('offset', v_offset);
    apex_json.write('limit', v_limit);
    apex_json.write('total_rows', v_total_stock_rows);
    apex_json.write('has_more', (v_offset + v_limit < v_total_stock_rows));
    apex_json.close_object;

    -- ERP-V2-03: Evaluacion de candidate_event_uuids AS OF SCN
    apex_json.open_array('applied_event_uuids');
    FOR c IN 1..v_count_candidates LOOP
      v_cand_uuid := apex_json.get_varchar2(p_path => 'candidate_event_uuids[%d]', p0 => c);
      SELECT COUNT(1) INTO v_is_applied
        FROM pos_eventos_recibidos AS OF SCN v_scn
       WHERE event_uuid = v_cand_uuid AND status = 1;
      IF v_is_applied > 0 THEN
        apex_json.write(v_cand_uuid);
      END IF;
    END LOOP;
    apex_json.close_array;

    apex_json.open_array('not_applied_event_uuids');
    FOR c IN 1..v_count_candidates LOOP
      v_cand_uuid := apex_json.get_varchar2(p_path => 'candidate_event_uuids[%d]', p0 => c);
      SELECT COUNT(1) INTO v_is_applied
        FROM pos_eventos_recibidos AS OF SCN v_scn
       WHERE event_uuid = v_cand_uuid AND status = 1;
      IF v_is_applied = 0 THEN
        apex_json.write(v_cand_uuid);
      END IF;
    END LOOP;
    apex_json.close_array;

    -- ERP-V2-04: Filas de stock consistente paginadas e incluyendo ceros (stk_fisico >= 0)
    apex_json.open_array('stock_items');
    FOR s IN (
      SELECT s.idprodu, s.idalma, s.idubica, NVL(TO_CHAR(s.idlote), '') AS lote_id,
             ROUND(s.stk_fisico, 4) AS stk_fisico,
             ROUND(s.stk_reserva, 4) AS stk_reserva,
             ROUND(GREATEST(0, s.stk_fisico - s.stk_reserva), 4) AS stk_disponible
        FROM stock AS OF SCN v_scn s
       WHERE s.idcompany = v_idcompany
         AND s.idempresa = v_idempresa
         AND (v_idalma_filter IS NULL OR s.idalma = v_idalma_filter)
         AND (v_idprodu_filter IS NULL OR s.idprodu = v_idprodu_filter)
       ORDER BY s.idprodu, s.idalma, s.idubica, s.idlote
       OFFSET v_offset ROWS FETCH NEXT v_limit ROWS ONLY
    ) LOOP
      apex_json.open_object;
      apex_json.write('idprodu', s.idprodu);
      apex_json.write('idalma', s.idalma);
      apex_json.write('idubica', s.idubica);
      apex_json.write('lote_id', s.lote_id);
      apex_json.write('stk_fisico', s.stk_fisico);
      apex_json.write('stk_reserva', s.stk_reserva);
      apex_json.write('stk_disponible', s.stk_disponible);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;

    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'RECONCILE_ERROR');
      apex_json.write('message', 'Error en p_stock_reconcile: ' || SQLERRM);
      apex_json.close_object;
      pHttpStatus := 500;
  END p_stock_reconcile;

  -- 4. Regularizacion auditada de bloques de numeracion historicos con broker_uuid NULL
  PROCEDURE p_regularizar_reservas_pos(
     pCompanyId  IN NUMBER DEFAULT NULL,
     pEmpresaId  IN NUMBER DEFAULT NULL,
     pCajaId     IN NUMBER DEFAULT NULL,
     pBrokerUuid IN VARCHAR2 DEFAULT NULL
  ) IS
  BEGIN
    IF pBrokerUuid IS NOT NULL AND pCajaId IS NOT NULL THEN
      UPDATE pos_bloques_reservados
         SET broker_uuid = TRIM(pBrokerUuid)
       WHERE broker_uuid IS NULL
         AND idcaja = pCajaId
         AND (pCompanyId IS NULL OR idcompany = pCompanyId)
         AND (pEmpresaId IS NULL OR idempresa = pEmpresaId);
    ELSE
      FOR r IN (
        SELECT DISTINCT idcompany, idempresa, idsucu, idcaja
          FROM pos_bloques_reservados
         WHERE broker_uuid IS NULL
           AND (pCompanyId IS NULL OR idcompany = pCompanyId)
           AND (pEmpresaId IS NULL OR idempresa = pEmpresaId)
           AND (pCajaId IS NULL OR idcaja = pCajaId)
      ) LOOP
        DECLARE
          v_dev_uuid VARCHAR2(64);
          v_count    NUMBER := 0;
        BEGIN
          SELECT COUNT(*), MAX(device_uuid)
            INTO v_count, v_dev_uuid
            FROM pos_dispositivo
           WHERE idcompany = r.idcompany
             AND idempresa = r.idempresa
             AND idsucu = r.idsucu
             AND idcaja_defa = r.idcaja
             AND estado = 1;

          IF v_count = 1 AND v_dev_uuid IS NOT NULL THEN
            UPDATE pos_bloques_reservados
               SET broker_uuid = v_dev_uuid
             WHERE broker_uuid IS NULL
               AND idcompany = r.idcompany
               AND idempresa = r.idempresa
               AND idsucu = r.idsucu
               AND idcaja = r.idcaja;
          ELSE
            UPDATE pos_bloques_reservados
               SET estado = 0
             WHERE broker_uuid IS NULL
               AND idcompany = r.idcompany
               AND idempresa = r.idempresa
               AND idsucu = r.idsucu
               AND idcaja = r.idcaja;
          END IF;
        END;
      END LOOP;
    END IF;
    COMMIT;
  END p_regularizar_reservas_pos;


  -- ============================================================================
  -- Helper privado para resolver idcompany/idempresa desde el Bearer Token
  PROCEDURE p_resolve_token_tenant(
     pAuthorization IN VARCHAR2,
     pIdCompany     OUT NUMBER,
     pIdEmpresa     OUT NUMBER
  ) IS
    v_tok VARCHAR2(1000);
  BEGIN
    IF UPPER(SUBSTR(TRIM(pAuthorization), 1, 7)) = 'BEARER ' THEN
      v_tok := TRIM(SUBSTR(TRIM(pAuthorization), 8));
    ELSE
      v_tok := TRIM(pAuthorization);
    END IF;
    SELECT idcompany, idempresa
      INTO pIdCompany, pIdEmpresa
      FROM usuarios_web_token
     WHERE token = v_tok
       AND (expirydate IS NULL OR expirydate >= SYSDATE)
       AND ROWNUM = 1;
  END p_resolve_token_tenant;

  -- 5. Validacion de pagos y registro de vouchers/depositos
  -- ============================================================================
  PROCEDURE p_registrar_notificacion_pago(
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  ) IS
    v_idcompany   NUMBER;
    v_idempresa   NUMBER;
    v_idsucu      NUMBER;
    v_idcaja      NUMBER;
    v_broker_uuid VARCHAR2(100);
    v_auth_code   VARCHAR2(50);
    v_auth_msg    VARCHAR2(400);
    v_device_uuid VARCHAR2(120);
    v_billetera   VARCHAR2(30);
    v_monto       NUMBER;
    v_idmoneda    VARCHAR2(3);
    v_nro_ope     VARCHAR2(60);
    v_fecha_str   VARCHAR2(40);
    v_fecha_ope   DATE;
    v_remitente   VARCHAR2(200);
    v_glosa       VARCHAR2(400);
    v_hash_unico  VARCHAR2(64);
    v_useradd     VARCHAR2(50);
    v_stationadd  VARCHAR2(80);
    v_id_disp     NUMBER;
    v_id_notif    NUMBER;
    v_log         VARCHAR2(4000);
  BEGIN
    IF NOT f_validate_auth(pAuthorization, v_idcompany, v_idempresa, v_idsucu, v_idcaja, v_broker_uuid, v_auth_code, v_auth_msg, p_is_v2 => FALSE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      pHttpStatus := CASE WHEN v_auth_code = 'UNAUTHORIZED' THEN 401 ELSE 403 END;
      RETURN;
    END IF;
    p_resolve_token_tenant(pAuthorization, v_idcompany, v_idempresa);

    apex_json.parse(pPayloadJson);
    v_device_uuid := TRIM(apex_json.get_varchar2('device_uuid'));
    v_billetera   := UPPER(TRIM(apex_json.get_varchar2('billetera')));
    v_monto       := apex_json.get_number('monto');
    v_idmoneda    := UPPER(NVL(TRIM(apex_json.get_varchar2('idmoneda')), 'PEN'));
    v_nro_ope     := TRIM(apex_json.get_varchar2('nro_operacion'));
    v_fecha_str   := TRIM(apex_json.get_varchar2('fecha_operacion'));
    v_remitente   := TRIM(apex_json.get_varchar2('remitente'));
    v_glosa       := TRIM(apex_json.get_varchar2('glosa'));
    v_hash_unico  := TRIM(apex_json.get_varchar2('hash_unico'));
    v_useradd     := NVL(TRIM(apex_json.get_varchar2('useradd')), 'API_ANDROID');
    v_stationadd  := NVL(TRIM(apex_json.get_varchar2('stationadd')), v_device_uuid);

    v_log := 'device=' || v_device_uuid || '|billetera=' || v_billetera || '|monto=' || TO_CHAR(v_monto) || '|moneda=' || v_idmoneda || '|op=' || v_nro_ope || '|hash=' || v_hash_unico;
    lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_registrar_notificacion_pago', SUBSTR(v_log, 1, 500), 'PAG_NOTIFICACIONES_BILLETERA');

    IF v_hash_unico IS NULL OR v_billetera IS NULL OR v_monto IS NULL THEN
      pHttpStatus := 400;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'INVALID_PAYLOAD');
      apex_json.write('message', 'billetera, monto y hash_unico son obligatorios');
      apex_json.close_object;
      RETURN;
    END IF;

    -- Idempotencia por hash_unico
    BEGIN
      SELECT id_notificacion INTO v_id_notif
        FROM pag_notificaciones_billetera
       WHERE idcompany = v_idcompany AND idempresa = v_idempresa AND hash_unico = v_hash_unico;
      pHttpStatus := 200;
      apex_json.open_object;
      apex_json.write('status', 1);
      apex_json.write('id_notificacion', v_id_notif);
      apex_json.write('deduplicated', TRUE);
      apex_json.close_object;
      RETURN;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN NULL;
    END;

    IF v_device_uuid IS NOT NULL THEN
      BEGIN
        SELECT id_dispositivo INTO v_id_disp
          FROM pag_dispositivos
         WHERE idcompany = v_idcompany AND idempresa = v_idempresa AND device_uuid = v_device_uuid;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN
          INSERT INTO pag_dispositivos (idcompany, idempresa, idsucu, device_uuid, plataforma, estado, useradd, fecadd, stationadd)
          VALUES (v_idcompany, v_idempresa, v_idsucu, v_device_uuid, 'ANDROID', 1, v_useradd, SYSDATE, v_stationadd)
          RETURNING id_dispositivo INTO v_id_disp;
      END;
    END IF;

    BEGIN
      v_fecha_ope := TO_DATE(SUBSTR(v_fecha_str, 1, 19), 'YYYY-MM-DD"T"HH24:MI:SS');
    EXCEPTION
      WHEN OTHERS THEN v_fecha_ope := SYSDATE;
    END;

    INSERT INTO pag_notificaciones_billetera (
      idcompany, idempresa, idsucu, id_dispositivo, billetera, monto, idmoneda,
      nro_operacion, fecha_operacion, remitente, glosa, hash_unico, raw_json,
      estado_match, estado, useradd, fecadd, stationadd
    ) VALUES (
      v_idcompany, v_idempresa, v_idsucu, v_id_disp, v_billetera, v_monto, v_idmoneda,
      v_nro_ope, v_fecha_ope, v_remitente, v_glosa, v_hash_unico, pPayloadJson,
      'DISPONIBLE', 1, v_useradd, SYSDATE, v_stationadd
    ) RETURNING id_notificacion INTO v_id_notif;

    COMMIT;
    pHttpStatus := 201;
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('id_notificacion', v_id_notif);
    apex_json.write('deduplicated', FALSE);
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      lib.p_logerror(NVL(v_idcompany, 0), NVL(v_idempresa, 0), 'PACK_APIREST_ERPYCLOUD.p_registrar_notificacion_pago', SUBSTR(v_log, 1, 500), 'PAG_NOTIFICACIONES_BILLETERA', SQLERRM, NVL(v_useradd, 'API'));
      pHttpStatus := 500;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'INTERNAL_ERROR');
      apex_json.write('message', SQLERRM);
      apex_json.close_object;
  END p_registrar_notificacion_pago;

  PROCEDURE p_registrar_voucher_deposito(
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  ) IS
    v_idcompany     NUMBER;
    v_idempresa     NUMBER;
    v_idsucu        NUMBER;
    v_idcaja        NUMBER;
    v_broker_uuid   VARCHAR2(100);
    v_auth_code     VARCHAR2(50);
    v_auth_msg      VARCHAR2(400);
    v_origen        VARCHAR2(30);
    v_tipo_ref      VARCHAR2(30);
    v_id_ref        NUMBER;
    v_idbanco       NUMBER;
    v_idctaban      NUMBER;
    v_idcaja_in     NUMBER;
    v_metodo        VARCHAR2(30);
    v_monto_dec     NUMBER;
    v_idmoneda      VARCHAR2(3);
    v_op_dec        VARCHAR2(60);
    v_fec_str       VARCHAR2(40);
    v_fec_dep       DATE;
    v_doc_id_ia     VARCHAR2(80);
    v_sha256        VARCHAR2(64);
    v_url_arch      VARCHAR2(500);
    v_ocr_json      CLOB;
    v_monto_ocr     NUMBER;
    v_moneda_ocr    VARCHAR2(3);
    v_op_ocr        VARCHAR2(60);
    v_motor_ia      VARCHAR2(50);
    v_obs           VARCHAR2(500);
    v_useradd       VARCHAR2(50);
    v_stationadd    VARCHAR2(80);
    v_id_voucher    NUMBER;
    v_exist_id      NUMBER;
    v_best_notif_id NUMBER;
    v_best_score    NUMBER := 0;
    v_est_val       VARCHAR2(25) := 'REVIEW_REQUIRED';
    v_monto_cmp     NUMBER;
    v_moneda_cmp    VARCHAR2(3);
    v_op_cmp        VARCHAR2(60);
    v_log           VARCHAR2(4000);
  BEGIN
    IF NOT f_validate_auth(pAuthorization, v_idcompany, v_idempresa, v_idsucu, v_idcaja, v_broker_uuid, v_auth_code, v_auth_msg, p_is_v2 => FALSE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      pHttpStatus := CASE WHEN v_auth_code = 'UNAUTHORIZED' THEN 401 ELSE 403 END;
      RETURN;
    END IF;
    p_resolve_token_tenant(pAuthorization, v_idcompany, v_idempresa);

    apex_json.parse(pPayloadJson);
    v_origen     := UPPER(NVL(TRIM(apex_json.get_varchar2('origen')), 'REPARTO'));
    v_tipo_ref   := UPPER(NVL(TRIM(apex_json.get_varchar2('tipo_referencia')), 'FACTURA'));
    v_id_ref     := apex_json.get_number('id_referencia');
    v_idbanco    := apex_json.get_number('idbanco');
    v_idctaban   := apex_json.get_number('idctaban');
    v_idcaja_in  := NVL(apex_json.get_number('idcaja'), v_idcaja);
    v_metodo     := UPPER(NVL(TRIM(apex_json.get_varchar2('metodo_pago')), 'YAPE'));
    v_monto_dec  := apex_json.get_number('monto_declarado');
    v_idmoneda   := UPPER(NVL(TRIM(apex_json.get_varchar2('idmoneda')), 'PEN'));
    v_op_dec     := TRIM(apex_json.get_varchar2('nro_operacion_declarado'));
    v_fec_str    := TRIM(apex_json.get_varchar2('fecha_deposito'));
    v_doc_id_ia  := TRIM(apex_json.get_varchar2('document_id_ia'));
    v_sha256     := LOWER(TRIM(apex_json.get_varchar2('sha256_imagen')));
    v_url_arch   := TRIM(apex_json.get_varchar2('url_archivo'));
    v_ocr_json   := apex_json.get_clob('ocr_json');
    v_monto_ocr  := apex_json.get_number('monto_ocr');
    v_moneda_ocr := UPPER(TRIM(apex_json.get_varchar2('moneda_ocr')));
    v_op_ocr     := TRIM(apex_json.get_varchar2('nro_operacion_ocr'));
    v_motor_ia   := TRIM(apex_json.get_varchar2('motor_ia'));
    v_obs        := TRIM(apex_json.get_varchar2('observacion'));
    v_useradd    := NVL(TRIM(apex_json.get_varchar2('useradd')), 'API_PAGO');
    v_stationadd := NVL(TRIM(apex_json.get_varchar2('stationadd')), 'ORDS');

    v_log := 'origen=' || v_origen || '|ref=' || v_tipo_ref || ':' || TO_CHAR(v_id_ref) || '|metodo=' || v_metodo || '|monto_dec=' || TO_CHAR(v_monto_dec) || '|monto_ocr=' || TO_CHAR(v_monto_ocr) || '|op_ocr=' || v_op_ocr || '|sha256=' || SUBSTR(v_sha256, 1, 16);
    lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_registrar_voucher_deposito', SUBSTR(v_log, 1, 500), 'PAG_VOUCHERS_DEPOSITO');

    IF v_sha256 IS NOT NULL THEN
      BEGIN
        SELECT id_voucher INTO v_exist_id
          FROM pag_vouchers_deposito
         WHERE idcompany = v_idcompany AND idempresa = v_idempresa AND sha256_imagen = v_sha256 AND estado = 1;
        pHttpStatus := 409;
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('code', 'DUPLICATE_VOUCHER_IMAGE');
        apex_json.write('id_voucher', v_exist_id);
        apex_json.write('message', 'La imagen del comprobante ya fue registrada anteriormente');
        apex_json.close_object;
        RETURN;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN NULL;
      END;
    END IF;

    BEGIN
      v_fec_dep := TO_DATE(SUBSTR(v_fec_str, 1, 19), 'YYYY-MM-DD"T"HH24:MI:SS');
    EXCEPTION
      WHEN OTHERS THEN v_fec_dep := SYSDATE;
    END;

    v_monto_cmp  := COALESCE(v_monto_ocr, v_monto_dec);
    v_moneda_cmp := COALESCE(v_moneda_ocr, v_idmoneda);
    v_op_cmp     := COALESCE(v_op_ocr, v_op_dec);

    -- Matching Engine contra notificaciones disponibles
    BEGIN
      SELECT id_notificacion, score INTO v_best_notif_id, v_best_score
        FROM (
          SELECT n.id_notificacion,
                 (CASE WHEN v_op_cmp IS NOT NULL AND n.nro_operacion = v_op_cmp THEN 0.60 ELSE 0 END
                + CASE WHEN v_monto_cmp IS NOT NULL AND n.monto = v_monto_cmp AND n.idmoneda = v_moneda_cmp THEN 0.25 ELSE 0 END
                + CASE WHEN ABS(n.fecha_operacion - v_fec_dep) <= (5 / 1440) THEN 0.10 ELSE 0 END
                + CASE WHEN n.billetera = v_metodo THEN 0.05 ELSE 0 END) AS score
            FROM pag_notificaciones_billetera n
           WHERE n.idcompany = v_idcompany
             AND n.idempresa = v_idempresa
             AND n.estado = 1
             AND n.estado_match = 'DISPONIBLE'
           ORDER BY score DESC, n.fecadd DESC
        )
       WHERE score > 0
       FETCH FIRST 1 ROWS ONLY;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
        v_best_notif_id := NULL;
        v_best_score := 0;
    END;

    IF v_best_score >= 0.85 THEN
      v_est_val := 'CONFIRMED';
      UPDATE pag_notificaciones_billetera
         SET estado_match = 'EMPAREJADA', usermod = v_useradd, fecmod = SYSDATE, stationmod = v_stationadd
       WHERE id_notificacion = v_best_notif_id;
    ELSIF v_best_notif_id IS NOT NULL THEN
      v_est_val := 'REVIEW_REQUIRED';
    ELSE
      v_est_val := 'PENDING';
    END IF;

    INSERT INTO pag_vouchers_deposito (
      idcompany, idempresa, idsucu, origen, tipo_referencia, id_referencia,
      idbanco, idctaban, idcaja, metodo_pago, monto_declarado, idmoneda,
      nro_operacion_declarado, fecha_deposito, document_id_ia, sha256_imagen,
      url_archivo, ocr_json, monto_ocr, moneda_ocr, nro_operacion_ocr, motor_ia,
      estado_validacion, id_notificacion_match, match_score, procesado_cxc,
      observacion, estado, useradd, fecadd, stationadd
    ) VALUES (
      v_idcompany, v_idempresa, v_idsucu, v_origen, v_tipo_ref, v_id_ref,
      v_idbanco, v_idctaban, v_idcaja_in, v_metodo, v_monto_dec, v_idmoneda,
      v_op_dec, v_fec_dep, v_doc_id_ia, v_sha256,
      v_url_arch, v_ocr_json, v_monto_ocr, v_moneda_ocr, v_op_ocr, v_motor_ia,
      v_est_val, v_best_notif_id, v_best_score, 0,
      v_obs, 1, v_useradd, SYSDATE, v_stationadd
    ) RETURNING id_voucher INTO v_id_voucher;

    INSERT INTO pag_voucher_historial (
      id_voucher, idcompany, idempresa, estado_anterior, estado_nuevo, motivo, useradd, fecadd, stationadd
    ) VALUES (
      v_id_voucher, v_idcompany, v_idempresa, NULL, v_est_val,
      'Registro inicial (score=' || TO_CHAR(v_best_score) || ')', v_useradd, SYSDATE, v_stationadd
    );

    COMMIT;
    pHttpStatus := 201;
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('id_voucher', v_id_voucher);
    apex_json.write('estado_validacion', v_est_val);
    apex_json.write('match_score', v_best_score);
    apex_json.write('id_notificacion_match', v_best_notif_id);
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      lib.p_logerror(NVL(v_idcompany, 0), NVL(v_idempresa, 0), 'PACK_APIREST_ERPYCLOUD.p_registrar_voucher_deposito', SUBSTR(v_log, 1, 500), 'PAG_VOUCHERS_DEPOSITO', SQLERRM, NVL(v_useradd, 'API'));
      pHttpStatus := 500;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'INTERNAL_ERROR');
      apex_json.write('message', SQLERRM);
      apex_json.close_object;
  END p_registrar_voucher_deposito;

  PROCEDURE p_listar_vouchers_pendientes(
     pAuthorization IN VARCHAR2,
     pEstado        IN VARCHAR2 DEFAULT 'REVIEW_REQUIRED',
     pOffset        IN NUMBER DEFAULT 0,
     pLimit         IN NUMBER DEFAULT 50,
     pHttpStatus    OUT NUMBER
  ) IS
    v_idcompany   NUMBER;
    v_idempresa   NUMBER;
    v_idsucu      NUMBER;
    v_idcaja      NUMBER;
    v_broker_uuid VARCHAR2(100);
    v_auth_code   VARCHAR2(50);
    v_auth_msg    VARCHAR2(400);
    v_est         VARCHAR2(25) := UPPER(NVL(TRIM(pEstado), 'REVIEW_REQUIRED'));
    v_off         NUMBER := GREATEST(0, NVL(pOffset, 0));
    v_lim         NUMBER := LEAST(200, GREATEST(1, NVL(pLimit, 50)));
  BEGIN
    IF NOT f_validate_auth(pAuthorization, v_idcompany, v_idempresa, v_idsucu, v_idcaja, v_broker_uuid, v_auth_code, v_auth_msg, p_is_v2 => FALSE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      pHttpStatus := CASE WHEN v_auth_code = 'UNAUTHORIZED' THEN 401 ELSE 403 END;
      RETURN;
    END IF;
    p_resolve_token_tenant(pAuthorization, v_idcompany, v_idempresa);

    lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_listar_vouchers_pendientes', 'estado=' || v_est || '|off=' || v_off || '|lim=' || v_lim, 'PAG_VOUCHERS_DEPOSITO');

    pHttpStatus := 200;
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.open_array('items');
    FOR r IN (
      SELECT id_voucher, origen, tipo_referencia, id_referencia, metodo_pago,
             monto_declarado, idmoneda, nro_operacion_declarado,
             monto_ocr, moneda_ocr, nro_operacion_ocr, motor_ia,
             estado_validacion, match_score, procesado_cxc, fecadd
        FROM pag_vouchers_deposito
       WHERE idcompany = v_idcompany
         AND idempresa = v_idempresa
         AND estado = 1
         AND (v_est = 'ALL' OR estado_validacion = v_est)
       ORDER BY fecadd DESC
       OFFSET v_off ROWS FETCH NEXT v_lim ROWS ONLY
    ) LOOP
      apex_json.open_object;
      apex_json.write('id_voucher', r.id_voucher);
      apex_json.write('origen', r.origen);
      apex_json.write('tipo_referencia', r.tipo_referencia);
      apex_json.write('id_referencia', r.id_referencia);
      apex_json.write('metodo_pago', r.metodo_pago);
      apex_json.write('monto_declarado', r.monto_declarado);
      apex_json.write('idmoneda', r.idmoneda);
      apex_json.write('nro_operacion_declarado', r.nro_operacion_declarado);
      apex_json.write('monto_ocr', r.monto_ocr);
      apex_json.write('moneda_ocr', r.moneda_ocr);
      apex_json.write('nro_operacion_ocr', r.nro_operacion_ocr);
      apex_json.write('estado_validacion', r.estado_validacion);
      apex_json.write('match_score', r.match_score);
      apex_json.write('procesado_cxc', r.procesado_cxc);
      apex_json.close_object;
    END LOOP;
    apex_json.close_array;
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_logerror(NVL(v_idcompany, 0), NVL(v_idempresa, 0), 'PACK_APIREST_ERPYCLOUD.p_listar_vouchers_pendientes', 'estado=' || v_est, 'PAG_VOUCHERS_DEPOSITO', SQLERRM, 'API');
      pHttpStatus := 500;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', SQLERRM);
      apex_json.close_object;
  END p_listar_vouchers_pendientes;

  PROCEDURE p_obtener_voucher_deposito(
     pAuthorization IN VARCHAR2,
     pIdVoucher     IN NUMBER,
     pHttpStatus    OUT NUMBER
  ) IS
    v_idcompany   NUMBER;
    v_idempresa   NUMBER;
    v_idsucu      NUMBER;
    v_idcaja      NUMBER;
    v_broker_uuid VARCHAR2(100);
    v_auth_code   VARCHAR2(50);
    v_auth_msg    VARCHAR2(400);
    v_row         pag_vouchers_deposito%ROWTYPE;
  BEGIN
    IF NOT f_validate_auth(pAuthorization, v_idcompany, v_idempresa, v_idsucu, v_idcaja, v_broker_uuid, v_auth_code, v_auth_msg, p_is_v2 => FALSE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      pHttpStatus := CASE WHEN v_auth_code = 'UNAUTHORIZED' THEN 401 ELSE 403 END;
      RETURN;
    END IF;
    p_resolve_token_tenant(pAuthorization, v_idcompany, v_idempresa);

    lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_obtener_voucher_deposito', 'id_voucher=' || TO_CHAR(pIdVoucher), 'PAG_VOUCHERS_DEPOSITO');

    BEGIN
      SELECT * INTO v_row
        FROM pag_vouchers_deposito
       WHERE id_voucher = pIdVoucher AND idcompany = v_idcompany AND idempresa = v_idempresa AND estado = 1;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
        pHttpStatus := 404;
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('code', 'NOT_FOUND');
        apex_json.write('message', 'Voucher no encontrado');
        apex_json.close_object;
        RETURN;
    END;

    pHttpStatus := 200;
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('id_voucher', v_row.id_voucher);
    apex_json.write('origen', v_row.origen);
    apex_json.write('tipo_referencia', v_row.tipo_referencia);
    apex_json.write('id_referencia', v_row.id_referencia);
    apex_json.write('idbanco', v_row.idbanco);
    apex_json.write('idctaban', v_row.idctaban);
    apex_json.write('metodo_pago', v_row.metodo_pago);
    apex_json.write('monto_declarado', v_row.monto_declarado);
    apex_json.write('idmoneda', v_row.idmoneda);
    apex_json.write('nro_operacion_declarado', v_row.nro_operacion_declarado);
    apex_json.write('document_id_ia', v_row.document_id_ia);
    apex_json.write('monto_ocr', v_row.monto_ocr);
    apex_json.write('moneda_ocr', v_row.moneda_ocr);
    apex_json.write('nro_operacion_ocr', v_row.nro_operacion_ocr);
    apex_json.write('motor_ia', v_row.motor_ia);
    apex_json.write('estado_validacion', v_row.estado_validacion);
    apex_json.write('match_score', v_row.match_score);
    apex_json.write('id_notificacion_match', v_row.id_notificacion_match);
    apex_json.write('procesado_cxc', v_row.procesado_cxc);
    apex_json.write('nro_ope_cxc', v_row.nro_ope_cxc);
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      lib.p_logerror(NVL(v_idcompany, 0), NVL(v_idempresa, 0), 'PACK_APIREST_ERPYCLOUD.p_obtener_voucher_deposito', 'id_voucher=' || TO_CHAR(pIdVoucher), 'PAG_VOUCHERS_DEPOSITO', SQLERRM, 'API');
      pHttpStatus := 500;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', SQLERRM);
      apex_json.close_object;
  END p_obtener_voucher_deposito;

  PROCEDURE p_confirmar_voucher_deposito(
     pIdVoucher     IN NUMBER,
     pPayloadJson   IN CLOB,
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  ) IS
    v_idcompany   NUMBER;
    v_idempresa   NUMBER;
    v_idsucu      NUMBER;
    v_idcaja      NUMBER;
    v_broker_uuid VARCHAR2(100);
    v_auth_code   VARCHAR2(50);
    v_auth_msg    VARCHAR2(400);
    v_row         pag_vouchers_deposito%ROWTYPE;
    v_accion      VARCHAR2(20);
    v_motivo      VARCHAR2(500);
    v_usumod      VARCHAR2(50);
    v_stationmod  VARCHAR2(80);
    v_idtdocu     NUMBER;
    v_tipocambio  NUMBER;
    v_aplicar_cxc NUMBER;
    v_nro_ope_cxc NUMBER := 0;
    v_sta_err     NUMBER := 0;
    v_msg_err     VARCHAR2(1000);
    v_sesion      NUMBER;
    v_nuevo_est   VARCHAR2(25);
    v_log         VARCHAR2(4000);
  BEGIN
    IF NOT f_validate_auth(pAuthorization, v_idcompany, v_idempresa, v_idsucu, v_idcaja, v_broker_uuid, v_auth_code, v_auth_msg, p_is_v2 => FALSE) THEN
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', v_auth_code);
      apex_json.write('message', v_auth_msg);
      apex_json.close_object;
      pHttpStatus := CASE WHEN v_auth_code = 'UNAUTHORIZED' THEN 401 ELSE 403 END;
      RETURN;
    END IF;
    p_resolve_token_tenant(pAuthorization, v_idcompany, v_idempresa);

    apex_json.parse(pPayloadJson);
    v_accion      := UPPER(NVL(TRIM(apex_json.get_varchar2('accion')), 'CONFIRMAR'));
    v_motivo      := TRIM(apex_json.get_varchar2('motivo'));
    v_usumod      := NVL(TRIM(apex_json.get_varchar2('usermod')), 'TESORERIA');
    v_stationmod  := NVL(TRIM(apex_json.get_varchar2('stationmod')), 'APEX');
    v_idtdocu     := apex_json.get_number('idtdocu');
    v_tipocambio  := NVL(apex_json.get_number('tipocambio'), 1);
    v_aplicar_cxc := NVL(apex_json.get_number('aplicar_cxc'), 0);

    v_log := 'id_voucher=' || TO_CHAR(pIdVoucher) || '|accion=' || v_accion || '|aplicar_cxc=' || TO_CHAR(v_aplicar_cxc) || '|idtdocu=' || TO_CHAR(v_idtdocu);
    lib.p_log_transac(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_confirmar_voucher_deposito', SUBSTR(v_log, 1, 500), 'PAG_VOUCHERS_DEPOSITO');

    BEGIN
      SELECT * INTO v_row
        FROM pag_vouchers_deposito
       WHERE id_voucher = pIdVoucher AND idcompany = v_idcompany AND idempresa = v_idempresa AND estado = 1
         FOR UPDATE;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
        pHttpStatus := 404;
        apex_json.open_object;
        apex_json.write('status', 0);
        apex_json.write('code', 'NOT_FOUND');
        apex_json.write('message', 'Voucher no encontrado');
        apex_json.close_object;
        RETURN;
    END;

    IF v_accion = 'RECHAZAR' THEN
      v_nuevo_est := 'REJECTED';
    ELSE
      v_nuevo_est := 'CONFIRMED';
      IF v_aplicar_cxc = 1 AND v_row.procesado_cxc = 0 AND v_row.tipo_referencia = 'FACTURA' AND v_row.id_referencia IS NOT NULL THEN
        SELECT TO_NUMBER(TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISS')) INTO v_sesion FROM dual;
        fabrio.PACK_COBRANZAS.p_Add_Cobranza_TMP(
          nidcompany        => v_idcompany,
          nidempresa        => v_idempresa,
          nIdSuc            => NVL(v_row.idsucu, v_idsucu),
          nidope_sesion     => v_sesion,
          ntipodocpago      => 9,
          nidnroordenpago   => 0,
          nTipoAnalisis     => 1,
          nidtdocu          => NVL(v_idtdocu, 1),
          nidnrodoc_cab     => v_row.id_referencia,
          nIdPedidoCAB      => NULL,
          nIdPago           => NULL,
          dfechamov         => NVL(v_row.fecha_deposito, SYSDATE),
          cidmonedaPago     => NVL(v_row.moneda_ocr, v_row.idmoneda),
          ntipocambio       => v_tipocambio,
          nidcaja           => v_row.idcaja,
          nimporte          => COALESCE(v_row.monto_ocr, v_row.monto_declarado),
          nidbanco          => v_row.idbanco,
          nidctaban         => v_row.idctaban,
          cnroope_chqlet    => COALESCE(v_row.nro_operacion_ocr, v_row.nro_operacion_declarado),
          dfechadepo_dife   => v_row.fecha_deposito,
          cseccion          => NULL,
          cagencia          => NULL,
          nidtdocu_ref      => NULL,
          nidnrodoccab_refe => NULL,
          cglosa            => 'VOUCHER_ID=' || TO_CHAR(v_row.id_voucher),
          nidpersonal       => NULL,
          nidtransporte     => NULL,
          nIdProvCli        => NULL,
          ngps_latitud      => NULL,
          ngps_longitud     => NULL,
          nvalor_retencion  => 0,
          nFlagVuelto       => 0,
          cUsuaccion        => v_usumod,
          nNroOpe           => v_nro_ope_cxc,
          nStaErr           => v_sta_err,
          cMsgErr           => v_msg_err
        );
        IF NVL(v_sta_err, 0) <> 0 THEN
          ROLLBACK;
          lib.p_logerror(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_confirmar_voucher_deposito', SUBSTR(v_log, 1, 500), 'PACK_COBRANZAS', v_msg_err, v_usumod);
          pHttpStatus := 422;
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('code', 'CXC_ERROR');
          apex_json.write('message', v_msg_err);
          apex_json.close_object;
          RETURN;
        END IF;

        fabrio.PACK_COBRANZAS.p_Procesa_Amortizacion(
          nidcompany    => v_idcompany,
          nidEmpresa    => v_idempresa,
          nIdSuc        => NVL(v_row.idsucu, v_idsucu),
          nidSesion     => TO_CHAR(v_sesion),
          ntipodocpago  => 9,
          nidNroOrden   => 0,
          nTipoAnalisis => 1,
          nIdDocvta     => v_row.id_referencia,
          cUsuaccion    => v_usumod,
          nNroOpe       => v_nro_ope_cxc,
          nStaErr       => v_sta_err,
          cMsgErr       => v_msg_err
        );
        IF NVL(v_sta_err, 0) <> 0 THEN
          ROLLBACK;
          lib.p_logerror(v_idcompany, v_idempresa, 'PACK_APIREST_ERPYCLOUD.p_confirmar_voucher_deposito', SUBSTR(v_log, 1, 500), 'PACK_COBRANZAS', v_msg_err, v_usumod);
          pHttpStatus := 422;
          apex_json.open_object;
          apex_json.write('status', 0);
          apex_json.write('code', 'CXC_AMORTIZA_ERROR');
          apex_json.write('message', v_msg_err);
          apex_json.close_object;
          RETURN;
        END IF;
      END IF;
    END IF;

    UPDATE pag_vouchers_deposito
       SET estado_validacion = v_nuevo_est,
           procesado_cxc     = CASE WHEN v_nro_ope_cxc > 0 THEN 1 ELSE procesado_cxc END,
           nro_ope_cxc       = CASE WHEN v_nro_ope_cxc > 0 THEN v_nro_ope_cxc ELSE nro_ope_cxc END,
           observacion       = NVL(v_motivo, observacion),
           usermod           = v_usumod,
           fecmod            = SYSDATE,
           stationmod        = v_stationmod
     WHERE id_voucher = pIdVoucher;

    INSERT INTO pag_voucher_historial (
      id_voucher, idcompany, idempresa, estado_anterior, estado_nuevo, motivo, useradd, fecadd, stationadd
    ) VALUES (
      pIdVoucher, v_idcompany, v_idempresa, v_row.estado_validacion, v_nuevo_est, v_motivo, v_usumod, SYSDATE, v_stationmod
    );

    COMMIT;
    pHttpStatus := 200;
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('id_voucher', pIdVoucher);
    apex_json.write('estado_validacion', v_nuevo_est);
    apex_json.write('nro_ope_cxc', v_nro_ope_cxc);
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      lib.p_logerror(NVL(v_idcompany, 0), NVL(v_idempresa, 0), 'PACK_APIREST_ERPYCLOUD.p_confirmar_voucher_deposito', SUBSTR(v_log, 1, 500), 'PAG_VOUCHERS_DEPOSITO', SQLERRM, NVL(v_usumod, 'API'));
      pHttpStatus := 500;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('message', SQLERRM);
      apex_json.close_object;
  END p_confirmar_voucher_deposito;


  -- ============================================================================
  -- 6. Login de servicios/APIs sin sucursal
  -- ============================================================================
  PROCEDURE p_login_servicio_api(
     pPayloadJson   IN CLOB,
     pHttpStatus    OUT NUMBER
  ) IS
    v_company_id  NUMBER;
    v_empresa_id  NUMBER;
    v_user        VARCHAR2(100);
    v_pass        VARCHAR2(255);
    nIdUser       NUMBER := 0;
    cPswDb        VARCHAR2(255);
    v_pwd_clear   VARCHAR2(255);
    bValid        BOOLEAN := FALSE;
    v_token       VARCHAR2(128);
    v_log         VARCHAR2(4000);
  BEGIN
    apex_json.parse(pPayloadJson);
    v_company_id := apex_json.get_number('companyId');
    v_empresa_id := apex_json.get_number('empresaId');
    v_user       := TRIM(apex_json.get_varchar2('pUser'));
    v_pass       := apex_json.get_varchar2('pPass');

    v_log := 'companyId=' || NVL(TO_CHAR(v_company_id), 'NULL') ||
             '|empresaId=' || NVL(TO_CHAR(v_empresa_id), 'NULL') ||
             '|pUser=' || NVL(v_user, 'NULL');
    lib.p_log_transac(NVL(v_company_id, 0), NVL(v_empresa_id, 0), 'PACK_APIREST_ERPYCLOUD.p_login_servicio_api', SUBSTR(v_log, 1, 500), 'USUARIOS_WEB_TOKEN');

    IF v_company_id IS NULL OR v_empresa_id IS NULL OR v_user IS NULL OR v_pass IS NULL THEN
      pHttpStatus := 400;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'INVALID_PAYLOAD');
      apex_json.write('message', 'companyId, empresaId, pUser y pPass son obligatorios');
      apex_json.close_object;
      RETURN;
    END IF;

    BEGIN
      SELECT u.iduser, u.psw_sys
        INTO nIdUser, cPswDb
        FROM usuarios u
       WHERE u.idcompany = v_company_id
         AND u.idempresa = v_empresa_id
         AND UPPER(u.username) = UPPER(v_user)
         AND u.estado = 1
         AND ROWNUM = 1;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
        nIdUser := 0;
    END;

    IF nIdUser > 0 THEN
      IF lib.p_login_user_APEX(v_company_id, 0, v_user, v_pass, v_pwd_clear) = 1 THEN
        bValid := TRUE;
      ELSE
        BEGIN
          v_pwd_clear := lib.f_dencrypt(cPswDb);
          IF UPPER(TRIM(v_pwd_clear)) = UPPER(TRIM(v_pass)) THEN
            bValid := TRUE;
          END IF;
        EXCEPTION
          WHEN OTHERS THEN
            IF cPswDb = v_pass THEN
              bValid := TRUE;
            END IF;
        END;
      END IF;
      IF NOT bValid THEN
        nIdUser := 0;
      END IF;
    END IF;

    IF nIdUser = 0 THEN
      pHttpStatus := 401;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'UNAUTHORIZED');
      apex_json.write('message', 'Usuario o contrasena incorrectos.');
      apex_json.close_object;
      RETURN;
    END IF;

    v_token := LOWER(RAWTOHEX(SYS_GUID()) || RAWTOHEX(SYS_GUID()));

    INSERT INTO usuarios_web_token (idcompany, idempresa, usu_id, token, expirydate, tipo)
    VALUES (v_company_id, v_empresa_id, nIdUser, v_token, SYSDATE + 1, 'A');
    COMMIT;

    pHttpStatus := 200;
    apex_json.open_object;
    apex_json.write('status', 1);
    apex_json.write('iduser', nIdUser);
    apex_json.write('idcompany', v_company_id);
    apex_json.write('idempresa', v_empresa_id);
    apex_json.write('token', v_token);
    apex_json.write('expires_in_hours', 24);
    apex_json.write('message', 'Login de servicio exitoso.');
    apex_json.close_object;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      lib.p_logerror(NVL(v_company_id, 0), NVL(v_empresa_id, 0), 'PACK_APIREST_ERPYCLOUD.p_login_servicio_api', SUBSTR(v_log, 1, 500), 'USUARIOS_WEB_TOKEN', SQLERRM, NVL(v_user, 'API'));
      pHttpStatus := 500;
      apex_json.open_object;
      apex_json.write('status', 0);
      apex_json.write('code', 'INTERNAL_ERROR');
      apex_json.write('message', SQLERRM);
      apex_json.close_object;
  END p_login_servicio_api;


  -- --------------------------------------------------------------------------
  -- 24. AUTENTICACION, CONTEXTO, REFRESH Y LOGOUT PARA WMS ANDROID
  -- --------------------------------------------------------------------------
  FUNCTION f_wms_validate_token(
     pAuthorization  IN  VARCHAR2,
     pCompanyId      OUT NUMBER,
     pEmpresaId      OUT NUMBER,
     pIdUser         OUT NUMBER,
     pUsername       OUT VARCHAR2,
     pNombreUser     OUT VARCHAR2,
     pIdPersonal     OUT NUMBER,
     pNivel          OUT NUMBER,
     pFlagDocMovAlma OUT NUMBER,
     pExpiryDate     OUT DATE,
     pTokenClean     OUT VARCHAR2,
     pErrCode        OUT VARCHAR2,
     pErrMsg         OUT VARCHAR2,
     pHttpStatus     OUT NUMBER
  ) RETURN BOOLEAN IS
     v_estado_usr NUMBER := 0;
     v_fechaini   DATE;
     v_fechafin   DATE;
  BEGIN
     IF pAuthorization IS NULL OR LENGTH(TRIM(pAuthorization)) = 0 THEN
       pErrCode    := 'UNAUTHORIZED';
       pErrMsg     := 'Cabecera Authorization (Bearer Token) requerida.';
       pHttpStatus := 401;
       RETURN FALSE;
     END IF;

     IF UPPER(SUBSTR(TRIM(pAuthorization), 1, 7)) = 'BEARER ' THEN
       pTokenClean := TRIM(SUBSTR(TRIM(pAuthorization), 8));
     ELSE
       pTokenClean := TRIM(pAuthorization);
     END IF;

     IF pTokenClean IS NULL OR LENGTH(pTokenClean) = 0 THEN
       pErrCode    := 'UNAUTHORIZED';
       pErrMsg     := 'Token Bearer vacio o formato invalido.';
       pHttpStatus := 401;
       RETURN FALSE;
     END IF;

     BEGIN
       SELECT t.idcompany, t.idempresa, t.usu_id, t.expirydate
         INTO pCompanyId, pEmpresaId, pIdUser, pExpiryDate
         FROM usuarios_web_token t
        WHERE t.token = pTokenClean
          AND (t.expirydate IS NULL OR t.expirydate >= SYSDATE)
          AND ROWNUM = 1;
     EXCEPTION
       WHEN NO_DATA_FOUND THEN
         pErrCode    := 'SESSION_EXPIRED';
         pErrMsg     := 'Sesion invalida o expirada. Inicia sesion nuevamente.';
         pHttpStatus := 401;
         RETURN FALSE;
     END;

     BEGIN
       SELECT u.username,
              NVL(u.nombreuser, u.username),
              NVL(u.idpersonal, 0),
              NVL(u.nivel, 3),
              NVL(u.flag_docmovalma, 0),
              NVL(u.estado, 0),
              u.fechaini,
              u.fechafin
         INTO pUsername, pNombreUser, pIdPersonal, pNivel, pFlagDocMovAlma, v_estado_usr, v_fechaini, v_fechafin
         FROM usuarios u
        WHERE u.iduser = pIdUser
          AND ROWNUM = 1;
     EXCEPTION
       WHEN NO_DATA_FOUND THEN
         pErrCode    := 'UNAUTHORIZED';
         pErrMsg     := 'Usuario asociado al token no existe.';
         pHttpStatus := 401;
         RETURN FALSE;
     END;

     IF v_estado_usr <> 1 THEN
       pErrCode    := 'USER_INACTIVE';
       pErrMsg     := 'El usuario se encuentra inactivo o bloqueado.';
       pHttpStatus := 403;
       RETURN FALSE;
     END IF;

     IF (v_fechaini IS NOT NULL AND v_fechaini > SYSDATE)
        OR (v_fechafin IS NOT NULL AND v_fechafin < SYSDATE) THEN
       pErrCode    := 'USER_EXPIRED';
       pErrMsg     := 'La vigencia del usuario ha expirado.';
       pHttpStatus := 403;
       RETURN FALSE;
     END IF;

     RETURN TRUE;
  EXCEPTION
     WHEN OTHERS THEN
       pErrCode    := 'AUTH_ERROR';
       pErrMsg     := 'Error validando sesion: ' || SQLERRM;
       pHttpStatus := 500;
       RETURN FALSE;
  END f_wms_validate_token;

  PROCEDURE p_wms_write_context_json(
     pCompanyId      IN NUMBER,
     pEmpresaId      IN NUMBER,
     pIdUser         IN NUMBER,
     pUsername       IN VARCHAR2,
     pNombreUser     IN VARCHAR2,
     pIdPersonal     IN NUMBER,
     pNivel          IN NUMBER,
     pFlagDocMovAlma IN NUMBER
  ) IS
     v_rol_general VARCHAR2(30);
  BEGIN
     v_rol_general := CASE pNivel
                        WHEN 0 THEN 'SISTEMA'
                        WHEN 1 THEN 'ADMINISTRADOR'
                        WHEN 2 THEN 'OPERADOR'
                        WHEN 3 THEN 'USUARIO_ESTANDAR'
                        WHEN 4 THEN 'USUARIO_BASICO'
                        ELSE 'EXTERNO'
                      END;

     apex_json.open_object('operator');
     apex_json.write('iduser', pIdUser);
     apex_json.write('username', pUsername);
     apex_json.write('nombreuser', pNombreUser);
     apex_json.write('idpersonal', pIdPersonal);
     apex_json.write('nivel', pNivel);
     apex_json.write('rol_general', v_rol_general);
     apex_json.write('flag_docmovalma', pFlagDocMovAlma);
     apex_json.close_object;

     apex_json.open_array('empresas');
     FOR e IN (
       SELECT emp.idcompany, emp.idempresa, emp.ruc, emp.razonsocial,
              NVL(emp.direccion, 'LIMA') direccion,
              NVL(emp.idsucu_defa, 0) idsucu_defa
         FROM empresas emp
        WHERE emp.idcompany = pCompanyId
          AND emp.estado = 1
          AND (
                emp.idempresa = pEmpresaId
                OR EXISTS (
                     SELECT 1
                       FROM user_empresa ue
                      WHERE ue.idcompany = emp.idcompany
                        AND ue.idempresa = emp.idempresa
                        AND ue.iduser = pIdUser
                        AND ue.estado = 1
                   )
              )
        ORDER BY emp.idempresa
     ) LOOP
       apex_json.open_object;
       apex_json.write('idcompany', e.idcompany);
       apex_json.write('idempresa', e.idempresa);
       apex_json.write('ruc', e.ruc);
       apex_json.write('razonsocial', e.razonsocial);
       apex_json.write('direccion', e.direccion);
       apex_json.write('idsucu_defa', e.idsucu_defa);
       apex_json.close_object;
     END LOOP;
     apex_json.close_array;

     apex_json.open_array('sucursales');
     FOR s IN (
       SELECT s.idcompany, s.idempresa, s.idsucu, s.nombresuc, NVL(s.idalma, 0) idalma_defa
         FROM sucursal s
         JOIN user_sucu us
           ON us.idsucu = s.idsucu
          AND us.idempresa = s.idempresa
          AND us.idcompany = s.idcompany
        WHERE s.idcompany = pCompanyId
          AND s.estado = 1
          AND us.iduser = pIdUser
          AND us.estado = 1
          AND (
                s.idempresa = pEmpresaId
                OR EXISTS (
                     SELECT 1
                       FROM user_empresa ue
                      WHERE ue.idcompany = s.idcompany
                        AND ue.idempresa = s.idempresa
                        AND ue.iduser = pIdUser
                        AND ue.estado = 1
                   )
              )
        ORDER BY s.idempresa, s.idsucu
     ) LOOP
       apex_json.open_object;
       apex_json.write('idcompany', s.idcompany);
       apex_json.write('idempresa', s.idempresa);
       apex_json.write('idsucu', s.idsucu);
       apex_json.write('nombresuc', s.nombresuc);
       apex_json.write('idalma_defa', s.idalma_defa);
       apex_json.close_object;
     END LOOP;
     apex_json.close_array;

     apex_json.open_array('almacenes');
     FOR a IN (
       SELECT DISTINCT
              asu.idcompany, asu.idempresa, asu.idsucu,
              al.idalma, al.codalmacen, al.nombre,
              NVL(al.tipoalma, 1) tipoalma,
              CASE NVL(al.tipoalma, 1)
                WHEN 1 THEN 'INTERNO'
                WHEN 2 THEN 'EXTERNO'
                WHEN 3 THEN 'EXTERNO_RECEPTOR'
                WHEN 4 THEN 'VIRTUAL'
                ELSE 'OTRO'
              END tipoalma_desc,
              NVL(al.flagvta, 0) flagvta,
              NVL(asu.idalma_group, al.idalma) idalma_group,
              NVL(asu.order_prio, 99999) order_prio
         FROM alma_suc asu
         JOIN almacen al
           ON al.idalma = asu.idalma
          AND al.idempresa = asu.idempresa
          AND al.idcompany = asu.idcompany
         JOIN user_sucu us
           ON us.idsucu = asu.idsucu
          AND us.idempresa = asu.idempresa
          AND us.idcompany = asu.idcompany
        WHERE asu.idcompany = pCompanyId
          AND asu.estado = 1
          AND al.estado = 1
          AND us.iduser = pIdUser
          AND us.estado = 1
          AND (
                asu.idempresa = pEmpresaId
                OR EXISTS (
                     SELECT 1
                       FROM user_empresa ue
                      WHERE ue.idcompany = asu.idcompany
                        AND ue.idempresa = asu.idempresa
                        AND ue.iduser = pIdUser
                        AND ue.estado = 1
                   )
              )
        ORDER BY asu.idempresa, asu.idsucu, NVL(asu.order_prio, 99999), al.idalma
     ) LOOP
       apex_json.open_object;
       apex_json.write('idcompany', a.idcompany);
       apex_json.write('idempresa', a.idempresa);
       apex_json.write('idsucu', a.idsucu);
       apex_json.write('idalma', a.idalma);
       apex_json.write('codalmacen', a.codalmacen);
       apex_json.write('nombre', a.nombre);
       apex_json.write('tipoalma', a.tipoalma);
       apex_json.write('tipoalma_desc', a.tipoalma_desc);
       apex_json.write('flagvta', a.flagvta);
       apex_json.write('idalma_group', a.idalma_group);
       apex_json.write('order_prio', a.order_prio);
       apex_json.close_object;
     END LOOP;
     apex_json.close_array;

     apex_json.open_array('permisos_wms');
     FOR p IN (
       SELECT urm.idempresa, urm.idsucu, urm.codmodulo, urm.rol,
              urm.flag_aprobar, urm.flag_cerrar, urm.flag_revertir,
              urm.monto_max_aprobacion
         FROM user_rol_modulo urm
        WHERE urm.idcompany = pCompanyId
          AND urm.iduser = pIdUser
          AND urm.codmodulo = 'WMS'
          AND urm.estado = 1
        ORDER BY urm.idempresa, urm.idsucu, urm.rol
     ) LOOP
       apex_json.open_object;
       apex_json.write('idempresa', p.idempresa);
       apex_json.write('idsucu', p.idsucu);
       apex_json.write('codmodulo', p.codmodulo);
       apex_json.write('rol', p.rol);
       apex_json.write('flag_aprobar', p.flag_aprobar);
       apex_json.write('flag_cerrar', p.flag_cerrar);
       apex_json.write('flag_revertir', p.flag_revertir);
       apex_json.write('monto_max_aprobacion', p.monto_max_aprobacion, p_write_null => TRUE);
       apex_json.close_object;
     END LOOP;
     apex_json.close_array;
  END p_wms_write_context_json;

  PROCEDURE p_wms_login(
     pPayloadJson   IN CLOB,
     pHttpStatus    OUT NUMBER
  ) IS
     v_company_id   NUMBER;
     v_empresa_id   NUMBER;
     v_ruc          VARCHAR2(30);
     v_user         VARCHAR2(255);
     v_pass         VARCHAR2(255);
     v_iduser       NUMBER := 0;
     v_nombreuser   VARCHAR2(255);
     v_idpersonal   NUMBER := 0;
     v_nivel        NUMBER := 3;
     v_flag_docmov  NUMBER := 0;
     v_estado_usr   NUMBER := 0;
     v_fechaini     DATE;
     v_fechafin     DATE;
     cPswDb         VARCHAR2(255);
     v_pwd_clear    VARCHAR2(255);
     v_bvalid       BOOLEAN := FALSE;
     v_token        VARCHAR2(128);
     v_expiry       DATE;
     v_log          VARCHAR2(4000);
  BEGIN
     IF pPayloadJson IS NULL OR DBMS_LOB.GETLENGTH(pPayloadJson) = 0 THEN
       pHttpStatus := 400;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INVALID_PAYLOAD');
       apex_json.write('message', 'El cuerpo JSON es obligatorio.');
       apex_json.close_object;
       RETURN;
     END IF;

     apex_json.parse(pPayloadJson);
     v_company_id := apex_json.get_number('companyId');
     v_empresa_id := apex_json.get_number('empresaId');
     v_ruc        := TRIM(apex_json.get_varchar2('ruc'));
     v_user       := TRIM(NVL(apex_json.get_varchar2('username'), apex_json.get_varchar2('pUser')));
     v_pass       := NVL(apex_json.get_varchar2('password'), apex_json.get_varchar2('pPass'));

     v_log := 'companyId=' || NVL(TO_CHAR(v_company_id), 'NULL') ||
              '|empresaId=' || NVL(TO_CHAR(v_empresa_id), 'NULL') ||
              '|ruc=' || NVL(v_ruc, 'NULL') ||
              '|username=' || NVL(v_user, 'NULL');
     lib.p_log_transac(NVL(v_company_id, 0), NVL(v_empresa_id, 0), 'PACK_APIREST_ERPYCLOUD.p_wms_login', SUBSTR(v_log, 1, 500), 'USUARIOS_WEB_TOKEN');

     IF v_user IS NULL OR v_pass IS NULL OR (v_ruc IS NULL AND (v_company_id IS NULL OR v_empresa_id IS NULL)) THEN
       pHttpStatus := 400;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INVALID_PAYLOAD');
       apex_json.write('message', 'Debe enviar (companyId y empresaId, o ruc), username y password.');
       apex_json.close_object;
       RETURN;
     END IF;

     BEGIN
       IF v_ruc IS NOT NULL THEN
         SELECT e.idcompany, e.idempresa
           INTO v_company_id, v_empresa_id
           FROM empresas e
          WHERE e.ruc = v_ruc
            AND e.estado = 1
            AND ROWNUM = 1;
       ELSE
         SELECT e.idcompany, e.idempresa
           INTO v_company_id, v_empresa_id
           FROM empresas e
          WHERE e.idcompany = v_company_id
            AND e.idempresa = v_empresa_id
            AND e.estado = 1
            AND ROWNUM = 1;
       END IF;
     EXCEPTION
       WHEN NO_DATA_FOUND THEN
         pHttpStatus := 404;
         apex_json.open_object;
         apex_json.write('status', 0);
         apex_json.write('code', 'COMPANY_NOT_FOUND');
         apex_json.write('message', 'La empresa indicada no existe o esta inactiva.');
         apex_json.close_object;
         RETURN;
     END;

     BEGIN
       SELECT u.iduser,
              u.psw_sys,
              NVL(u.nombreuser, u.username),
              NVL(u.idpersonal, 0),
              NVL(u.nivel, 3),
              NVL(u.flag_docmovalma, 0),
              NVL(u.estado, 0),
              u.fechaini,
              u.fechafin
         INTO v_iduser, cPswDb, v_nombreuser, v_idpersonal, v_nivel, v_flag_docmov, v_estado_usr, v_fechaini, v_fechafin
         FROM usuarios u
        WHERE u.idcompany = v_company_id
          AND UPPER(u.username) = UPPER(v_user)
          AND (
                u.idempresa = v_empresa_id
                OR EXISTS (
                     SELECT 1
                       FROM user_empresa ue
                      WHERE ue.idcompany = v_company_id
                        AND ue.idempresa = v_empresa_id
                        AND ue.iduser = u.iduser
                        AND ue.estado = 1
                   )
              )
          AND ROWNUM = 1;
     EXCEPTION
       WHEN NO_DATA_FOUND THEN
         v_iduser := 0;
     END;

     IF v_iduser = 0 THEN
       pHttpStatus := 401;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INVALID_CREDENTIALS');
       apex_json.write('message', 'Usuario o contrasena incorrectos.');
       apex_json.close_object;
       RETURN;
     END IF;

     IF v_estado_usr <> 1 THEN
       pHttpStatus := 403;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'USER_INACTIVE');
       apex_json.write('message', 'El usuario se encuentra inactivo o bloqueado.');
       apex_json.close_object;
       RETURN;
     END IF;

     IF (v_fechaini IS NOT NULL AND v_fechaini > SYSDATE)
        OR (v_fechafin IS NOT NULL AND v_fechafin < SYSDATE) THEN
       pHttpStatus := 403;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'USER_EXPIRED');
       apex_json.write('message', 'La vigencia del usuario ha expirado.');
       apex_json.close_object;
       RETURN;
     END IF;

     IF lib.p_login_user_APEX(v_company_id, 0, v_user, v_pass, v_pwd_clear) = 1 THEN
       v_bvalid := TRUE;
     ELSE
       BEGIN
         v_pwd_clear := lib.f_dencrypt(cPswDb);
         IF UPPER(TRIM(v_pwd_clear)) = UPPER(TRIM(v_pass)) THEN
           v_bvalid := TRUE;
         END IF;
       EXCEPTION
         WHEN OTHERS THEN
           IF cPswDb = v_pass THEN
             v_bvalid := TRUE;
           END IF;
       END;
     END IF;

     IF NOT v_bvalid THEN
       pHttpStatus := 401;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INVALID_CREDENTIALS');
       apex_json.write('message', 'Usuario o contrasena incorrectos.');
       apex_json.close_object;
       RETURN;
     END IF;

     v_token  := LOWER(RAWTOHEX(SYS_GUID()) || RAWTOHEX(SYS_GUID()));
     v_expiry := SYSDATE + 1;

     INSERT INTO usuarios_web_token (idcompany, idempresa, usu_id, token, expirydate, tipo)
     VALUES (v_company_id, v_empresa_id, v_iduser, v_token, v_expiry, 'W');
     COMMIT;

     pHttpStatus := 200;
     apex_json.open_object;
     apex_json.write('status', 1);
     apex_json.write('code', 'OK');
     apex_json.write('message', 'Inicio de sesion WMS exitoso.');
     apex_json.write('token', v_token);
     apex_json.write('token_type', 'Bearer');
     apex_json.write('expires_in_seconds', 86400);
     apex_json.write('expires_at', TO_CHAR(v_expiry, 'YYYY-MM-DD"T"HH24:MI:SS'));
     p_wms_write_context_json(v_company_id, v_empresa_id, v_iduser, v_user, v_nombreuser, v_idpersonal, v_nivel, v_flag_docmov);
     apex_json.close_object;
  EXCEPTION
     WHEN OTHERS THEN
       ROLLBACK;
       lib.p_logerror(NVL(v_company_id, 0), NVL(v_empresa_id, 0), 'PACK_APIREST_ERPYCLOUD.p_wms_login', SUBSTR(v_log, 1, 500), 'USUARIOS_WEB_TOKEN', SQLERRM, NVL(v_user, 'API'));
       pHttpStatus := 500;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INTERNAL_ERROR');
       apex_json.write('message', 'Error interno en login WMS: ' || SQLERRM);
       apex_json.close_object;
  END p_wms_login;

  PROCEDURE p_wms_contexto(
     pAuthorization IN VARCHAR2,
     pCompanyId     IN NUMBER DEFAULT NULL,
     pEmpresaId     IN NUMBER DEFAULT NULL,
     pSucuId        IN NUMBER DEFAULT NULL,
     pAlmaId        IN NUMBER DEFAULT NULL,
     pHttpStatus    OUT NUMBER
  ) IS
     v_company_id   NUMBER;
     v_empresa_id   NUMBER;
     v_iduser       NUMBER;
     v_username     VARCHAR2(255);
     v_nombreuser   VARCHAR2(255);
     v_idpersonal   NUMBER;
     v_nivel        NUMBER;
     v_flag_docmov  NUMBER;
     v_expiry       DATE;
     v_token_clean  VARCHAR2(1000);
     v_err_code     VARCHAR2(50);
     v_err_msg      VARCHAR2(500);
     v_cnt          NUMBER := 0;
     v_eff_empresa  NUMBER;
  BEGIN
     IF NOT f_wms_validate_token(
       pAuthorization  => pAuthorization,
       pCompanyId      => v_company_id,
       pEmpresaId      => v_empresa_id,
       pIdUser         => v_iduser,
       pUsername       => v_username,
       pNombreUser     => v_nombreuser,
       pIdPersonal     => v_idpersonal,
       pNivel          => v_nivel,
       pFlagDocMovAlma => v_flag_docmov,
       pExpiryDate     => v_expiry,
       pTokenClean     => v_token_clean,
       pErrCode        => v_err_code,
       pErrMsg         => v_err_msg,
       pHttpStatus     => pHttpStatus
     ) THEN
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', v_err_code);
       apex_json.write('message', v_err_msg);
       apex_json.close_object;
       RETURN;
     END IF;

     IF pCompanyId IS NOT NULL AND pCompanyId <> v_company_id THEN
       pHttpStatus := 403;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'FORBIDDEN_CONTEXT');
       apex_json.write('message', 'No tienes permiso para acceder a la compania solicitada.');
       apex_json.close_object;
       RETURN;
     END IF;

     v_eff_empresa := NVL(pEmpresaId, v_empresa_id);

     IF pEmpresaId IS NOT NULL THEN
       SELECT COUNT(1)
         INTO v_cnt
         FROM empresas emp
        WHERE emp.idcompany = v_company_id
          AND emp.idempresa = pEmpresaId
          AND emp.estado = 1
          AND (
                emp.idempresa = v_empresa_id
                OR EXISTS (
                     SELECT 1
                       FROM user_empresa ue
                      WHERE ue.idcompany = emp.idcompany
                        AND ue.idempresa = emp.idempresa
                        AND ue.iduser = v_iduser
                        AND ue.estado = 1
                   )
              );
       IF v_cnt = 0 THEN
         pHttpStatus := 403;
         apex_json.open_object;
         apex_json.write('status', 0);
         apex_json.write('code', 'FORBIDDEN_CONTEXT');
         apex_json.write('message', 'No tienes permiso para acceder a la empresa solicitada.');
         apex_json.close_object;
         RETURN;
       END IF;
     END IF;

     IF pSucuId IS NOT NULL THEN
       SELECT COUNT(1)
         INTO v_cnt
         FROM user_sucu us
         JOIN sucursal s
           ON s.idsucu = us.idsucu
          AND s.idempresa = us.idempresa
          AND s.idcompany = us.idcompany
        WHERE us.idcompany = v_company_id
          AND us.idempresa = v_eff_empresa
          AND us.idsucu = pSucuId
          AND us.iduser = v_iduser
          AND us.estado = 1
          AND s.estado = 1;
       IF v_cnt = 0 THEN
         pHttpStatus := 403;
         apex_json.open_object;
         apex_json.write('status', 0);
         apex_json.write('code', 'FORBIDDEN_CONTEXT');
         apex_json.write('message', 'No tienes permiso para operar en la sucursal solicitada.');
         apex_json.close_object;
         RETURN;
       END IF;
     END IF;

     IF pAlmaId IS NOT NULL THEN
       SELECT COUNT(1)
         INTO v_cnt
         FROM alma_suc asu
         JOIN almacen al
           ON al.idalma = asu.idalma
          AND al.idempresa = asu.idempresa
          AND al.idcompany = asu.idcompany
         JOIN user_sucu us
           ON us.idsucu = asu.idsucu
          AND us.idempresa = asu.idempresa
          AND us.idcompany = asu.idcompany
        WHERE asu.idcompany = v_company_id
          AND asu.idempresa = v_eff_empresa
          AND asu.idalma = pAlmaId
          AND (pSucuId IS NULL OR asu.idsucu = pSucuId)
          AND us.iduser = v_iduser
          AND asu.estado = 1
          AND al.estado = 1
          AND us.estado = 1;
       IF v_cnt = 0 THEN
         pHttpStatus := 403;
         apex_json.open_object;
         apex_json.write('status', 0);
         apex_json.write('code', 'FORBIDDEN_CONTEXT');
         apex_json.write('message', 'No tienes permiso para operar en el almacen solicitado.');
         apex_json.close_object;
         RETURN;
       END IF;
     END IF;

     pHttpStatus := 200;
     apex_json.open_object;
     apex_json.write('status', 1);
     apex_json.write('code', 'OK');
     apex_json.write('message', 'Contexto WMS validado.');
     apex_json.write('expires_at', TO_CHAR(v_expiry, 'YYYY-MM-DD"T"HH24:MI:SS'));
     p_wms_write_context_json(v_company_id, v_eff_empresa, v_iduser, v_username, v_nombreuser, v_idpersonal, v_nivel, v_flag_docmov);
     apex_json.close_object;
  EXCEPTION
     WHEN OTHERS THEN
       pHttpStatus := 500;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INTERNAL_ERROR');
       apex_json.write('message', 'Error consultando contexto WMS: ' || SQLERRM);
       apex_json.close_object;
  END p_wms_contexto;

  PROCEDURE p_wms_refresh(
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  ) IS
     v_company_id   NUMBER;
     v_empresa_id   NUMBER;
     v_iduser       NUMBER;
     v_username     VARCHAR2(255);
     v_nombreuser   VARCHAR2(255);
     v_idpersonal   NUMBER;
     v_nivel        NUMBER;
     v_flag_docmov  NUMBER;
     v_expiry       DATE;
     v_token_clean  VARCHAR2(1000);
     v_err_code     VARCHAR2(50);
     v_err_msg      VARCHAR2(500);
     v_new_token    VARCHAR2(128);
     v_new_expiry   DATE;
  BEGIN
     IF NOT f_wms_validate_token(
       pAuthorization  => pAuthorization,
       pCompanyId      => v_company_id,
       pEmpresaId      => v_empresa_id,
       pIdUser         => v_iduser,
       pUsername       => v_username,
       pNombreUser     => v_nombreuser,
       pIdPersonal     => v_idpersonal,
       pNivel          => v_nivel,
       pFlagDocMovAlma => v_flag_docmov,
       pExpiryDate     => v_expiry,
       pTokenClean     => v_token_clean,
       pErrCode        => v_err_code,
       pErrMsg         => v_err_msg,
       pHttpStatus     => pHttpStatus
     ) THEN
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', v_err_code);
       apex_json.write('message', v_err_msg);
       apex_json.close_object;
       RETURN;
     END IF;

     v_new_token  := LOWER(RAWTOHEX(SYS_GUID()) || RAWTOHEX(SYS_GUID()));
     v_new_expiry := SYSDATE + 1;

     DELETE FROM usuarios_web_token WHERE token = v_token_clean;
     INSERT INTO usuarios_web_token (idcompany, idempresa, usu_id, token, expirydate, tipo)
     VALUES (v_company_id, v_empresa_id, v_iduser, v_new_token, v_new_expiry, 'W');
     COMMIT;

     pHttpStatus := 200;
     apex_json.open_object;
     apex_json.write('status', 1);
     apex_json.write('code', 'OK');
     apex_json.write('message', 'Sesion renovada por 24 horas.');
     apex_json.write('token', v_new_token);
     apex_json.write('token_type', 'Bearer');
     apex_json.write('expires_in_seconds', 86400);
     apex_json.write('expires_at', TO_CHAR(v_new_expiry, 'YYYY-MM-DD"T"HH24:MI:SS'));
     apex_json.close_object;
  EXCEPTION
     WHEN OTHERS THEN
       ROLLBACK;
       pHttpStatus := 500;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INTERNAL_ERROR');
       apex_json.write('message', 'Error renovando sesion WMS: ' || SQLERRM);
       apex_json.close_object;
  END p_wms_refresh;

  PROCEDURE p_wms_logout(
     pAuthorization IN VARCHAR2,
     pHttpStatus    OUT NUMBER
  ) IS
     v_token_clean VARCHAR2(1000);
     v_deleted     NUMBER := 0;
  BEGIN
     IF pAuthorization IS NULL OR LENGTH(TRIM(pAuthorization)) = 0 THEN
       pHttpStatus := 401;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'UNAUTHORIZED');
       apex_json.write('message', 'Cabecera Authorization requerida.');
       apex_json.close_object;
       RETURN;
     END IF;

     IF UPPER(SUBSTR(TRIM(pAuthorization), 1, 7)) = 'BEARER ' THEN
       v_token_clean := TRIM(SUBSTR(TRIM(pAuthorization), 8));
     ELSE
       v_token_clean := TRIM(pAuthorization);
     END IF;

     DELETE FROM usuarios_web_token WHERE token = v_token_clean;
     v_deleted := SQL%ROWCOUNT;
     COMMIT;

     IF v_deleted = 0 THEN
       pHttpStatus := 401;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'SESSION_EXPIRED');
       apex_json.write('message', 'La sesion ya no existe o fue revocada previamente.');
       apex_json.close_object;
       RETURN;
     END IF;

     pHttpStatus := 200;
     apex_json.open_object;
     apex_json.write('status', 1);
     apex_json.write('code', 'OK');
     apex_json.write('message', 'Sesion cerrada correctamente.');
     apex_json.close_object;
  EXCEPTION
     WHEN OTHERS THEN
       ROLLBACK;
       pHttpStatus := 500;
       apex_json.open_object;
       apex_json.write('status', 0);
       apex_json.write('code', 'INTERNAL_ERROR');
       apex_json.write('message', 'Error cerrando sesion WMS: ' || SQLERRM);
       apex_json.close_object;
  END p_wms_logout;

END PACK_APIREST_ERPYCLOUD;
/
