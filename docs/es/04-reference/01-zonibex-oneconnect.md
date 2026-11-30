[English](../../en/04-reference/01-zonibex-oneconnect.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_ONECONNECT — Modelado, envío y registro de datos (núcleo)

Este es el paquete núcleo de OneConnect Data Modeler. Permite definir data products (entidades) a partir de tablas SAP, generar sus estructuras y enviar sus datos a OneConnect, en jobs por lotes o como eventos en tiempo real. También contiene las tablas de customizing, las variantes y filtros, la configuración de destinos y los registros de procesamiento.

## Qué hace

- **Modelado de entidades.** La aplicación principal `ZONPG_ONECONNECT_CUST_EXE` (transacción `ZONT_ONECM`) define, copia, ejecuta, exporta y transporta entidades, con sus tablas, relaciones de join, columnas, autorizaciones, conversiones y variantes. La clase `ZONCL_OC_CUSTOMIZING` apoya las pantallas.
- **Objetos generados.** Unos programas regeneran los objetos creados para cada entidad (`ZONPG_REGENERATE_ALL`), eliminan todas las entidades junto con sus objetos generados (`ZONPG_ONECONNECT_DELALL`) y cambian el sistema de origen y el responsable de los objetos del repositorio (`ZONPG_ONECONNECT_REORG`). Los cambios se registran en una orden de transporte.
- **Lectura y envío de datos.** `ZONCL_FETCH_DATA` y `ZONCL_FETCH_DATA_V2` son los puntos de entrada que leen los datos de una entidad, construyen el mensaje JSON y lo envían al destino configurado. Los manejadores `ZONCL_OC_BASE_HANDLER`, `ZONCL_OC_TABLE_HANDLER`, `ZONCL_OC_KDOC_HANDLER` y `ZONCL_OC_ANY_HANDLER` siguen la interfaz `ZONIF_OC_DATA_HANDLER` para el modo tabla, el modo documento y las entidades definidas sobre cualquier tabla. El envío usa los destinos HTTP definidos en SM59, con un destino primario y uno secundario para conmutación por falla.
- **Envío por lotes.** `ZONPG_OC_ANY_UI` (`ZONT_BATCH_ENTITY`) selecciona los datos y lanza un job en segundo plano. `ZONPG_OC_ANY_ENTITY` (`ZONT_ENTITY_ANY`) calcula las claves raíz e inicia un job de trabajo por tabla (`ZONPG_OC_ANY_WORKER`). `ZONPG_ONECONNECT_BATCH` ejecuta un envío a partir de una selección o variante guardada. Los grupos de funciones `ZONFG_ONE_CONNECT_BATCH` y `ZONFG_ONE_CONNECT_OPENCURS` envían paquetes de datos en segundo plano. El estado de los jobs se guarda en `ZONTA_OC_BATCH`.
- **Programas por documento.** `ZONPG_SALES_WORKER`, `ZONPG_BILLING_WORKER` y `ZONPG_JOURNAL_ENTRY_WORKER` envían, en paquetes, documentos de ventas, de facturación y contables seleccionados por número o fecha. `ZONPG_ONECONNECT_A_TABLES` carga desde un archivo tablas de condiciones de precio y envía sus registros.
- **Eventos en tiempo real.** `ZONCL_QUEUE_MANAGER` y el módulo de función de la cola, en `ZONFG_ONE_CONNECT_BATCH`, reciben eventos de negocio y disparan el envío automático de la entidad correspondiente. Los eventos provienen de tipos de objeto BOR, objetos de documentos de modificación, implementaciones de BAdI y enhancements (vea la tabla siguiente).
- **Variantes y filtros.** `ZONCL_DYNAMIC_INTERPRETER` resuelve los valores dinámicos de fecha, hora y variables que se usan en los filtros de selección.
- **Registros y reenvío.** `ZONRE_OC_DISPLAY_LOG` muestra el registro de procesamiento de OneConnect. `ZONRE_OC_DELETE_LOG` elimina registros de aplicación antiguos y, opcionalmente, las tablas de ejecuciones y de registros enviados. Cada ejecución se anota en `ZONTA_OC_EXLOG`, y los registros guardados para reenviar están en `ZONTA_OC_FETCH_R` y `ZONTA_OC_FETCHRP`. `ZONCL_JSON_SAVE_LOG` lee los parámetros que deciden si los mensajes JSON se guardan en el registro.
- **Metadatos.** `ZONRE_OC_SYNCH_METADATA` descarga, previsualiza o envía los metadatos del modelo de datos de las entidades seleccionadas. `ZONCL_UI2_CL_JSON` convierte datos ABAP a JSON y viceversa.
- **Monitor de eventos.** `ZONRE_OC_CONFIG_EVENT_CHECK` muestra si cada evento está completamente configurado en SAP y permite agregar los ajustes que falten.
- **Extensión con código propio.** La interfaz `ZONIF_CODE` y la clase de ejemplo `ZONCL_SAMPLE_CODE` muestran cómo enviar datos propios a OneConnect desde código personalizado.
- **Datos de RR. HH.** `ZONFG_ONE_CONNECT_HCM` envía a OneConnect datos de personal y de la estructura organizativa de SAP HCM.
- **Objetos de mantenimiento.** Los grupos de funciones `ZONFG_ONECONNECT`, `ZONFG_DOMAINS`, `ZONFG_OC_FETCH` y `ZFG_OC_OTY_STR` ofrecen los diálogos de mantenimiento de tablas. El cluster de vistas `ZONT_INTCUST` agrupa las tablas de customizing. Los objetos de rango de números `ZONR_ENTIT` y `ZONR_COL_A` asignan los ID de entidades y de definiciones de columna. La clase de mensajes `ZON_CL_OC` contiene los mensajes de las pantallas y clases de customizing.

### Orígenes de eventos en tiempo real

| Origen | Objetos | Evento |
|---|---|---|
| Tipos de objeto BOR | `ZBUSONNECT`, `ZBUSONEPR`, `ZBUS2075` | Se crean, modifican o eliminan documentos de costos de transporte, condiciones de precio y órdenes internas |
| Implementaciones de BAdI clásicas | `ZCL_IM_ONCONN_EVENT_BILL`, `ZCL_IM_ONCONN_EVENT_GM` | Documentos de facturación y documentos de material |
| Enhancements | `ZONCONN_EI_MATERIAL_DOCUMENT`, `ZONEI_INTERNAL_ORDER` | Contabilización de documentos de material y grabación de órdenes internas |
| Objetos de documentos de modificación | `ZONCONNBILL` | Se registran los cambios de facturación |

## Puntos de entrada

| Transacción o programa | Propósito |
|---|---|
| `ZONT_ONECM` (`ZONPG_ONECONNECT_CUST_EXE`) | Pantalla principal para definir y mantener entidades, relaciones y variantes |
| `ZONT_VARIANT` (`ZONPG_ONECONNECT_CUST_EXE`) | Abre la pantalla de variantes del programa principal |
| `ZONT_BATCH_ENTITY` (`ZONPG_OC_ANY_UI`) | Selecciona una entidad y sus datos y los envía como job en segundo plano |
| `ZONT_ENTITY_ANY` (`ZONPG_OC_ANY_ENTITY`) | Envía una entidad por lotes, un job por tabla |
| `ZONT_SALES_BATCH` (`ZONPG_SALES_WORKER`) | Envía documentos de ventas seleccionados por número o fecha |
| `ZONT_BILL_BATCH` (`ZONPG_BILLING_WORKER`) | Envía documentos de facturación seleccionados por número o fecha |
| `ZONT_JOURNAL` (`ZONPG_JOURNAL_ENTRY_WORKER`) | Envía documentos contables seleccionados por sociedad, ejercicio, número o fecha |
| `ZONT_A_TABLE` (`ZONPG_ONECONNECT_A_TABLES`) | Carga un archivo de tablas de condiciones de precio y envía sus registros |
| `ZONT_OC_SYNCH_META` (`ZONRE_OC_SYNCH_METADATA`) | Descarga, previsualiza o envía los metadatos del modelo de datos |
| `ZONT_OC_LOG` (`ZONRE_OC_DISPLAY_LOG`) | Muestra el registro de procesamiento, filtrado por fecha, tabla, clave, usuario, código de mensaje y resultado |
| `ZONT_REPRO` | Reprocesa mensajes JSON |
| `ZONT_OC_PARAM` | Mantiene la tabla de parámetros `ZONTA_OC_PARAM` |
| `ZONT_INTCUST` | Mantiene las tablas de customizing mediante el cluster de vistas |
| `ZONT_REGEN_ALL` (`ZONPG_REGENERATE_ALL`) | Regenera los objetos de todas las entidades |
| `ZONT_DELETE` (`ZONPG_ONECONNECT_DELALL`) | Elimina todas las entidades, opcionalmente con sus tablas generadas |
| `ZONT_OC_CONVERT` (`ZONPG_CONVERT_COLUMNS`) | Pasa las definiciones de columnas de las entidades existentes a la tabla de columnas más reciente |
| `ZONT_OC_DELMEM` (`ZONPG_ONECONNECT_DELETE_MEM`) | Limpia los registros de envíos por lotes y las áreas de memoria que usaron |
| `ZONT_REORG` (`ZONPG_ONECONNECT_REORG`) | Cambia el sistema original y el responsable de los objetos del repositorio indicados |
| `ZONPG_ONECONNECT_BATCH` | Programa de job que ejecuta un envío a partir de una selección o variante guardada |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor de la configuración de eventos |
| `ZONRE_OC_DELETE_LOG` | Elimina registros antiguos, con opción de ejecución de prueba |

## Tablas

| Tabla | Función | Tipo |
|---|---|---|
| `ZONTA_OBJ_OC` | Define cada entidad: dominio, proceso de negocio, tipo, evento, etiquetas y número de registros | configuración |
| `ZONTA_OC_COLUMNS` | Campos seleccionados por tabla en una entidad, con indicadores de clave, selección y descripción | configuración |
| `ZONTA_OC_COL_ALL` | Campos de las tablas de una entidad por ID de columna, con alias e indicadores de clave | configuración |
| `ZONTA_OC_CONV` | Conversión de los valores de campo de una columna de la entidad | configuración |
| `ZONTA_OC_DDIC` | Objetos del diccionario de datos que forman una entidad | configuración |
| `ZONTA_OC_ANYALIA` | Alias de una tabla usada por una entidad definida sobre cualquier tabla | configuración |
| `ZONTA_RELATIONS` | Cómo se unen las tablas de una entidad: campos, tipo de join, secuencia y nivel | configuración |
| `ZONTA_OC_ENDP` | Destinos a los que se envía una entidad, con medio y tipo de transmisión | configuración |
| `ZONTA_OC_AUTH` | Objeto de autorización y valores de campo que se verifican para una entidad | configuración |
| `ZONTA_OC_OTY_STR` | Estructura que se lee y opciones de cada tipo de objeto de negocio | configuración |
| `ZONTA_OC_VARIANT` | Variantes de una entidad: tipo de variable, valor dinámico y desplazamientos por campo | configuración |
| `ZONTA_OC_VAR_IT` | Valores de rango entero de un elemento de variante | configuración |
| `ZONTA_OC_FILTERS` | Condiciones de selección por variante, tabla y campo | configuración |
| `ZONTA_OC_FRANGES` | Rangos de selección (signo, opción, inferior, superior) por variante, tabla y campo | configuración |
| `ZONTA_OC_EVENTS` | Objetos de documentos de modificación y tipos de objeto de negocio disponibles como eventos | configuración (contenido base) |
| `ZONTA_DOMAINS` | Dominios que agrupan las entidades, con descripción por idioma | configuración (contenido base) |
| `ZONTA_DATAPRODC` | Clasificación de data products por prefijo de proceso, módulo, submódulo, solución y línea de negocio | configuración (contenido base) |
| `ZONTA_OC_PARAM` | Parámetros generales de OneConnect: nombre, clase, signo, opción y valores | configuración (contenido base) |
| `ZONTA_OC_RESERV` | Palabras reservadas que no pueden usarse como nombres | configuración (contenido base) |
| `ZONTA_OC_VARDYN` | Valores de fecha dinámicos para variantes, con descripción, ventana e indicador de opción | configuración (contenido base) |
| `ZONTA_OC_EXLOG` | Un registro por ejecución de envío: dominio, entidad, tamaño, solicitudes, modo, duración, fecha, hora y usuario | log |
| `ZONTA_OC_FETCH_R` | Cabecera de cada registro guardado para reenviar: dominio, entidad, evento, estado, usuario y fechas | datos de aplicación |
| `ZONTA_OC_FETCHRP` | Contenido JSON y estado de cada registro guardado para reenviar | datos de aplicación |
| `ZONTA_OC_BATCH` | Jobs en segundo plano creados para enviar una entidad por lotes, con su estado | control de jobs |
| `ZONTCONNECTBATCH` | Tabla de cluster que conserva en memoria las condiciones de selección de los envíos por lotes | temporal |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `MB_DOCUMENT_BADI` | BAdI | La contabilización de un documento de material genera un evento para OneConnect |
| `SD_CIN_LV60AU02` | BAdI | La creación y los cambios de documentos de facturación se registran como documentos de modificación |
| `SAPMKAUF` (form `SICHERN`) | Enhancement implícito | Al grabar una orden interna se genera un evento |
| `BUS2075` | Tipo de objeto BOR | Órdenes internas; el subtipo `ZBUS2075` agrega el evento `CREATED_Z` |
| `SWE_EVENT_CREATE` | Módulo de función | Genera eventos BOR |
| `JOB_OPEN`, `JOB_CLOSE` | Módulos de función | Crean los jobs en segundo plano del envío por lotes |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE`, `BAL_DB_SEARCH` | Módulos de función | Escriben y leen el registro de aplicación de OneConnect (objeto de log `ZONI_OC`) |
| `CL_HTTP_CLIENT` | Clase | Envía los mensajes JSON a los destinos definidos en SM59 |
| `RFCDES` | Tabla | Comprueba que el destino configurado exista |
| `DDIF_TABL_PUT`, `DDIF_TABL_ACTIVATE`, `DDIF_TTYP_PUT`, `DDIF_TTYP_ACTIVATE` | Módulos de función | Crean y activan las tablas y tipos de tabla generados para una entidad |
| `DDIF_FIELDINFO_GET`, `DD03L`, `DD02L` | Módulo de función, tablas | Leen las definiciones de tablas y campos |
| `TR_TADIR_INTERFACE`, `TRINT_ORDER_CHOICE`, `RS_CORR_INSERT`, `TR_APPEND_TO_COMM_OBJS_KEYS` | Módulos de función | Registran en una orden de transporte los objetos generados y eliminados |
| `FREE_SELECTIONS_INIT`, `FREE_SELECTIONS_DIALOG` | Módulos de función | Construyen pantallas de selección dinámica |
| `CDHDR`, `CDPOS` | Tablas | Leen documentos de modificación al construir los datos del evento |
| `TVARVC` | Tabla | Lee variables de selección |
| `TBTCO` | Tabla | Lee el estado de los jobs |
| `S_TCODE`, `S_APPL_LOG`, `S_TABU_DIS`, `S_QUERY` | Objetos de autorización | Se verifican en las funciones de customizing y de registros |

## Manuales de uso relacionados

- Creación de entidades y customizing principal: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-modeler-main-customizing-and-entity-creation)
- Ejecución de entidades en modo por lotes: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-modeler-batch)
- Trabajo con la entidad ANY: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-any-entity)
- Parámetros de customizing: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-customizing-parameters)
- Configuración y consulta de registros: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-logs)
- Trabajo con variantes: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-working-with-variants)
- Configuración de rangos de ID: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-configuring-id-ranges)
- Configuración de alta disponibilidad: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-set-up-high-availability-for-one-connect-for-sap)
- Personalización de destinos en SM59: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- Transacciones y roles de SAP: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- Creación y configuración de eventos de workflow: [Help Center](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- [Objetos de este paquete que usa el Data Modeler](06-object-list/zonibex-oneconnect.md)

← Anterior: [Referencia](README.md) · Siguiente: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
