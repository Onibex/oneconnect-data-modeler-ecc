[English](../../../en/04-reference/06-object-list/zonibex-oneconnect.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_ONECONNECT`

Los objetos de desarrollo del paquete que usa el OneConnect Data Modeler, agrupados por tipo: 297 de los 378 objetos del paquete y 17 de sus 22 módulos de función. Los objetos que el Data Modeler no usa siguen en el repositorio y no figuran en la lista. *Descripción en SAP* es el texto breve que tiene el sistema; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Transacciones](#tran) | 18 |
| [Programas](#prog) | 38 |
| [Clases](#clas) | 15 |
| [Interfaces](#intf) | 2 |
| [Grupos de funciones](#fugr) | 8 |
| [Tablas y estructuras](#tabl) | 50 |
| [Tipos de tabla](#ttyp) | 20 |
| [Elementos de datos](#dtel) | 85 |
| [Dominios](#doma) | 22 |
| [Ayudas de búsqueda](#shlp) | 7 |
| [Clases de mensajes](#msag) | 1 |
| [Objetos de rango de números](#nrob) | 2 |
| [Objetos de mantenimiento de tablas](#tobj) | 19 |
| [Clusters de vistas](#vcls) | 1 |
| [Objetos de documentos de modificación](#chdo) | 1 |
| [Tipos de objeto BOR](#sobj) | 3 |
| [Implementaciones de ampliación](#enho) | 2 |
| [Ampliaciones compuestas](#enhc) | 1 |
| [Implementaciones de BAdI clásicas](#sxci) | 2 |

<a id="tran"></a>

## Transacciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_A_TABLE` | ONECONNECT Send A Tables | programa ZONPG_ONECONNECT_A_TABLES | Carga un archivo con registros de tablas de condiciones de precios y los envía a OneConnect. |
| `ZONT_BATCH_ENTITY` | Send Entity in Batch | programa ZONPG_OC_ANY_UI | Selecciona una entidad y sus datos y los envía a OneConnect como un trabajo en segundo plano. |
| `ZONT_BILL_BATCH` | Send Billing documents | programa ZONPG_BILLING_WORKER | Envía a OneConnect las facturas seleccionadas por número o fecha. |
| `ZONT_DELETE` | Delete all entities | programa ZONPG_ONECONNECT_DELALL | Elimina las entidades definidas en OneConnect, opcionalmente junto con sus tablas generadas. |
| `ZONT_ENTITY_ANY` | Send Entity by Any | programa ZONPG_OC_ANY_ENTITY | Envía una entidad en batch: calcula las claves raíz y lanza un job por tabla. |
| `ZONT_INTCUST` | Internal Customization | /*SM34 VCLDIR-VCLNAME=ZONT_INTCUST;SHOW=X; | Mantiene la configuración interna de OneConnect. |
| `ZONT_JOURNAL` | Send Journal Entity | programa ZONPG_JOURNAL_ENTRY_WORKER | Envía a OneConnect los documentos contables seleccionados por sociedad, ejercicio, número o fecha. |
| `ZONT_OC_CONVERT` | Convert Columns to new Table | programa ZONPG_CONVERT_COLUMNS | Traslada las definiciones de columnas de las entidades existentes a la tabla de columnas más reciente. |
| `ZONT_OC_DELMEM` | Delete memory areas | programa ZONPG_ONECONNECT_DELETE_MEM | Limpia los registros de envíos por lotes y las áreas de memoria que usaron. |
| `ZONT_OC_LOG` | Visualiar Log One Connect | programa ZONRE_OC_DISPLAY_LOG | Abre el log de procesamiento de OneConnect. |
| `ZONT_OC_PARAM` | Parameter table | /*SM30 UPDATE=X;VIEWNAME=ZONTA_OC_PARAM; | Mantiene la tabla de parámetros de OneConnect. |
| `ZONT_OC_SYNCH_META` | Synch Metadata | programa ZONRE_OC_SYNCH_METADATA | Descarga, previsualiza o envía los metadatos del modelo de datos de OneConnect. |
| `ZONT_ONECM` | One Connect Main transaction | programa ZONPG_ONECONNECT_CUST_EXE | Abre la pantalla principal de OneConnect para definir y mantener entidades, relaciones y variantes. |
| `ZONT_REGEN_ALL` | Regenerate all entities | programa ZONPG_REGENERATE_ALL | Regenera los objetos generados para todas las entidades definidas en OneConnect. |
| `ZONT_REORG` | Reorganization of objects | programa ZONPG_ONECONNECT_REORG | Cambia el sistema original y el responsable de una lista de objetos del repositorio. |
| `ZONT_REPRO` | OneConnect Json Reprocess | programa ZONRE_OC_FETCH_REPRO | Reprocesa mensajes JSON en OneConnect. |
| `ZONT_SALES_BATCH` | Send Sales documents | programa ZONPG_SALES_WORKER | Envía a OneConnect los documentos de ventas seleccionados por número o fecha. |
| `ZONT_VARIANT` | One Connect Main transaction | programa ZONPG_ONECONNECT_CUST_EXE | Abre la pantalla de variantes del programa principal de OneConnect. |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONECONNECT_COST_TRANSPORT` | Prog.para tipo objeto ZBUSONEMD | Subroutine pool | Programa del tipo de objeto BOR ZBUSONNECT (documento de costos de transporte). |
| `ZONECONNECT_PRICE_CONDITIONS` | Program for object type ZBUSONEPR : Price Conditions | Subroutine pool | Tipo de objeto de negocio para registros de condición de precio, identificado por el número de registro de condición. |
| `ZONIN_OC_ANY_ENTITY_F01` |  | Include | Selecciona los datos de una entidad y reparte sus tablas en jobs de fondo que las envían a OneConnect. |
| `ZONIN_OC_ANY_ENTITY_TOP` |  | Include | Parámetros de selección y datos globales para enviar una entidad tabla por tabla. |
| `ZONIN_OC_ANY_WORKER_F01` |  | Include | Lee en paquetes los registros de una tabla para las claves recibidas y los envía a OneConnect. |
| `ZONIN_OC_ANY_WORKER_TOP` |  | Include | Parámetros y datos globales del proceso que envía una tabla a OneConnect. |
| `ZONIN_OC_SYNCH_METADATA_FORMS` |  | Include | Genera los metadatos de las entidades seleccionadas y los descarga o muestra como archivo JSON. |
| `ZONIN_OC_SYNCH_METADATA_TOP` |  | Include | Pantalla de selección y datos globales de la exportación de metadatos de entidades. |
| `ZONPG_BILLING_WORKER` | Billing Entity Batch | Ejecutable | Envía a OneConnect, en paquetes, las facturas (cabecera y posiciones) seleccionadas por número o fecha. |
| `ZONPG_CONVERT_COLUMNS` | Conversión de tabla de Columnas | Ejecutable | Copia las definiciones de columnas de las entidades seleccionadas a la tabla de columnas por alias. |
| `ZONPG_JOURNAL_ENTRY_WORKER` | Billing Entity Batch | Ejecutable | Envía en paquetes los documentos contables (cabeceras, posiciones y partidas abiertas y compensadas) seleccionados por sociedad, ejercicio, número o fecha. |
| `ZONPG_OC_ANY_ENTITY` | Entity send by ANY | Ejecutable | Envía los datos de una entidad a OneConnect tabla por tabla, mediante procesos de fondo. |
| `ZONPG_OC_ANY_UI` | Send Entity in Batch | Ejecutable | Permite elegir la selección de una entidad y lanza su envío a OneConnect como job de fondo. |
| `ZONPG_OC_ANY_WORKER` | Worker program to send Entity by Any | Ejecutable | Proceso que envía a OneConnect los registros de una tabla de una entidad. |
| `ZONPG_ONECONNECT_A_TABLES` | ONECONNECT A Tables (Pricing) | Ejecutable | Carga desde un archivo una lista de tablas de precios, prepara sus columnas y envía sus registros a OneConnect. |
| `ZONPG_ONECONNECT_BATCH` | OneConnect Execution in Batch | Ejecutable | Ejecuta en segundo plano un envío a OneConnect con una selección o variante guardada y registra la ejecución. |
| `ZONPG_ONECONNECT_BATCH_F01` |  | Include | Construye las condiciones de selección a partir de una variante guardada para la ejecución en segundo plano. |
| `ZONPG_ONECONNECT_CUS_EXE_CLS` |  | Include | Gestiona eventos de grillas, arrastrar y soltar y barra de herramientas de la aplicación de mantenimiento de entidades. |
| `ZONPG_ONECONNECT_CUS_EXE_TOP` |  | Include | Declaraciones globales de la aplicación de mantenimiento de entidades. |
| `ZONPG_ONECONNECT_CUST_EXE` |  | Module pool | Aplicación principal para definir, mantener, copiar, ejecutar y transportar entidades de OneConnect, sus tablas, columnas, autorizaciones y variantes. |
| `ZONPG_ONECONNECT_CUST_EXE_F01` |  | Include | Subrutinas de la aplicación de mantenimiento de entidades: guardar, generar, copiar, borrar, importar y exportar. |
| `ZONPG_ONECONNECT_CUST_EXE_PAI` |  | Include | Procesa las acciones del usuario en las pantallas de la aplicación de mantenimiento de entidades. |
| `ZONPG_ONECONNECT_CUST_EXE_PBO` |  | Include | Prepara las pantallas y grillas de la aplicación de mantenimiento de entidades antes de mostrarlas. |
| `ZONPG_ONECONNECT_DELALL` | Deletion of Entities | Ejecutable | Elimina todas las entidades y sus objetos generados tras confirmación, registrando los cambios en una orden de transporte. |
| `ZONPG_ONECONNECT_DELETE_MEM` | Delete Memory areas for Not active jobs | Ejecutable | Limpia el registro de ejecuciones en segundo plano y libera las selecciones guardadas de jobs inactivos. |
| `ZONPG_ONECONNECT_REORG` | Reorganization of objects | Ejecutable | Actualiza el sistema original y el responsable de los objetos de repositorio listados en un archivo. |
| `ZONPG_REGENERATE_ALL` | Regenerate all Active Entities | Ejecutable | Regenera los objetos de todas las entidades activas y los registra en una orden de transporte. |
| `ZONPG_REGENERATE_ALL_F01` |  | Include | Subrutinas para regenerar los objetos de las entidades y agregarlos a una orden de transporte. |
| `ZONPG_SALES_WORKER` | Sales Entity Batch | Ejecutable | Envía a OneConnect, en paquetes, los documentos de ventas (cabecera y posiciones) seleccionados por número o fecha. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor to Check OneConnect Events | Ejecutable | Muestra en un monitor si cada evento de OneConnect tiene en SAP toda la configuración que necesita y permite agregar lo que falte. |
| `ZONRE_OC_DELETE_LOG` | DELETE LOGS | Ejecutable | Borra los logs de aplicación antiguos de OneConnect y, opcionalmente, las tablas de log de ejecución y de registros enviados, con opción de ejecución de prueba. |
| `ZONRE_OC_DISPLAY_LOG` | Reporte de Log One Connect | Ejecutable | Muestra el log de procesamiento de OneConnect, filtrado por fecha, tabla, clave, usuario, código de mensaje y resultado. |
| `ZONRE_OC_DISPLAY_LOG_CLASS` |  | Include | Gestiona las acciones de la barra de herramientas del reporte de log de OneConnect. |
| `ZONRE_OC_DISPLAY_LOG_F01` | Include ZONRE_ONI_DISPLAY_LOG_F01 | Include | Lee los registros del log de OneConnect y los prepara para mostrarlos con iconos de estado. |
| `ZONRE_OC_DISPLAY_LOG_SEL` | Include ZONRE_ONI_DISPLAY_LOG_SEL | Include | Define la pantalla de selección del reporte de log de OneConnect. |
| `ZONRE_OC_DISPLAY_LOG_TOP` | Declaración variables para Log One Connect | Include | Declara los datos compartidos del reporte de log de OneConnect. |
| `ZONRE_OC_SYNCH_METADATA` | Send Metadata to ASK | Ejecutable | Descarga, previsualiza o envía los metadatos del modelo de datos de OneConnect de los dominios y entidades seleccionados. |
| `ZRBUS2075` | Program for object type ZBUS2075 : Internal Order SUB | Subroutine pool | Define el tipo de objeto de negocio personalizado para órdenes internas, identificado por el número de orden. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZCL_IM_ONCONN_EVENT_BILL` | Imp. class for BAdI imp. ZONCONN_EVENT_BILL |  | Registra un documento de modificacion cuando se crea, anula o modifica un documento de facturacion. |
| `ZCL_IM_ONCONN_EVENT_GM` | Imp. class for BAdI imp. ZONCONN_EVENT_GM |  | Dispara un evento estandar de movimiento de mercancias al contabilizar un documento de material, para enviarlo a OneConnect. |
| `ZONCL_DYNAMIC_COMBINER` | DYNAMIC_COMBINER |  | Combina dos registros de la misma estructura, conservando en cada campo el valor no vacio. |
| `ZONCL_DYNAMIC_INTERPRETER` | One Connect Dynamic Interpreter |  | Resuelve valores dinamicos de fecha, hora y variables usados en los filtros de seleccion de OneConnect. |
| `ZONCL_FETCH_DATA` | Main class One Connect |  | Punto de entrada principal para leer los datos de una entidad, generar su JSON y enviarlo a OneConnect, incluidos los envios por evento. |
| `ZONCL_FETCH_DATA_V2` | One Connect |  | Punto de entrada de segunda generacion para leer datos de una entidad, generar su JSON y enviarlo a OneConnect, en tiempo real o por lotes. |
| `ZONCL_JSON_SAVE_LOG` | Save json in log SAP |  | Lee los parametros de registro que controlan si los mensajes JSON de OneConnect se guardan en el log de SAP. |
| `ZONCL_OC_ANY_HANDLER` | KDOC Handler for One Connect |  | Envia entidades de OneConnect definidas sobre cualquier tabla, con variantes para precios, RRHH y proceso en paralelo. |
| `ZONCL_OC_BASE_HANDLER` | Base Class for One Connect procedure |  | Logica base comun de los handlers de datos de OneConnect: filtros, variantes, metadatos, generacion del JSON y envio al destino. |
| `ZONCL_OC_CUSTOMIZING` | Customizing objects for One Connect |  | Da soporte a las pantallas de customizing de entidades: tablas de union, opciones de filtro, alias de campos y exportacion de metadatos a JSON o Excel. |
| `ZONCL_OC_KDOC_HANDLER` | KDOC Handler for One Connect |  | Handler que genera y envia los datos de una entidad a OneConnect en modo documento (KDOC). |
| `ZONCL_OC_TABLE_HANDLER` | KDOC Handler for One Connect |  | Handler que genera y envia los datos de una entidad a OneConnect en modo tabla. |
| `ZONCL_QUEUE_MANAGER` | Event Queue Manager |  | Recibe eventos de negocio y dispara el envio automatico de la entidad correspondiente a OneConnect. |
| `ZONCL_SAMPLE_CODE` | One Connect Sample Code |  | Implementacion de ejemplo que muestra como enviar datos propios a OneConnect desde codigo propio. |
| `ZONCL_UI2_CL_JSON` | JSON converter |  | Convierte datos ABAP a texto JSON y viceversa. Código de terceros (abap-to-json) - ver [THIRD-PARTY-NOTICES](../../../../THIRD-PARTY-NOTICES.md). |

<a id="intf"></a>

## Interfaces

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONIF_CODE` | One Connect |  | Contrato que implementa el codigo propio para enviar sus datos a OneConnect y construir sus condiciones de seleccion. |
| `ZONIF_OC_DATA_HANDLER` | Interface for One Connect |  | Contrato comun de los handlers de datos de OneConnect para fijar su contexto, leer datos, enviarlos y borrarlos. |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZFG_OC_OTY_STR` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento de las definiciones de estructura de cada tipo de objeto de OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZFG_OC_OTY_STR` | Upper-level extended table maintenance | módulo de función | Proceso de nivel superior del mantenimiento generado de las definiciones de estructura de cada tipo de objeto de OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZFG_OC_OTY_STR` | Lower-level extended table maintenance | módulo de función | Proceso de nivel inferior del mantenimiento generado de las definiciones de estructura de cada tipo de objeto de OneConnect. |
| `ZONFG_DOMAINS` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento de las clasificaciones de productos de datos. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DOMAINS` | Extended Table Maintenance: Upper Level | módulo de función | Proceso de nivel superior del mantenimiento generado de las clasificaciones de productos de datos. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DOMAINS` | Lower-level extended table maintenance | módulo de función | Proceso de nivel inferior del mantenimiento generado de las clasificaciones de productos de datos. |
| `ZONFG_OC_FETCH` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento de la configuración de registros de extracción usada por OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_OC_FETCH` | Upper-level extended table maintenance | módulo de función | Proceso de nivel superior del mantenimiento generado de la configuración de registros de extracción usada por OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_OC_FETCH` | Lower-level extended table maintenance | módulo de función | Proceso de nivel inferior del mantenimiento generado de la configuración de registros de extracción usada por OneConnect. |
| `ZONFG_OC_FUNCTIONS` | Function Group for One Connect | 3 módulos de función, 1 RFC | Agrupa funciones generales de OneConnect para enviar el documento de un registro de mensaje de salida y condiciones de precio. |
| &nbsp;&nbsp;&#8627; `ZONFM_BUS2032_FROM_LIKP` | Send Bus2032 from LIKP | módulo de función | Lanza el evento CHANGED de los pedidos de venta vinculados a una entrega. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_EVENTSEND` | Envía JSON One Connect | módulo de función | Envía a OneConnect los datos del documento de un registro de mensaje de salida. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_PRICE_EVENT` | PRICE CONDITION REAL TIME | módulo de función, RFC | Envía a OneConnect un registro de condición de precio con sus datos de cabecera y posición. |
| `ZONFG_ONE_CONNECT_BATCH` | One Connect Batch Process | 3 módulos de función, 2 RFC | Agrupa las funciones que envían datos a OneConnect en segundo plano o en respuesta a eventos de negocio. |
| &nbsp;&nbsp;&#8627; `ZONFM_COND_PRICE` | Send price condition records (event receiver) to OneConnect | módulo de función, RFC | Envía a OneConnect las tablas de condiciones de precio afectadas cuando se crea o cambia una condición de precio. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_BATCH` | One Connec batch process | módulo de función | Envía a OneConnect como proceso en segundo plano los datos seleccionados de una entidad de negocio o tabla. |
| &nbsp;&nbsp;&#8627; `ZONFM_QUEUE_MANAGER` | Send business object events (event receiver) to OneConnect | módulo de función, RFC | Reacciona a eventos de objetos de negocio de SAP y envía a OneConnect el objeto creado, modificado o eliminado. |
| `ZONFG_ONE_CONNECT_HCM` | One Connect HCM | 2 módulos de función | Agrupa las funciones que envían a OneConnect datos de personal y de organización de SAP HCM. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_HCM` | OneConnect HCM | módulo de función | Envía a OneConnect los registros modificados de infotipos de personal de HCM. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_ORG` | OneConnect HCM | módulo de función | Envía a OneConnect los registros modificados de gestión organizacional de HCM. |
| `ZONFG_ONE_CONNECT_OPENCURS` | OneConnect OPEn Cursor | 3 módulos de función, 2 RFC | Agrupa las funciones que envían paquetes de datos a OneConnect mediante una conexión dedicada. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_CURSOR_UPDAT` | OneConnect open cursor in separate task | módulo de función | Envía a OneConnect un paquete de datos preparado cuando termina la actualización en curso. |
| `ZONFG_ONECONNECT` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento de las tablas principales de configuración de OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_ONECONNECT` | Upper-level extended table maintenance | módulo de función | Proceso de nivel superior del mantenimiento generado de las tablas principales de configuración de OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_ONECONNECT` | Lower-level extended table maintenance | módulo de función | Proceso de nivel inferior del mantenimiento generado de las tablas principales de configuración de OneConnect. |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONST_AUTH_ALV` | Structure for Authorizations in ALV | Estructura | Relaciona un campo de autorización con su valor para mostrarlo en una cuadrícula. |
| `ZONST_COLUMNS_ALV` | Structure for Columns in ALV | Estructura | Describe los campos de una tabla de una entidad: alias e indicadores de clave, selección y descripción. |
| `ZONST_COLUMNS_ALV_EXT` | Structure for Columns in ALV | Estructura | Amplía la descripción de columnas con la posición del campo y los estilos de celda de la cuadrícula. |
| `ZONST_CRHD` | Structure for key of CL_PP_WORK_CENTER_EVENT | Estructura | Identifica un centro de trabajo por su ID y tipo de objeto. |
| `ZONST_FIELD50` | Structure Field 50 char | Estructura | Contiene un único valor de campo de 50 caracteres. |
| `ZONST_LOG_OTEL` | Structure - Log OTEL | Estructura | Mensaje de log estructurado con secciones de servicio, detalle, contexto y metadatos. |
| `ZONST_LOG_OTEL_CONTEXT` | Structure - Log OTEL - Segment Context | Estructura | Sección de contexto del log: identificadores de traza, tramo, usuario y solicitud, con IDs de correlación. |
| `ZONST_LOG_OTEL_CORR` | Correlation IDs | Estructura | Contiene un identificador de correlación de un mensaje de log. |
| `ZONST_LOG_OTEL_DETAILS` | Structure - Log OTEL - Segment Details | Estructura | Sección de detalle del log: consulta, base de datos, duración, número de filas, código de error y pila. |
| `ZONST_LOG_OTEL_METADATA` | Structure - Log OTEL - Segment Metadata | Estructura | Sección de metadatos del log: entorno, región, clave personalizada, código de error, posible causa y solución. |
| `ZONST_LOG_OTEL_SERVICE` | Structure - Log OTEL - Segment Service | Estructura | Sección de servicio del log: nombre, instancia y versión del servicio que reporta. |
| `ZONST_MKPF` | Structure for key of CL_MMIM_MATDOC_EVENT | Estructura | Identifica un documento de material por su número y año. |
| `ZONST_OC_BTE` | BTE structure | Estructura | Describe cómo se envía un evento de proceso de negocio a OneConnect: dominio, entidad, destino y opciones. |
| `ZONST_OC_DATE` | Date from/to | Estructura | Contiene una fecha inicial y una fecha final. |
| `ZONST_OC_EVENTID` | Structure for Eventid | Estructura | Describe un identificador de evento: objeto de documento de modificación, ID de evento y hasta cinco etiquetas. |
| `ZONST_OC_FETCH` | for output alv send again json | Estructura | Describe un registro guardado que se puede reenviar, con estado, evento, usuario, mensaje y JSON. |
| `ZONST_OC_LOG_EXT` | Log extension fields | Estructura | Entrada de log de un envío: proceso, objeto, tabla, clave, mensaje y destino. |
| `ZONST_OC_LOG_EXT_ALV` | Estructura de Log para ALV | Estructura | Entrada de log para mostrar en cuadrícula, con fecha, hora, usuario, proceso y mensaje. |
| `ZONST_OC_LOG_EXTU` | Log extension fields | Estructura | Entrada de log de un envío con comentario libre: proceso, objeto, tabla, clave y destino. |
| `ZONST_OC_RSPARAMS` | Parámetro o rango de selección de OneConnect | Estructura | Contiene el valor de un parámetro o rango de selección: tabla, nombre, tipo, signo, opción, valor inferior y superior. |
| `ZONST_OC_VAR` | One Connect variant structure | Estructura | Contiene un tipo de variable de variante con su descripción, signo y opción. |
| `ZONST_OC_VARIANT` | Structure to show variant information | Estructura | Muestra información de una variante: campo, tipo de variable, opción, texto, nombre e indicador. |
| `ZONST_TABLES_ALV` | Structure to show table data in ALV | Estructura | Muestra en una cuadrícula las tablas de una entidad: alias, descripción, campos de unión, tipo de unión y secuencia. |
| `ZONST_WTABLE` | Structure for where | Estructura | Relaciona un nombre de tabla con una línea de condición de selección. |
| `ZONTA_DATAPRODC` | Data Product Classification | Tabla, clase de entrega A | Clasifica los data products por prefijo de proceso, módulo, submódulo, solución y línea de negocio. |
| `ZONTA_DOMAINS` | Valores de Dominio | Tabla, clase de entrega A | Define los dominios que agrupan las entidades de OneConnect, con descripción por idioma. |
| `ZONTA_OBJ_OC` | Object Customizing for One Connect. | Tabla, clase de entrega A | Define cada entidad de OneConnect: dominio, proceso de negocio, tipo, evento, etiquetas y número de registros. |
| `ZONTA_OC_ANYALIA` | Alias for Any Tables | Tabla, clase de entrega A | Asigna un alias a una tabla usada por cualquier entidad. |
| `ZONTA_OC_AUTH` | Authorization object per Entity | Tabla, clase de entrega A | Define el objeto de autorización y los valores de campo que se verifican para una entidad. |
| `ZONTA_OC_BATCH` | Batch information to create jobs for One Connect | Tabla, clase de entrega A | Registra los jobs en segundo plano creados para enviar una entidad por lotes, con su estado. |
| `ZONTA_OC_COL_ALL` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Define los campos de las tablas de una entidad por ID de columna, con alias e indicadores de clave. |
| `ZONTA_OC_COLUMNS` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Define los campos seleccionados por tabla en una entidad, con indicadores de clave, selección y descripción. |
| `ZONTA_OC_CONV` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Define la conversión de valores de campos de una columna de una entidad. |
| `ZONTA_OC_DDIC` | Tabla de variables de variantes (específico mandante) | Tabla, clase de entrega A | Lista los objetos del diccionario de datos que componen una entidad. |
| `ZONTA_OC_ENDP` | Valores de Dominio | Tabla, clase de entrega A | Define los destinos a los que se envía una entidad, con medio y tipo de transmisión. |
| `ZONTA_OC_EVENTS` | Events for One Connect | Tabla, clase de entrega A | Lista los objetos de documento de modificación y tipos de objeto de negocio disponibles como eventos, con descripción. |
| `ZONTA_OC_EXLOG` | Execution Logs from One Connect App | Tabla, clase de entrega A | Registra cada ejecución de envío: dominio, entidad, tamaño, solicitudes, modo, duración, fecha, hora y usuario. |
| `ZONTA_OC_FETCH_R` | Fetch Records for One Connect | Tabla, clase de entrega A | Guarda la cabecera de cada registro conservado para reenvío: dominio, entidad, evento, estado, usuario y fechas. |
| `ZONTA_OC_FETCHRP` | Items for Json | Tabla, clase de entrega A | Guarda el contenido JSON y el estado de cada registro guardado disponible para reenvío. |
| `ZONTA_OC_FILTERS` | Tabla de variables de variantes (específico mandante) | Tabla, clase de entrega A | Guarda las condiciones de selección por variante, tabla y campo de una entidad. |
| `ZONTA_OC_FRANGES` | Filters in ranges form for One Connect | Tabla, clase de entrega A | Guarda los rangos de selección (signo, opción, valor inferior y superior) por variante, tabla y campo de una entidad. |
| `ZONTA_OC_OTY_STR` | Structure definition to Object Type for One Connect | Tabla, clase de entrega A | Asigna a cada tipo de objeto de negocio la estructura que se lee y sus opciones. |
| `ZONTA_OC_PARAM` | Configuración de Parámetros para One Connect | Tabla, clase de entrega A | Guarda parámetros generales de OneConnect como nombre, tipo, signo, opción y valores. |
| `ZONTA_OC_RESERV` | Reserved words | Tabla, clase de entrega A | Lista las palabras reservadas que no se pueden usar como nombres. |
| `ZONTA_OC_VAR_IT` | One Connect variant table | Tabla, clase de entrega A | Guarda los valores de rango enteros de una posición de variante. |
| `ZONTA_OC_VARDYN` | Dynamic Values for Dates One Connect | Tabla, clase de entrega A | Define valores dinámicos de fecha para variantes, con descripción, ventana e indicador de opción. |
| `ZONTA_OC_VARIANT` | One Connect variant table | Tabla, clase de entrega A | Guarda las variantes de una entidad: tipo de variable, valor dinámico y desplazamientos por campo. |
| `ZONTA_RELATIONS` | Valores de Dominio | Tabla, clase de entrega C | Define cómo se unen las tablas de una entidad: campos, tipo de unión, secuencia y nivel. |
| `ZONTCONNECTBATCH` | INDX-Like Database Table | Tabla, clase de entrega A | Tabla de clúster que conserva condiciones de selección para los envíos por lotes. |
| `ZONTRSDSWHERE` | Línea de condición WHERE de OneConnect | Estructura | Contiene una línea de una condición de selección dinámica. |

<a id="ttyp"></a>

## Tipos de tabla

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_OC_TRSDSSELOPT` | Select options for One Connect | tipo de línea RSDSSELOPT | Lista de rangos de selección (signo, opción, valores inferior y superior). |
| `ZONTT_COL_ALL` | Columns Table type | tipo de línea ZONTA_OC_COL_ALL | Lista de todas las columnas disponibles de una entidad. |
| `ZONTT_COLUMNS` | Columns Table type | tipo de línea ZONTA_OC_COLUMNS | Lista de columnas configuradas para una entidad. |
| `ZONTT_COLUMNS_ALV_EXT` | Table type for ALV | tipo de línea ZONST_COLUMNS_ALV_EXT | Lista de columnas mostradas en la grilla ALV de customizing. |
| `ZONTT_DD03P` | Table type dd03p  for One Connect | tipo de línea DD03P | Lista de definiciones de campos de una tabla del diccionario. |
| `ZONTT_E071` | Table type for E071 | tipo de línea E071 | Lista de objetos de órdenes de transporte. |
| `ZONTT_FILTERS` | Filters Table type | tipo de línea ZONTA_OC_FILTERS | Lista de filtros aplicados a una entidad. |
| `ZONTT_LOG_OTEL_CORR` | Correlation IDs | tipo de línea ZONST_LOG_OTEL_CORR | Lista de identificadores de correlación para rastrear registros de log. |
| `ZONTT_OC_BTE` | Table type | tipo de línea ZONST_OC_BTE | Lista de definiciones de eventos basados en eventos de transacción de negocio (BTE). |
| `ZONTT_OC_COLUMNS` | Table type - ZONTA_OC_COLUMNS | tipo de línea ZONTA_OC_COLUMNS | Lista de columnas configuradas para una entidad. |
| `ZONTT_OC_DATE` | Date table | tipo de línea ZONST_OC_DATE | Lista de valores de fecha. |
| `ZONTT_OC_DDIC` | Table type for DDIC objects | tipo de línea ZONTA_OC_DDIC | Lista de objetos del diccionario. |
| `ZONTT_OC_ENDP` | Table type | tipo de línea ZONTA_OC_ENDP | Lista de endpoints a los que se envían los datos. |
| `ZONTT_OC_LOG_EXT` | Table type | tipo de línea ZONST_OC_LOG_EXT | Lista de registros de log extendidos. |
| `ZONTT_OC_RSPARAMS_TT` | Table type for Variants | tipo de línea ZONST_OC_RSPARAMS | Lista de parámetros de selección pasados a una variante. |
| `ZONTT_OC_VAR_IT` | One Connect variant table TT | tipo de línea ZONTA_OC_VAR_IT |  |
| `ZONTT_RANGES` | Type table of ranges | tipo de línea ZONTA_OC_FRANGES | Lista de rangos de valores definidos para un filtro. |
| `ZONTT_RELATIONS` | Table type for Relations table | tipo de línea ZONTA_RELATIONS | Lista de relaciones entre las tablas de una entidad. |
| `ZONTT_WTABLE` | Table type for where | tipo de línea ZONST_WTABLE | Lista de condiciones de selección (WHERE) de la definición de un evento. |
| `ZONTTRSDSWHERE` | Where Conditions | tipo de línea ZONTRSDSWHERE | Lista de condiciones de selección (WHERE) aplicadas al extraer datos. |

<a id="dtel"></a>

## Elementos de datos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | dominio ZABAP_BOOLEAN | Indicador booleano: X significa verdadero, vacío significa falso. |
| `ZOND_STRING` | String |  | Cadena de texto de longitud libre. |
| `ZONDE_ALIAS` | Use Alias | dominio CHAR1 |  |
| `ZONDE_ALIASFLD` | Alias Campo | dominio ZONDO_ALIASFLD | Alias de un campo del modelo de datos. |
| `ZONDE_ALIASTAB` | Alias Tabla | dominio CHAR54 | Alias de una tabla del modelo de datos. |
| `ZONDE_COUNTER` | Counter. | dominio INT3 | Contador secuencial para elementos como los filtros. |
| `ZONDE_DDLNAME` | Program Name | dominio PROGNAME |  |
| `ZONDE_DE_RAW` | ID único global para objeto de Dictionary ABAP | dominio ZONDO_RAW |  |
| `ZONDE_DESCFLD` | Descripción Campo | dominio CHAR120 | Descripción de un campo. |
| `ZONDE_DESCRIPTION` | Description | dominio CHAR150 | Texto de descripción (hasta 150 caracteres). |
| `ZONDE_DESCRIPTIONS` | Description | dominio ZONDO_DESCRIPTIONS | Texto de descripción corta (hasta 60 caracteres). |
| `ZONDE_DESCTAB` | Descripción Tabla | dominio CHAR120 | Descripción de una tabla. |
| `ZONDE_DOMAIN` | Dominio | dominio CHAR50 | Nombre de un dominio. |
| `ZONDE_E2E` | E2E Solution Scenario | dominio CHAR100 | Escenario de solución de extremo a extremo de un producto de datos. |
| `ZONDE_EVENTIDACTN` | Event ID Active | dominio XFELD | Identificador del evento de la acción que dispara el envío. |
| `ZONDE_FIELD50` | Field 50 Char | dominio CHAR50 | Nombre de campo de hasta 50 caracteres. |
| `ZONDE_FIELDM` | Campo Principal | dominio CHAR120 | Campo principal de una relación entre tablas. |
| `ZONDE_FIELDNAME_LONG` | Nombre de campo | dominio CHAR120 | Nombre de campo (hasta 120 caracteres). |
| `ZONDE_FIELDNAME1` | Nombre de campo, parte 1 | dominio FDNAME | Primer nombre de campo de un par de campos a convertir. |
| `ZONDE_FIELDNAME2` | Nombre de campo, parte 2 | dominio CHAR100 | Segundo nombre de campo de un par de campos a convertir. |
| `ZONDE_FIELDS` | Campo Secundario | dominio CHAR120 | Campo secundario de una relación entre tablas. |
| `ZONDE_ID` | ID | dominio ZONDO_ID | Identificador numérico de las entradas de configuración de OneConnect. |
| `ZONDE_IDJ` | ID Job | dominio CHAR20 | Identificador de una ejecución por lotes. |
| `ZONDE_INDEX` | ID | dominio NUM3 |  |
| `ZONDE_JOINTYP` | Tipo Unión | dominio ZONDO_JOINT | Tipo de unión entre tablas: left outer o inner. |
| `ZONDE_JSON_ID` | JSON ID | dominio NUMC10 | Identificador numérico de un mensaje JSON. |
| `ZONDE_KEYFLAG` | Campo llave | dominio XFELD | Marca una columna como campo clave. |
| `ZONDE_LEVEL` | Level | dominio NUM2 | Nivel jerárquico de una tabla en el modelo de datos. |
| `ZONDE_LOB` | Line of Business(LoB) | dominio CHAR100 | Línea de negocio de un producto de datos. |
| `ZONDE_MEMORY` | Memory Deleted | dominio BOOLEAN | Indica si se liberó la memoria de una ejecución por lotes. |
| `ZONDE_MODULE` | Module | dominio CHAR10 | Módulo SAP de un producto de datos. |
| `ZONDE_OC_CDOBJECTCL` | Change doc. Object | dominio OBJECTCL | Objeto de documento de cambio que dispara un evento. |
| `ZONDE_OC_COMMENTS` | Comments | dominio CHAR88 | Comentarios de una entrada de log. |
| `ZONDE_OC_DESCRIPTION` | Description | dominio CHAR250 | Texto de descripción (hasta 250 caracteres). |
| `ZONDE_OC_DURATION` | Duration in Secs | dominio ZONDO_OC_NUM30 | Duración de una ejecución, en segundos. |
| `ZONDE_OC_ENDP_TYPE` | EndPoint Type | dominio ZONDO_OC_ENDP_TYPE | Tipo de punto de destino: Restful o [Apache Kafka®](https://kafka.apache.org/). |
| `ZONDE_OC_EVENTID` | EventID | dominio CHAR80 | Identificador de evento. |
| `ZONDE_OC_KEY` | Key | dominio CHAR20 | Valor de clave de un registro en el log. |
| `ZONDE_OC_LEVEL` | Proceso | dominio NUM3 | Nivel jerárquico de una tabla en una relación. |
| `ZONDE_OC_LOG_TYPE` | Log Type | dominio ZONDO_OC_LOG_TYPE | Dónde se escriben los registros: log de aplicación estándar (SLG1) o un archivo del servidor. |
| `ZONDE_OC_LOGID` | Execution ID | dominio INT10 | Identificador de un log de ejecución. |
| `ZONDE_OC_MODE` | Execution mode | dominio ZONDO_OC_MODE | Modo de ejecución: en segundo plano u online. |
| `ZONDE_OC_NUM30` | Num30 | dominio ZONDO_OC_NUM30 | Valor numérico de hasta 30 dígitos, usado para contadores, tamaños y desplazamientos. |
| `ZONDE_OC_REQ` | Número de Req. | dominio ZONDO_OC_NUM30 | Cantidad de solicitudes realizadas durante una ejecución. |
| `ZONDE_OC_RSVARSVAR` | Variable type | dominio ZONDO_OC_RSVARSVAR | Tipo de variable de selección: variable de tabla (TVARVC) o cálculo dinámico de fecha. |
| `ZONDE_OC_RSVARSVARS` | Variable type | dominio ZONDO_OC_RSVARSVARS | Tipo de variable restringido a variables de tabla (TVARVC). |
| `ZONDE_OC_SAPVAR` | SAP Variable | dominio CHAR50 | Nombre de una variable SAP usada en las selecciones. |
| `ZONDE_OC_SIBFTYPEID` | Object Type | dominio SIBFTYPEID | Tipo de objeto de negocio que dispara un evento. |
| `ZONDE_OC_SIZE` | Size of JSON sent | dominio ZONDO_OC_NUM30 | Tamaño del mensaje JSON enviado. |
| `ZONDE_OC_STATUS` | Status send json | dominio ZOND_OC_STATUS | Estado de procesamiento de un mensaje enviado: reprocesar, procesar o error. |
| `ZONDE_OC_STATUS_HEADER` | Status send json | dominio ZOND_OC_STATUS | Estado de procesamiento de un mensaje JSON enviado a OneConnect (proceso, reproceso o error). |
| `ZONDE_OC_TAG_DATA` | Tag Data | dominio XFELD | Indicador de que se incluye la sección de datos de una entidad. |
| `ZONDE_OC_TAG_METADATA` | Tag MetaData | dominio XFELD | Indicador de que se incluye la sección de metadatos de una entidad. |
| `ZONDE_OC_TAG2` | Tag2 | dominio ZONDO_OC_TAG | Etiqueta de texto libre (hasta 200 caracteres) que se puede asignar a la definición de una entidad o de un evento. |
| `ZONDE_OC_TAG3` | Tag3 | dominio ZONDO_OC_TAG | Etiqueta de texto libre (hasta 200 caracteres) que se puede asignar a la definición de una entidad o de un evento. |
| `ZONDE_OC_TAG4` | Tag4 | dominio ZONDO_OC_TAG | Etiqueta de texto libre (hasta 200 caracteres) que se puede asignar a la definición de una entidad o de un evento. |
| `ZONDE_OC_TAG5` | Tag5 | dominio ZONDO_OC_TAG | Etiqueta de texto libre (hasta 200 caracteres) que se puede asignar a la definición de una entidad o de un evento. |
| `ZONDE_OC_TRANSMEDIUM` | Transmission Medium | dominio ZONDO_OC_TRANSMEDIUM | Medio por el que se transmiten los datos: tabla, KDOC o ambos. |
| `ZONDE_OC_TRESENAME` | Reserved name | dominio ZONDO_OC_OBJNAME | Nombre de una palabra reservada, de hasta 30 caracteres. |
| `ZONDE_OFFSET1` | Offset 1 | dominio ZONDO_OFFSET | Posición inicial (offset) del primer valor en la condición de selección de una variable. |
| `ZONDE_OFFSET2` | Offset 2 | dominio ZONDO_OFFSET | Posición inicial (offset) del segundo valor en la condición de selección de una variable. |
| `ZONDE_OPTIONF` | Option enabled? | dominio XFELD | Indicador de que una opción está habilitada. |
| `ZONDE_PARENTREL` | Relación Padre | dominio TABNAME | Nombre de la tabla padre en una relación entre tablas. |
| `ZONDE_POSNR` | Item Number | dominio POSNR | Número de posición de una línea de variante. |
| `ZONDE_PROCESS` | Proceso | dominio CHAR40 | Nombre de la entidad (proceso de negocio) que se modela, de hasta 40 caracteres. |
| `ZONDE_PROCPREF` | ProcessID Prefix | dominio CHAR12 | Prefijo que identifica el proceso en el catálogo de productos de datos. |
| `ZONDE_REGISTROSN` | Número de Registros | dominio NUMC4 | Número de registros (hasta cuatro dígitos). |
| `ZONDE_SELFLAG` | Campo Selección | dominio XFELD | Indicador de que una columna es un campo de selección. |
| `ZONDE_SEQUENCE` | Secuencia | dominio INT3 | Número de secuencia que fija el orden de procesamiento. |
| `ZONDE_SIGN` | Sign | dominio ZONDO_SIGN | Signo de una condición de selección: incluir (+) o excluir (-). |
| `ZONDE_SKEYFLAG` | Secondary Key Flag | dominio XFELD | Indicador de que una columna forma parte de una clave secundaria. |
| `ZONDE_SMODULE` | Sub-Module | dominio CHAR10 | Nombre del submódulo al que pertenece un producto de datos. |
| `ZONDE_SOLPG` | Solution Process Group | dominio CHAR100 | Grupo de procesos de solución al que pertenece un producto de datos. |
| `ZONDE_STRING` | String | dominio STRING | Cadena de texto de longitud libre. |
| `ZONDE_SUBMNAME` | Submodule Name | dominio CHAR100 | Nombre descriptivo de un submódulo en el catálogo de productos de datos. |
| `ZONDE_SUBSEQUENCE` | Sub-Secuencia | dominio INT3 | Número de subsecuencia dentro de una secuencia. |
| `ZONDE_TAG2` | Tag2 | dominio STRING | Etiqueta de texto de longitud libre. |
| `ZONDE_TAG3` | Tag3 | dominio STRING | Etiqueta de texto de longitud libre. |
| `ZONDE_TYPE` | Type of data | dominio ZONDO_TIPE | Tipo de datos de una entidad: datos maestros o datos transaccionales. |
| `ZONDE_UPDATEDBY` | Updated By | dominio USNAM | Usuario que actualizó el registro por última vez. |
| `ZONDE_UPDATEDON` | Updated on | dominio DATS | Fecha de la última actualización del registro. |
| `ZONDE_VDESC` | Campo Principal | dominio CHAR120 | Descripción de una variante, de hasta 120 caracteres. |
| `ZONDE_VTYPE` | Campo Principal | dominio ZONDO_VTYPE | Tipo de variante: dinámica o fija. |
| `ZONDE_WHERE` | Where Clause |  | Línea de texto de una condición de selección (WHERE). |
| `ZONDE_WINDOW` | Window | dominio ZONDO_WINDOW | Tipo de ventana de selección: un parámetro, dos parámetros o ninguna. |

<a id="doma"></a>

## Dominios

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | CHAR 1 | Indicador booleano: X significa verdadero, vacío significa falso. |
| `ZOND_OC_STATUS` | Status send json | CHAR 2 | Estado de procesamiento de un mensaje enviado: reprocesar, procesar o error. |
| `ZONDO_ALIASFLD` | Alias Fieldname | CHAR 60 | Alias de texto libre para el nombre de un campo (hasta 60 caracteres, distingue mayúsculas). |
| `ZONDO_DESCRIPTIONS` | Description | CHAR 60 | Descripción de texto libre (hasta 60 caracteres, distingue mayúsculas). |
| `ZONDO_ID` | ID for One Connect | NUMC 6 | Identificador numérico de seis dígitos para las entradas de configuración de OneConnect. |
| `ZONDO_JOINT` | Tipo de Datos | CHAR 10 | Tipo de unión entre tablas: left outer o inner. |
| `ZONDO_OC_ENDP_TYPE` | EndPoint Type | CHAR 1 | Tipo de punto de destino: Restful o Apache Kafka. |
| `ZONDO_OC_LOG_TYPE` | Log Type | CHAR 1 | Dónde se escriben los registros: log de aplicación estándar (SLG1) o un archivo del servidor. |
| `ZONDO_OC_MODE` | Execution Mode | CHAR 1 | Modo de ejecución: en segundo plano u online. |
| `ZONDO_OC_NUM30` | Number30 | NUMC 30 | Valor numérico de hasta 30 dígitos, usado para contadores, tamaños y duraciones. |
| `ZONDO_OC_OBJNAME` | DD: Domain for SAP object name | CHAR 30 | Nombre de un objeto del repositorio SAP (hasta 30 caracteres). |
| `ZONDO_OC_RSVARSVAR` | Variable type | CHAR 1 | Tipo de variable de selección: variable de tabla (TVARVC) o cálculo dinámico de fecha. |
| `ZONDO_OC_RSVARSVARS` | Variable type | CHAR 1 | Tipo de variable restringido a variables de tabla (TVARVC). |
| `ZONDO_OC_TAG` | Tag | CHAR 200 | Texto de una etiqueta (tag) de los datos enviados (hasta 200 caracteres). |
| `ZONDO_OC_TRANSMEDIUM` | Transmission Medium | CHAR 1 | Medio de transmisión de los datos de cambios: tabla, KDOC o ambos. |
| `ZONDO_OFFSET` | Offset | INT2 5 | Desplazamiento de posición dentro de una cadena (entero pequeño). |
| `ZONDO_RAW` | RAW 3200 | RAW 3200 | Valor binario sin formato de hasta 3200 bytes. |
| `ZONDO_SIGN` | Sign | CHAR 1 | Signo de una condición de rango: más o menos. |
| `ZONDO_TIPE` | Type | CHAR 1 | Tipo de datos: datos maestros o datos transaccionales. |
| `ZONDO_TYPE` | Tipo de Datos | CHAR 1 | Tipo de datos: datos maestros o datos transaccionales. |
| `ZONDO_VTYPE` | Variant type | CHAR 1 | Tipo de variante: dinámica o fija. |
| `ZONDO_WINDOW` | Window | CHAR 1 | Modo de ventana de selección: un parámetro, dos parámetros o sin ventana. |

<a id="shlp"></a>

## Ayudas de búsqueda

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONSH_BUS` | Search help for Change doc |  | Lista los objetos de documento de modificación y los tipos de objeto de negocio configurados para eventos. |
| `ZONSH_CHD` | Search help for Change doc |  | Lista los objetos de documento de modificación y los tipos de objeto de negocio configurados para eventos. |
| `ZONSH_DOMAIN` | Domain |  | Lista los dominios de OneConnect con su descripción. |
| `ZONSH_ENTITY` | Entity |  | Lista las entidades de OneConnect por dominio con su descripción. |
| `ZONSH_FETCH_INSTID` | Search Help instid |  | Lista las claves y tipos de objeto de los registros guardados para reenvío. |
| `ZONSH_FETCH_TYPEID` | Search Help typeid |  | Lista las claves y tipos de objeto de los registros guardados para reenvío. |
| `ZONSH_TABNAME` | Search help for Table name |  | Lista las tablas del diccionario de datos para elegir un nombre de tabla. |

<a id="msag"></a>

## Clases de mensajes

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_CL_OC` |  | 131 mensajes | Mensajes que muestran las pantallas y clases de customizing de OneConnect (resultados de grabacion, validaciones, autorizaciones). |

<a id="nrob"></a>

## Objetos de rango de números

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONR_COL_A` | ID for columns in ZONTA_OC_COL_ALL | longitud del número según ZONDO_ID; los intervalos no se transportan | Rango de numeracion usado para asignar los ID de los registros de definicion de columnas de una entidad. |
| `ZONR_ENTIT` | Entity for One Connect | longitud del número según ZONDO_ID; los intervalos no se transportan | Rango de numeracion usado para asignar los ID de las entidades de OneConnect. |

<a id="tobj"></a>

## Objetos de mantenimiento de tablas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_INTCUSTC` | Internal customization | grupo de funciones  | Cluster de mantenimiento que edita en conjunto las tablas de customizing interno de las entidades de OneConnect. |
| `ZONTA_DATAPRODCS` | Data Product Classification | grupo de funciones ZONFG_DOMAINS | Mantenimiento de la clasificacion de data products (modulo, submodulo, area y solucion) por prefijo de proceso. |
| `ZONTA_DOMAINSS` | Domain Values. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de los valores de dominio (dominios de negocio) con su descripcion por idioma. |
| `ZONTA_OBJ_OCS` | Object Customizing for One Connect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de las definiciones principales de entidades: proceso, evento, tipo de objeto, formato de destino y etiquetas. |
| `ZONTA_OC_ANYALIAS` | Alias for Any Tables | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de los alias asignados a las tablas usadas en entidades sobre cualquier tabla. |
| `ZONTA_OC_AUTHS` | Authorization object per Entity | grupo de funciones ZONFG_ONECONNECT | Mantenimiento del objeto de autorizacion y los valores de campo requeridos por entidad. |
| `ZONTA_OC_COL_ALLS` | Column Definition for One Connect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de las definiciones de columnas de todas las entidades, con alias, indicadores de clave, seleccion y descripcion y orden. |
| `ZONTA_OC_COLUMNSS` | Column Definition for One Connect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de las definiciones de columnas de una entidad (indicadores de clave, seleccion y descripcion, orden). |
| `ZONTA_OC_CONVS` | Column Definition for One Connect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de las conversiones de campo aplicadas a las columnas de una entidad, con nombres y alias de origen y convertidos. |
| `ZONTA_OC_DDICS` | Table of  DDIC objects per Entity | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de los objetos del diccionario asociados a cada entidad. |
| `ZONTA_OC_ENDPS` | EndPoint data for One Connect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de los destinos (endpoints) de cada entidad (medio de transmision, tipo de endpoint). |
| `ZONTA_OC_EVENTSS` | Events for One Connect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de los eventos (objeto de documento de modificacion o tipo de objeto de negocio) que pueden disparar un envio. |
| `ZONTA_OC_FETCH_RS` | Fetch Records for One Connect | grupo de funciones ZONFG_OC_FETCH | Mantenimiento de los registros de las lecturas de datos (entidad, evento, fecha, hora, usuario, destino, estado). |
| `ZONTA_OC_OTY_STRS` | Structure definition to Object Type for One Connect | grupo de funciones ZFG_OC_OTY_STR | Mantenimiento de la estructura que corresponde a cada tipo de objeto de negocio. |
| `ZONTA_OC_PARAMS` | Parameter Customizing for One Connect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de los parametros generales de OneConnect guardados como nombre, tipo y rangos de valores. |
| `ZONTA_OC_RESERVS` | Reserved words | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de las palabras reservadas que no se pueden usar como nombres en las entidades. |
| `ZONTA_OC_VARDYNS` | Dynamic Values for Dates One Connect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de los valores dinamicos de fecha que se pueden usar en los filtros de las entidades. |
| `ZONTA_OC_VARIANTS` | One Connect variant table | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de las variantes de seleccion de cada entidad. |
| `ZONTA_RELATIONSS` | Relation table for One Connect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento de las relaciones entre tablas (uniones) que forman cada entidad. |

<a id="vcls"></a>

## Clusters de vistas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_INTCUST` | Internal customization | objetos: ZONTA_OBJ_OC, ZONTA_RELATIONS, ZONTA_OC_COL_ALL, ZONTA_OC_COLUMNS, ZONTA_OC_PARAM, ZONTA_OC_ANYALIA, ZONTA_DOMAINS, ZONTA_OC_RESERV, ZONTA_OC_AUTH, ZONTA_OC_CONV | Agrupa las tablas de customizing de OneConnect para mantenerlas juntas. |

<a id="chdo"></a>

## Objetos de documentos de modificación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCONNBILL` | Oneconnect Bill Change Document | tablas: VBRK | Objeto de documento de modificacion que registra la creacion y los cambios de documentos de facturacion para que OneConnect reaccione. |

<a id="sobj"></a>

## Tipos de objeto BOR

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUS2075` | Internal Order SUB | eventos: CREATED_Z | Tipo de objeto de negocio que dispara un evento al grabar una orden interna, para que OneConnect la envie. |
| `ZBUSONEPR` | Price Conditions | eventos: CREATED, DELETE, UPDATE | Tipo de objeto de negocio que dispara eventos al crear, actualizar o borrar condiciones de precio, para que OneConnect las envie. |
| `ZBUSONNECT` | OneCostTransport | eventos: CHANGED, CREATED | Tipo de objeto BOR para documentos de costos de transporte, con los eventos CREATED y CHANGED. |

<a id="enho"></a>

## Implementaciones de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCONN_EI_MATERIAL_DOCUMENT` | One Connect Material Document Event | BADI_IMPL / MB_DOCUMENT_BADI / MB_GOODSMOVEMENT | Implementa el BAdI de documentos de material para que OneConnect reciba un evento al contabilizar uno. |
| `ZONEI_INTERNAL_ORDER` | Internal order | HOOK_IMPL | Dispara un evento al grabar una orden interna, para que OneConnect la envie. |

<a id="enhc"></a>

## Ampliaciones compuestas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONECONNECTV2` |  | contiene: ZONCONN_EI_MATERIAL_DOCUMENT | Agrupa la mejora del evento de documento de material de OneConnect. |

<a id="sxci"></a>

## Implementaciones de BAdI clásicas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCONN_EVENT_BILL` | Event Bill on VA01 | BAdI SD_CIN_LV60AU02 | Activa la implementacion de documentos de facturacion que registra documentos de modificacion para OneConnect. |
| `ZONCONN_EVENT_GM` | Event Material Document | BAdI MB_DOCUMENT_BADI | Activa la implementacion de documentos de material que dispara un evento de movimiento de mercancias para OneConnect. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka y el logotipo de Kafka son marcas de la Apache Software Foundation. Microsoft y Excel son marcas del grupo de empresas Microsoft. SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de la Apache Software Foundation, de Microsoft Corporation ni de SAP SE, ni está afiliada a ninguna de ellas.
