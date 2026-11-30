[English](../../../en/04-reference/06-object-list/zonibex-dl.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_DL`

Los objetos de desarrollo del paquete que usa el OneConnect Data Modeler, agrupados por tipo: 221 de los 265 objetos del paquete y 17 de sus 18 módulos de función. Los objetos que el Data Modeler no usa siguen en el repositorio y no figuran en la lista. *Descripción en SAP* es el texto breve que tiene el sistema; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Transacciones](#tran) | 21 |
| [Programas](#prog) | 39 |
| [Clases](#clas) | 9 |
| [Grupos de funciones](#fugr) | 5 |
| [Tablas y estructuras](#tabl) | 27 |
| [Vistas de diccionario](#view) | 1 |
| [Tipos de tabla](#ttyp) | 42 |
| [Elementos de datos](#dtel) | 46 |
| [Dominios](#doma) | 6 |
| [Grupos de tipos](#type) | 1 |
| [Clases de mensajes](#msag) | 1 |
| [Objetos de mantenimiento de tablas](#tobj) | 11 |
| [Tipos de objeto BOR](#sobj) | 1 |
| [Implementaciones de ampliación](#enho) | 3 |
| [Implementaciones de BAdI clásicas](#sxci) | 4 |
| [SICF](#sicf) | 4 |

<a id="tran"></a>

## Transacciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONE_CONECT_SOLUTION` | One Connect Solution | programa ZONIN_EXT_ONE_CONNECT | Abre una pantalla con un botón hacia el envío manual de datos. |
| `ZONT_ALIAS` | Envía histórico de datos | programa ZONRE_ONE_FILL_ALIAS | Propone alias de campo legibles a partir de los textos de los elementos de datos y los graba. |
| `ZONT_ANY_TABLE` | Send Any table | programa ZONRE_SEND_CUSTOM_TABLE | Envía a OneConnect los datos de cualquier tabla, seleccionados con una condición de consulta. |
| `ZONT_BWE_ADDF` | Envía histórico de datos | programa ZONRE_ONE_EXT_FILTERS | Marca un campo de un extractor BW como campo de selección. |
| `ZONT_DATALAKE` | SAP - Data Lake | programa ZONRE_DATALAKE | Abre el menú de customizing de conexión, procesos y parámetros. |
| `ZONT_DATALAKE_A` | Data Lake configuración principal | /*SM30 VIEWNAME=zonta_dl_alias;SHOW=X; | Mantiene la tabla de alias de tablas. |
| `ZONT_DATALAKE_C` | Data Lake configuración precios | /*SM30 VIEWNAME=zonta_dl_columns;SHOW=X; | Mantiene la tabla de alias de campos. |
| `ZONT_DATALAKE_E` | Data Lake configuración precios | /*SM30 VIEWNAME=ZONTA_DL_EXTKEY;SHOW=X; | Mantiene los campos clave de los extractores BW. |
| `ZONT_DATALAKE_F` | Data Lake configuración precios | /*SM30 VIEWNAME=ZONTA_DL_EXTFILT;SHOW=X; | Mantiene los filtros de selección de los extractores BW. |
| `ZONT_DATALAKE_K` | Data Lake configuración precios | /*SM30 VIEWNAME=zonta_dl_param;SHOW=X; | Mantiene la tabla de parámetros del envío de datos. |
| `ZONT_DATALAKE_M` | Data Lake configuración precios | /*SM30 VIEWNAME=ZONTA_CUST_DLEXT;SHOW=X; | Mantiene el customizing de los extractores BW. |
| `ZONT_DATALAKE_O` | Data Lake configuración precios | /*SM30 VIEWNAME=zonta_obj_dl;SHOW=X; | Mantiene los procesos de negocio disponibles para cada objeto de documento de modificación. |
| `ZONT_DATALAKE_T` | Data Lake Tablas por proceso | /*SM30 VIEWNAME=ZONTA_DATA_LAKE;SHOW=X; | Mantiene las tablas y campos clave que se envían para cada proceso. |
| `ZONT_DATALAKE_V` | Data Lake configuración principal | /*SM30 VIEWNAME=zonta_cust_dl;SHOW=X; | Mantiene el customizing general por proceso de negocio. |
| `ZONT_HIST_DL` | Envía histórico de datos | programa ZONRE_ONI_HIST_SPL | Envía a OneConnect, a demanda, los datos transaccionales o maestros de un proceso de negocio. |
| `ZONT_HIST_DL_HR` | Envía histórico de datos | programa ZONRE_ONI_HIST_SPL_HR | Envía a OneConnect, a demanda, los datos maestros de RR. HH. y la estructura organizacional. |
| `ZONT_LONGLOG` | ONIBEX One Connect Display long log | programa ZONRE_ONI_DISP_LONG_LOG | Muestra el log detallado de envíos con la respuesta recibida. |
| `ZONT_ONEC_CUS` | One Connect Customizing | programa ZONPG_ONEC_CUSTOMIZING | Mantiene el customizing de un proceso de negocio y sus tablas. |
| `ZONT_ONEC_FILLT` | Envía histórico de datos | programa ZONRE_ONEC_FILLT | Carga las entradas de customizing predeterminadas de OneConnect. |
| `ZONT_ONEC_LOG` | Visualiar Log One Connect | programa ZONRE_ONI_DISPLAY_LOG | Muestra las entradas del log de aplicación de OneConnect. |
| `ZONTR_DELETELOG` | Delete Logs | programa ZONRE_DELETE_LOGS | Borra las entradas antiguas de los logs de envío. |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUSBOM` |  | Subroutine pool | Programa del tipo de objeto de negocio ZBUSBOM (lista de materiales) y su clave. |
| `ZONIN_EXT_ONE_CONNECT` | Dympro Programa Extractor y One connect | Module pool | Programa de módulos de la pantalla con un botón hacia el envío manual de datos. |
| `ZONIN_EXT_ONE_CONNECT_STATUO01` |  | Include | Include de ZONIN_EXT_ONE_CONNECT: estado de la pantalla. |
| `ZONIN_EXT_ONE_CONNECT_USER_I01` |  | Include | Include de ZONIN_EXT_ONE_CONNECT: acciones del usuario en la pantalla. |
| `ZONIN_ONE_FILL_ALIAS_FORM` |  | Include | Include de ZONRE_ONE_FILL_ALIAS: rutinas que arman los alias a partir de los textos de los elementos de datos, los graban y los muestran. |
| `ZONIN_ONE_FILL_ALIAS_SEL` |  | Include | Include de ZONRE_ONE_FILL_ALIAS: pantalla de selección. |
| `ZONIN_ONE_FILL_ALIAS_TOP` |  | Include | Include de ZONRE_ONE_FILL_ALIAS: datos globales. |
| `ZONIN_ONEC_CUSTOMIZING_F01` |  | Include | Include de ZONPG_ONEC_CUSTOMIZING: rutinas de la pantalla de customizing de procesos de negocio. |
| `ZONIN_ONEC_CUSTOMIZING_MODULE` |  | Include | Include de ZONPG_ONEC_CUSTOMIZING: lista desplegable de los objetos de negocio. |
| `ZONIN_ONEC_CUSTOMIZING_PAI` |  | Include | Include de ZONPG_ONEC_CUSTOMIZING: acciones del usuario en las pantallas. |
| `ZONIN_ONEC_CUSTOMIZING_PBO` |  | Include | Include de ZONPG_ONEC_CUSTOMIZING: preparación de las pantallas. |
| `ZONIN_ONEC_CUSTOMIZING_TOP` |  | Include | Include de ZONPG_ONEC_CUSTOMIZING: datos globales. |
| `ZONIN_ONEC_FILLT_F01` |  | Include | Include de ZONRE_ONEC_FILLT: rutinas que cargan las entradas de customizing predeterminadas. |
| `ZONIN_ONI_HIST_SPL_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include | Include de ZONRE_ONI_HIST_SPL: rutinas que leen la selección y envían los datos. |
| `ZONIN_ONI_HIST_SPL_HR_F` |  | Include | Include de ZONRE_ONI_HIST_SPL_HR: rutinas que leen la selección y envían los datos de RR. HH. |
| `ZONIN_ONI_HIST_SPL_HR_S` |  | Include | Include de ZONRE_ONI_HIST_SPL_HR: pantalla de selección. |
| `ZONIN_ONI_HIST_SPL_HR_T` |  | Include | Include de ZONRE_ONI_HIST_SPL_HR: datos globales. |
| `ZONIN_ONI_HIST_SPL_S` | Include ZONIN_ONI_SO_S | Include | Include de ZONRE_ONI_HIST_SPL: pantalla de selección. |
| `ZONIN_ONI_HIST_SPL_T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include | Include de ZONRE_ONI_HIST_SPL: datos globales. |
| `ZONPG_ONEC_CUSTOMIZING` |  | Module pool | Pantalla para mantener el customizing de un proceso de negocio: objeto de documento de modificación y tablas del proceso. |
| `ZONRE_ABAPGIT_STANDALONE` | ZABAPGIT_STANDALONE | Ejecutable | Versión independiente de la herramienta de código abierto abapGit, usada para exportar e importar el contenido del paquete. |
| `ZONRE_DATALAKE` |  | Module pool | Menú con las acciones para abrir el customizing de conexión, procesos y parámetros. |
| `ZONRE_DATALAKE_PAI` |  | Include | Include de ZONRE_DATALAKE: acciones del usuario que abren SM59 y las transacciones de customizing. |
| `ZONRE_DATALAKE_PBO` |  | Include | Include de ZONRE_DATALAKE: preparación de la pantalla. |
| `ZONRE_DATALAKE_TOP` |  | Include | Include de ZONRE_DATALAKE: datos globales. |
| `ZONRE_DELETE_COLUMNS` | Delete Columns according to SAP version | Ejecutable | Elimina de la tabla de alias de campo los campos que no existen en la definición de la tabla de la versión de SAP. |
| `ZONRE_DELETE_LOGS` | Reporte para eliminar registros de las tablas LOG | Ejecutable | Borra las entradas de log más antiguas que los días de retención indicados. |
| `ZONRE_ONE_EXT_FILTERS` | Add standard filters to BW extractor | Ejecutable | Marca un campo de un extractor BW como campo de selección, para poder usarlo como filtro. |
| `ZONRE_ONE_FILL_ALIAS` | Program to Fill alias tabledata | Ejecutable | Propone alias de campo legibles a partir de los textos de los elementos de datos para todas las tablas o las seleccionadas y los graba, con modo de prueba. |
| `ZONRE_ONEC_FILLT` | Fill tables | Ejecutable | Carga las entradas de customizing predeterminadas: objetos de negocio, tablas por proceso, ajustes de proceso y alias de tablas. |
| `ZONRE_ONI_DISP_LONG_LOG` | One Connect Display long log | Ejecutable | Muestra los registros del log detallado de envío, con el mensaje y la respuesta recibida. |
| `ZONRE_ONI_DISPLAY_LOG` | Reporte de Log One Connect | Ejecutable | Muestra las entradas del log de aplicación de OneConnect, filtradas por fecha, tabla, clave y tipo de mensaje. |
| `ZONRE_ONI_DISPLAY_LOG_F01` |  | Include | Include de ZONRE_ONI_DISPLAY_LOG: rutinas que leen el log y lo muestran. |
| `ZONRE_ONI_DISPLAY_LOG_SEL` |  | Include | Include de ZONRE_ONI_DISPLAY_LOG: pantalla de selección. |
| `ZONRE_ONI_DISPLAY_LOG_TOP` | Declaración variables para Log One Connect | Include | Include de ZONRE_ONI_DISPLAY_LOG: datos globales. |
| `ZONRE_ONI_HIST_SPL` | - Onibex One Connect - | Ejecutable | Envía a OneConnect, a demanda, los datos transaccionales o maestros de un proceso de negocio, seleccionados por tipo de documento, fechas y filtros. |
| `ZONRE_ONI_HIST_SPL_HR` | - Onibex One Connect - | Ejecutable | Envía a OneConnect, a demanda, los datos maestros de RR. HH. (administración de personal) y la estructura organizacional. |
| `ZONRE_OUTPUT_RELEASE` | Output release | Ejecutable | Inicia el procesamiento de los mensajes de salida pendientes de los tipos de salida de pedido de venta, entrega y facturación (programa `RSNAST00`). |
| `ZONRE_SEND_CUSTOM_TABLE` | Send internal table | Ejecutable | Envía a OneConnect los datos de cualquier tabla, seleccionados con una condición de consulta. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZCL_IM_ONBI_BDCP_BEFORE_WR` | Imp. class for BAdI imp. ZONBI_BDCP_BEFORE_WR |  | Envía a OneConnect un material, cliente o dirección de cliente modificado cuando se graba su puntero de cambio (BAdI BDCP_BEFORE_WRITE). |
| `ZCL_IM_ONBI_PURCHDOC_POST` | Cl.implement.p.cl.add-in ZONBI_PURCHDOC_POST |  | Envía a OneConnect en tiempo real el pedido de compra o solicitud de oferta cuando se contabiliza (BAdI ME_PURCHDOC_POSTED). |
| `ZONCL_CUSTOMER_ADD_DATA` |  |  | Envía un cliente a OneConnect cuando se graba y dispara su evento de creación o modificación (BAdI CUSTOMER_ADD_DATA). |
| `ZONCL_IM_MB_DOCUMENT_BADI` | Imp. class for BAdI imp. ZONBA_MB_DOCUMENT_BA |  | Envía cada documento de material a OneConnect en tiempo real cuando se contabilizan movimientos de mercancías (BAdI MB_DOCUMENT_BADI). |
| `ZONCL_IM_ONBA_LE_SHIPMENT` | Imp. class for BAdI imp. ZONBA_LE_SHIPMENT |  | Informa a OneConnect de los transportes y posiciones de transporte borrados en SAP (BAdI BADI_LE_SHIPMENT). |
| `ZONCL_JSON_DOCUMENT` | JSON Document |  | Arma el documento JSON de los datos a enviar y lo envía por HTTP al destino SM59 configurado. |
| `ZONCL_ONECONNECT_PROCESS` | ONIBEX Iventory and Price Inteface |  | Lee los datos de cada proceso de negocio (ventas, compras, inventario, finanzas, datos maestros, RR. HH., precios, cualquier tabla) y los envía a OneConnect, registrando el resultado en los logs. |
| `ZONCL_ONECONNECT_VALUES` | One Connect values |  | Reúne las constantes del envío de datos: nombres de procesos de negocio, clases de objeto de documento de modificación, nombres de parámetros y de campos. |
| `ZONCL_WORKORDER_UPDATE` |  |  | Envía a OneConnect la orden de producción cuando se crea o modifica (BAdI WORKORDER_UPDATE). |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFG_DATA_LAKE` |  | 10 módulos de función, 1 RFC | Grupo de funciones con las pantallas de mantenimiento de las tablas de customizing y los módulos que envían datos a OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DATA_LAKE` |  | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DATA_LAKE` |  | módulo de función |  |
| &nbsp;&nbsp;&#8627; `VIEWFRAME_ZONTA_ALIAS_FULL` | Extended Table Maintenance: Upper Level | módulo de función |  |
| &nbsp;&nbsp;&#8627; `VIEWPROC_ZONTA_ALIAS_FULL` | Lower-level extended table maintenance | módulo de función |  |
| &nbsp;&nbsp;&#8627; `ZONFM_INTERFACE_00001110` | Send accounting documents (BTE 00001110) to OneConnect | módulo de función | Envía a OneConnect un documento contable automático cuando se contabiliza (evento de negocio BTE 00001110). |
| &nbsp;&nbsp;&#8627; `ZONFM_JSON_ONEC` |  | módulo de función | Envía a OneConnect el documento de un registro de mensaje de salida, eligiendo el proceso de negocio según su tipo de salida. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT` |  | módulo de función, RFC | Envía a OneConnect los datos de un proceso de negocio u objeto de documento de modificación según su customizing y las claves seleccionadas. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_COMMIT` | Commit function module | módulo de función | Envía datos a OneConnect en la tarea de actualización de la contabilización. |
| &nbsp;&nbsp;&#8627; `ZONFM_SEND_CUSTOMTABLE_OC` | ZONFG_DATA_LAKE | módulo de función | Envía a OneConnect los datos de una tabla, seleccionados con una condición de consulta. |
| `ZONFG_DL_COLUMNS` |  | 2 módulos de función | Grupo de funciones del diálogo de mantenimiento de la tabla de alias de campo. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DL_COLUMNS` |  | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DL_COLUMNS` |  | módulo de función |  |
| `ZONFG_DL_PARAM` | Extended Table Maintenance (Generated) | 2 módulos de función | Grupo de funciones del diálogo de mantenimiento de la tabla de parámetros. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.superior | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.inferior | módulo de función |  |
| `ZONFG_KDOC` | KDOC Function group | 2 módulos de función | Grupo de funciones del diálogo de mantenimiento de la tabla de customizing del formato KDOC. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_KDOC` | Extended Table Maintenance: Upper Level | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_KDOC` | Lower-level extended table maintenance | módulo de función |  |
| `ZONFG_OC_DELETION` | One Connect Deletion | 2 módulos de función, 1 RFC | Grupo de funciones con los módulos que informan a OneConnect de los documentos borrados. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_DELETE_GENERAL` | Delete needed data | módulo de función, RFC | Informa a OneConnect de las filas borradas de un documento, tomadas de sus documentos de modificación. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONEC_DEL_ANY` | Send deletions from change documents to OneConnect | módulo de función | Informa a OneConnect de las filas borradas según los documentos de modificación de cualquier objeto. |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZJSON_KEY_VALUE` | Estrucutra para JSON | Estructura |  |
| `ZON_STRSDSSELOPT` | Structure for One Connect | Estructura | Nombre de campo de selección con su lista de opciones de selección, usado para pasar las claves a enviar. |
| `ZONST_DATA` | DATA | Estructura |  |
| `ZONST_DELETION` | Deleted rows in change pointers | Estructura |  |
| `ZONST_EVENTID` | Structure for Eventid | Estructura |  |
| `ZONST_EVENTID_DATA` | Structure for EventID Data | Estructura |  |
| `ZONST_KDOC_BASE` | KDOC structure | Estructura |  |
| `ZONST_LOG_EXT` | Log extension fields | Estructura |  |
| `ZONST_LOG_EXT_ALV` | Estructura de Log para ALV | Estructura |  |
| `ZONST_LOG_EXTU` | Log extension fields | Estructura |  |
| `ZONST_METADATA` | Table Metadata | Estructura |  |
| `ZONST_PARAMETERS` | Estructura para parámetros | Estructura | Parámetros de un envío de datos: proceso de negocio, objeto de documento de modificación, tipo de salida, tipo de log, destino y opción de alias. |
| `ZONST_RFC_DB_FLD` | Campo de OneConnect a leer por RFC | Estructura |  |
| `ZONTA_CUST_DL` | Configuración General para One Connect | Tabla, clase de entrega A | Customizing por proceso de negocio y objeto de documento de modificación: registros por paquete, reintentos por bloqueo, tiempo de espera y días de conservación del log. |
| `ZONTA_CUST_DLEXT` | Configuración General para Extractores | Tabla, clase de entrega A | Customizing por extractor BW: número de registros de cada paquete enviado. |
| `ZONTA_DATA_LAKE` | Configuración de Módulos para One Connect | Tabla, clase de entrega A | Tablas y campos clave que se envían para cada proceso de negocio y objeto de documento de modificación, con su prioridad y fecha de la última sincronización. |
| `ZONTA_DL_ALIAS` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Alias de cada tabla, enviado como nombre de la entidad cuando los alias están activos. |
| `ZONTA_DL_COLUMNS` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Alias de cada campo de cada tabla, usado cuando los alias están activos. |
| `ZONTA_DL_EXTFILT` | Filtros para Extractores de One Connect | Tabla, clase de entrega A | Campo de selección de cada extractor BW y si filtra por fecha o por período fiscal. |
| `ZONTA_DL_EXTKEY` | Llaves Extractores para One Connect | Tabla, clase de entrega A | Campos clave de cada extractor BW. |
| `ZONTA_DL_PARAM` | Configuración de Parámetros para One Connect | Tabla, clase de entrega A | Parámetros del envío de datos, como el uso de alias, el destino, los tipos de condición de precio y las opciones del log. |
| `ZONTA_INVENTORY` | Documentos de Material | Tabla, clase de entrega A |  |
| `ZONTA_KDOC_CUST` | KDOC Customizing | Tabla, clase de entrega A | Customizing del formato KDOC: tablas de cada nivel, su tabla padre y sus claves. |
| `ZONTA_LOG_CON` | Connection log One Connect | Tabla, clase de entrega C | Log de conexión: hora de inicio y de fin de cada envío por proceso y objeto de documento de modificación. |
| `ZONTA_LOG_EXT` | Extension log for One Connect | Tabla, clase de entrega C | Log detallado de envíos: mensaje, código de retorno y respuesta de cada tabla y clave enviada. |
| `ZONTA_OBJ_DL` | Configuración de Objetos para Data Lake | Tabla, clase de entrega A | Procesos de negocio disponibles para cada objeto de documento de modificación, con su tipo de dato (transaccional o maestro). |
| `ZVBAK` | Special table | Tabla, clase de entrega A |  |

<a id="view"></a>

## Vistas de diccionario

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONTA_ALIAS_FULL` | Alias view | tabla base ZONTA_DL_COLUMNS | Vista de mantenimiento que muestra los alias de campo junto con el alias de su tabla. |

<a id="ttyp"></a>

## Tipos de tabla

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZJSON_KEY_VALUE_T` |  | tipo de línea ZJSON_KEY_VALUE |  |
| `ZON_TRSDSSELOPT` | Select options for One Connect | tipo de línea RSDSSELOPT |  |
| `ZON_TTRSDSSELOPT` | Select options for One Connect | tipo de línea ZON_STRSDSSELOPT |  |
| `ZONTA_TT_ALIAS` | Alias for One Connect | tipo de línea ZONTA_DL_COLUMNS |  |
| `ZONTA_TT_DATA_LAKE` | Table type for DATA LAKE | tipo de línea ZONTA_DATA_LAKE |  |
| `ZONTA_TT_DL_COLUMNS` | Table type for DL_COLUMNS | tipo de línea ZONTA_DL_COLUMNS |  |
| `ZONTT_AFKO` | Table type AFKO | tipo de línea AFKO |  |
| `ZONTT_AFVV` | Table type AFVV | tipo de línea AFVV |  |
| `ZONTT_BKPF` | Table type BKPF | tipo de línea BKPF |  |
| `ZONTT_BSAD` | Table type BSAD | tipo de línea BSAD |  |
| `ZONTT_BSAK` | Table type BSAK | tipo de línea BSAK |  |
| `ZONTT_BSID` | Table type BSID | tipo de línea BSID |  |
| `ZONTT_BSIK` | Table type BSIK | tipo de línea BSIK |  |
| `ZONTT_CEPC` | Table type CEPC | tipo de línea CEPC |  |
| `ZONTT_CRHD` | Table type CRHD | tipo de línea CRHD |  |
| `ZONTT_CSKS` | Table type CSKS | tipo de línea CSKS |  |
| `ZONTT_DATA` |  | tipo de línea  |  |
| `ZONTT_DELETION` |  | tipo de línea ZONST_DELETION |  |
| `ZONTT_EBAN` | Table type EBAN | tipo de línea EBAN |  |
| `ZONTT_EKKO` | Table type EKKO | tipo de línea EKKO |  |
| `ZONTT_EKPO` | Table type EKPO | tipo de línea EKPO |  |
| `ZONTT_EVENTID_DATA` | Table type for EventID Data | tipo de línea ZONST_EVENTID_DATA |  |
| `ZONTT_FPLA` |  | tipo de línea FPLA |  |
| `ZONTT_KDOC_BASE` | KDOC base table | tipo de línea ZONST_KDOC_BASE |  |
| `ZONTT_KNA1` | Table type KNA1 | tipo de línea KNA1 |  |
| `ZONTT_KONH` | Table type KONH | tipo de línea KONH |  |
| `ZONTT_KONP` |  | tipo de línea KONP |  |
| `ZONTT_LFA1` | Table type LFA1 | tipo de línea LFA1 |  |
| `ZONTT_LIKP` | Table type LIKP | tipo de línea LIKP |  |
| `ZONTT_LOG_EXT` |  | tipo de línea ZONST_LOG_EXT |  |
| `ZONTT_MARA` | Table type MARA | tipo de línea MARA |  |
| `ZONTT_MARD` | Table type MARD | tipo de línea MARD |  |
| `ZONTT_METADATA` | Table metadata List | tipo de línea ZONST_METADATA |  |
| `ZONTT_MKPF` | Table type MKPF | tipo de línea MKPF |  |
| `ZONTT_MSEG` | Table type MSEG | tipo de línea MSEG |  |
| `ZONTT_RFC_DB_FLD` | field list table type | tipo de línea ZONST_RFC_DB_FLD |  |
| `ZONTT_SKA1` | Table type SKA1 | tipo de línea SKA1 |  |
| `ZONTT_STPO` | Table type STPO | tipo de línea STPO |  |
| `ZONTT_VBAK` | Table type VBAK | tipo de línea VBAK |  |
| `ZONTT_VBPA` | Table type VBPA | tipo de línea VBPA |  |
| `ZONTT_VBRK` | Table type VBRK | tipo de línea VBRK |  |
| `ZONTT_VTTK` | Table type VTTK | tipo de línea VTTK |  |

<a id="dtel"></a>

## Elementos de datos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZEMDE_RESPONSE` | Datos de la aplicación | dominio EDI_SDATA |  |
| `ZON_EXTR` | Nombre del Extractor | dominio ROOSOURCED |  |
| `ZON_TYPE` | Tipo parámetro | dominio ZONDO_TIPOP |  |
| `ZONDE_ALIASF` | Alias Campo |  |  |
| `ZONDE_ALIAST` | Alias Tabla |  |  |
| `ZONDE_AUART` | Tipo de documento |  |  |
| `ZONDE_CHAR60` | Char60 | dominio CHAR60 |  |
| `ZONDE_CHECKT` | Num. de veces a verificar objeto bloqueado | dominio NUMC4 |  |
| `ZONDE_DESC_OBJECT` | Tipo de objeto Data lake |  |  |
| `ZONDE_DESCRIP` | Description | dominio CHAR150 |  |
| `ZONDE_DOC` | Documento |  |  |
| `ZONDE_END_CON` | Tiempo de fin de conexión | dominio UZEIT |  |
| `ZONDE_EVENTID` | Event ID | dominio CHAR80 |  |
| `ZONDE_EVENTIDACT` | Event ID Active | dominio XFELD |  |
| `ZONDE_EXPLOG` | Número de días para expiración de log | dominio NUMC4 |  |
| `ZONDE_ID_OBJECT` | Tipo de objeto Data lake |  |  |
| `ZONDE_ISPARENT` | Is Parent? | dominio XFELD |  |
| `ZONDE_JSON` | JSON type | dominio STRING |  |
| `ZONDE_KDOC` | Use KDOC format | dominio BOOLEAN |  |
| `ZONDE_KEY` | Key | dominio CHAR20 |  |
| `ZONDE_KEY1` | Llave1 | dominio RAW4 |  |
| `ZONDE_KEY2` | Llave2 | dominio RAW4 |  |
| `ZONDE_KEY3` | Llave3 | dominio ZONDO_RAW5 |  |
| `ZONDE_KEY4` | Llave4 | dominio RAW1 |  |
| `ZONDE_KEY5` | Llave5 | dominio RAW1 |  |
| `ZONDE_KEY6` | Llave6 | dominio RAW1 |  |
| `ZONDE_LABST_TOT` | Stock valorado de libre utilización por Planta | dominio MENG13V |  |
| `ZONDE_LASTSYNCH` | Fecha de última sincronización | dominio DATS |  |
| `ZONDE_LGORT` | Almacen_llave | dominio LGORT |  |
| `ZONDE_MAIN_LEVEL` | Main Level | dominio NUM2 |  |
| `ZONDE_MATNR` | Material_llave | dominio MATNR |  |
| `ZONDE_NODE` | Node name | dominio CHAR20 |  |
| `ZONDE_NROBJ` | ID de objeto | dominio ZOND_NROBJ |  |
| `ZONDE_NUM30` | Documento | dominio ZONDO_NUM30 |  |
| `ZONDE_OBJECTID` | Object ID | dominio OBJECTCL |  |
| `ZONDE_PARENT_NODE` | Parent Node name | dominio CHAR30 |  |
| `ZONDE_PRIMARY` | Primary Key | dominio FDNAME |  |
| `ZONDE_PRIORITY` | Prioridad | dominio ZONDO_PRIORITY |  |
| `ZONDE_PROCESO` | Proceso | dominio CHAR40 |  |
| `ZONDE_REGISTROS` | Número de Registros | dominio NUMC4 |  |
| `ZONDE_SECONDARY` | Secondary Key | dominio FDNAME |  |
| `ZONDE_START_CON` | Tiempo de inicio de conexión | dominio UZEIT |  |
| `ZONDE_SYNCH` | Fecha de última sincronización | dominio BOOLEAN |  |
| `ZONDE_TIPO` | Tipo de datos | dominio ZONDO_TIPO |  |
| `ZONDE_WAIT` | Segundos de espera antes de checar el bloqueo | dominio NUMC4 |  |
| `ZONDE_WERKS` | Centro_llave | dominio WERKS |  |

<a id="doma"></a>

## Dominios

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZOND_NROBJ` | ID de objeto | CHAR 10 |  |
| `ZONDO_NUM30` | Prioridad | NUMC 30 |  |
| `ZONDO_PRIORITY` | Prioridad | NUMC 2 |  |
| `ZONDO_RAW5` | Raw5 | RAW 5 |  |
| `ZONDO_TIPO` | Tipo de Datos | CHAR 1 |  |
| `ZONDO_TIPOP` | Tipo de Parámetro | CHAR 1 |  |

<a id="type"></a>

## Grupos de tipos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONEC` | One Connect type pool |  | Grupo de tipos con las constantes que usa el envío de datos. |

<a id="msag"></a>

## Clases de mensajes

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_CL_DL` |  | 18 mensajes | Mensajes de los programas de envío de datos. |

<a id="tobj"></a>

## Objetos de mantenimiento de tablas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONTA_ALIAS_FULLV` | Alias view | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la vista de alias. |
| `ZONTA_CUST_DLEXTS` | Customizing for One Connect Extractor | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la tabla de customizing de extractores. |
| `ZONTA_CUST_DLS` | General Customizing for One Connect | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la tabla de customizing general. |
| `ZONTA_DATA_LAKES` | Module Customization for One Connect | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la tabla de tablas por proceso. |
| `ZONTA_DL_ALIASS` | Column Definition for One Connect | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la tabla de alias de tablas. |
| `ZONTA_DL_COLUMNSS` | Column Definition for One Connect | grupo de funciones ZONFG_DL_COLUMNS | Objeto de mantenimiento de la tabla de alias de campos. |
| `ZONTA_DL_EXTFILTS` | Filters for One Connect Extractor | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la tabla de filtros de extractores. |
| `ZONTA_DL_EXTKEYS` | Extractor Key for One Connect | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la tabla de claves de extractores. |
| `ZONTA_DL_PARAMS` | Parameter Customizing for One Connect | grupo de funciones ZONFG_DL_PARAM | Objeto de mantenimiento de la tabla de parámetros. |
| `ZONTA_KDOC_CUSTS` | KDOC Customizing | grupo de funciones ZONFG_KDOC | Objeto de mantenimiento de la tabla de customizing del formato KDOC. |
| `ZONTA_OBJ_DLS` | Object Customizing for One Connect | grupo de funciones ZONFG_DATA_LAKE | Objeto de mantenimiento de la tabla de procesos de negocio. |

<a id="sobj"></a>

## Tipos de objeto BOR

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUSBOM` |  | eventos: CHANGED, CREATED, DELETED | Tipo de objeto de negocio para la lista de materiales, con categoría y número como clave. |

<a id="enho"></a>

## Implementaciones de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_EI_MB_DOCUMENT_BADI` | Inventory Mgmt One Connect | BADI_IMPL / MB_DOCUMENT_BADI / MB_GOODSMOVEMENT | Implementación del BAdI MB_DOCUMENT_BADI que envía los documentos de material a OneConnect. |
| `ZON_EI_WORKORDER_UPDATE` |  | BADI_IMPL / WORKORDER_UPDATE / WORKORDER_UPDATE | Implementación del BAdI WORKORDER_UPDATE que envía las órdenes de producción a OneConnect. |
| `ZONEI_CUSTOMER_ADD_DATA` | OneConnect Customer | BADI_IMPL / CUSTOMER_ADD_DATA / CUSTOMER_ADD_DATA | Implementación del BAdI CUSTOMER_ADD_DATA que envía los clientes a OneConnect. |

<a id="sxci"></a>

## Implementaciones de BAdI clásicas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONBA_LE_SHIPMENT` | BADI for shipment deletion - One Connect | BAdI BADI_LE_SHIPMENT | Implementación activa del BAdI BADI_LE_SHIPMENT que informa de los transportes borrados. |
| `ZONBA_MB_DOCUMENT_BA` | Implementation for Inventory Mgmt One Connect | BAdI MB_DOCUMENT_BADI | Implementación activa del BAdI MB_DOCUMENT_BADI que envía los documentos de material. |
| `ZONBI_BDCP_BEFORE_WR` | Implementacion BDCP_BEFORE_WRITE | BAdI BDCP_BEFORE_WRITE | Implementación activa del BAdI BDCP_BEFORE_WRITE que envía los datos modificados de materiales, clientes y direcciones. |
| `ZONBI_PURCHDOC_POST` | OneConnect Purchase Order Real Time | BAdI ME_PURCHDOC_POSTED | Implementación activa del BAdI ME_PURCHDOC_POSTED que envía los documentos de compra. |

<a id="sicf"></a>

## SICF

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `CED10048       5DD272FF627679BF7D1BFC645` |  |  | Nodo ICF de un servicio OData de datos de extractores, atendido por el manejador de SAP Gateway. |
| `CED10048       93CBE2D258F39F72D4A0AF9C2` |  |  | Nodo ICF de un servicio OData de datos de extractores, atendido por el manejador de SAP Gateway. |
| `CED10049       3B233485C2E0472EE6E218642` |  |  | Nodo ICF de un servicio OData de datos de extractores, atendido por el manejador de SAP Gateway. |
| `CED10049       45FF7CF2E213501C623A2E5CB` |  |  | Nodo ICF de un servicio OData de datos de extractores, atendido por el manejador de SAP Gateway. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Microsoft y Excel son marcas del grupo de empresas Microsoft. SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de Microsoft Corporation ni de SAP SE, ni está afiliada a ninguna de ellas.
