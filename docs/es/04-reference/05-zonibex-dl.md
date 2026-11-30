[English](../../en/04-reference/05-zonibex-dl.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_DL — Envío de datos por tablas configuradas, alias de campos y customizing

`ZONIBEX_DL` es el núcleo del envío de datos en la versión para SAP ECC de OneConnect Data Modeler. Lee los datos de cada proceso de negocio desde las tablas configuradas en el customizing, arma un documento JSON y lo envía a OneConnect por HTTP. También contiene las tablas y pantallas de customizing, los alias de campos, los logs, los programas de envío bajo demanda, el customizing de extractores BW y las mejoras que disparan el envío en tiempo real. `ZONIBEX_BW` necesita este paquete.

## Qué hace

- **Motor de envío.** `ZONCL_ONECONNECT_PROCESS` lee los datos de un proceso de negocio (ventas, compras, inventario, finanzas, datos maestros, RR. HH., precios o cualquier tabla) y los envía, escribiendo el resultado en los logs. `ZONCL_JSON_DOCUMENT` arma el documento JSON y lo envía al destino HTTP definido en SM59. `ZONCL_ONECONNECT_VALUES` y el grupo de tipos `ZONEC` contienen las constantes. El módulo de funciones `ZONFM_ONE_CONNECT` es la entrada principal del envío, y `ZONFM_ONE_CONNECT_COMMIT` lo ejecuta en la tarea de actualización.
- **Envío en tiempo real.** Implementaciones de BAdI, clases y mejoras envían los datos cuando se guardan en SAP: documentos de material, pedidos y solicitudes de oferta de compra, clientes, órdenes de producción, datos maestros modificados (punteros de modificación) y transportes borrados. Consulte la tabla de objetos SAP más abajo.
- **Documentos borrados.** El grupo de funciones `ZONFG_OC_DELETION` informa a OneConnect de los documentos borrados (como pedidos de venta y entregas), usando la estructura de borrado `ZONST_DELETION`.
- **Mensajes de salida.** El informe `ZONRE_OUTPUT_RELEASE` inicia el procesamiento de los mensajes de salida pendientes de pedidos de venta, entregas y facturas (programa `RSNAST00`), y el módulo de funciones `ZONFM_JSON_ONEC` envía como JSON el documento de un registro de mensaje de salida. El programa de proceso que une ambos no está disponible en esta edición.
- **Envío bajo demanda.** `ZONRE_ONI_HIST_SPL` envía los datos transaccionales o maestros de un proceso de negocio, seleccionados por clase de documento, fechas y filtros. `ZONRE_ONI_HIST_SPL_HR` envía datos maestros de RR. HH. y estructura organizativa. `ZONRE_SEND_CUSTOM_TABLE` envía los datos de cualquier tabla seleccionados con una condición de consulta.
- **Extractores BW.** Las tablas de abajo contienen el customizing, los campos clave y los filtros de selección de los extractores BW (DataSources), y `ZONRE_ONE_EXT_FILTERS` marca un campo de un extractor como campo de selección. Cuatro nodos ICF pertenecen a un servicio OData de datos de extractores, atendido por el manejador de SAP Gateway.
- **Customizing.** Las tablas de abajo se mantienen con transacciones SM30 y con la pantalla `ZONPG_ONEC_CUSTOMIZING`, que define el objeto de documento de modificación de un proceso y sus tablas. `ZONRE_DATALAKE` abre el customizing de conexión, procesos y parámetros. `ZONRE_ONEC_FILLT` carga las entradas de customizing por defecto.
- **Alias de campos.** `ZONRE_ONE_FILL_ALIAS` propone alias legibles según los textos de cada elemento de datos, con modo de prueba. `ZONRE_DELETE_COLUMNS` elimina los campos que no existen en la versión de SAP. La vista `ZONTA_ALIAS_FULL` muestra los alias de campos junto con el alias de su tabla.
- **Logs.** `ZONRE_ONI_DISPLAY_LOG` muestra el log de aplicación, filtrado por fecha, tabla, clave y tipo de mensaje. `ZONRE_ONI_DISP_LONG_LOG` muestra el log detallado de envíos con el mensaje y la respuesta recibida. `ZONRE_DELETE_LOGS` borra las entradas anteriores a los días de retención indicados. Los mensajes están en la clase de mensajes `ZON_CL_DL`.
- **Objeto de negocio.** El tipo de objeto de negocio `ZBUSBOM` (lista de materiales) tiene categoría y número como clave.

## Puntos de entrada

| Transacción o programa | Propósito |
|---|---|
| `ZONT_DATALAKE` (`ZONRE_DATALAKE`) | Abre el menú de customizing de conexión, procesos y parámetros. |
| `ZONT_ONEC_CUS` (`ZONPG_ONEC_CUSTOMIZING`) | Mantiene el customizing de un proceso de negocio y sus tablas. |
| `ZONT_ONEC_FILLT` (`ZONRE_ONEC_FILLT`) | Carga las entradas de customizing por defecto de OneConnect. |
| `ZONT_DATALAKE_V` | Mantiene el customizing general por proceso de negocio. |
| `ZONT_DATALAKE_O` | Mantiene los procesos de negocio disponibles para cada objeto de documento de modificación. |
| `ZONT_DATALAKE_T` | Mantiene las tablas y los campos clave que se envían por proceso. |
| `ZONT_DATALAKE_K` | Mantiene la tabla de parámetros del envío de datos. |
| `ZONT_DATALAKE_A` | Mantiene la tabla de alias de tablas. |
| `ZONT_DATALAKE_C` | Mantiene la tabla de alias de campos. |
| `ZONT_DATALAKE_M` | Mantiene el customizing de los extractores BW. |
| `ZONT_DATALAKE_E` | Mantiene los campos clave de los extractores BW. |
| `ZONT_DATALAKE_F` | Mantiene los filtros de selección de los extractores BW. |
| `ZONT_ALIAS` (`ZONRE_ONE_FILL_ALIAS`) | Propone alias legibles de campos según los textos de cada elemento de datos y los guarda. |
| `ZONRE_DELETE_COLUMNS` | Elimina de la tabla de alias los campos que no existen en la versión de SAP. |
| `ZONT_HIST_DL` (`ZONRE_ONI_HIST_SPL`) | Envía a OneConnect, bajo demanda, los datos transaccionales o maestros de un proceso de negocio. |
| `ZONT_HIST_DL_HR` (`ZONRE_ONI_HIST_SPL_HR`) | Envía a OneConnect, bajo demanda, los datos maestros de RR. HH. y la estructura organizativa. |
| `ZONT_ANY_TABLE` (`ZONRE_SEND_CUSTOM_TABLE`) | Envía a OneConnect los datos de cualquier tabla, seleccionados con una condición de consulta. |
| `ZONRE_OUTPUT_RELEASE` | Inicia el procesamiento de los mensajes de salida pendientes de pedidos de venta, entregas y facturas. |
| `ZONE_CONECT_SOLUTION` (`ZONIN_EXT_ONE_CONNECT`) | Abre una pantalla con un botón al envío manual de datos; su botón del verificador de extractores no está disponible en esta edición. |
| `ZONT_BWE_ADDF` (`ZONRE_ONE_EXT_FILTERS`) | Marca un campo de un extractor BW como campo de selección. |
| `ZONT_ONEC_LOG` (`ZONRE_ONI_DISPLAY_LOG`) | Muestra las entradas del log de aplicación de OneConnect. |
| `ZONT_LONGLOG` (`ZONRE_ONI_DISP_LONG_LOG`) | Muestra el log detallado de envíos con la respuesta recibida. |
| `ZONTR_DELETELOG` (`ZONRE_DELETE_LOGS`) | Borra las entradas antiguas de los logs de envío. |

## Tablas

| Tabla | Función | Tipo |
|---|---|---|
| `ZONTA_CUST_DL` | Customizing por proceso de negocio y objeto de documento de modificación: registros por paquete, reintentos de bloqueo, tiempo de espera y días de conservación del log. | configuración (contenido base) |
| `ZONTA_OBJ_DL` | Procesos de negocio disponibles para cada objeto de documento de modificación, con su tipo de dato (transaccional o maestro). | configuración |
| `ZONTA_DATA_LAKE` | Tablas y campos clave que se envían por proceso de negocio y objeto de documento de modificación, con prioridad y fecha de última sincronización. | configuración (contenido base) |
| `ZONTA_DL_PARAM` | Parámetros del envío de datos, como uso de alias, destino, clases de condición de precio y opciones de log. | configuración |
| `ZONTA_DL_ALIAS` | Alias de negocio de cada tabla, enviado como nombre de la entidad cuando los alias están activos. | configuración (contenido base) |
| `ZONTA_DL_COLUMNS` | Alias de negocio de cada campo de cada tabla, usado cuando los alias están activos. | configuración (contenido base) |
| `ZONTA_KDOC_CUST` | Customizing del formato KDOC: tablas de cada nivel, su tabla padre y sus claves. | configuración |
| `ZONTA_CUST_DLEXT` | Customizing por extractor BW: cantidad de registros de cada paquete enviado. | configuración |
| `ZONTA_DL_EXTFILT` | Campo de selección de cada extractor BW e indicación de si filtra por fecha o por período fiscal. | configuración |
| `ZONTA_DL_EXTKEY` | Campos clave de cada extractor BW. | configuración |
| `ZONTA_LOG_CON` | Log de conexión: hora de inicio y fin de cada envío por proceso y objeto de documento de modificación. | log |
| `ZONTA_LOG_EXT` | Log detallado de envíos: mensaje, código de retorno y respuesta de cada tabla y clave enviadas. | log |
| `ZONTA_INVENTORY` | Datos de documentos de material, con clave por material, centro y almacén. | datos de aplicación |
| `ZVBAK` | Totales de pedidos de venta (número de documento, valor neto, precio neto, peso bruto e impuesto). | datos de aplicación |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `BDCP_BEFORE_WRITE` | BAdI | Envía un material, cliente o dirección de cliente modificado cuando se escribe su puntero de modificación. |
| `MB_DOCUMENT_BADI` | BAdI | Envía cada documento de material en tiempo real al contabilizar movimientos de mercancías. |
| `ME_PURCHDOC_POSTED` | BAdI | Envía en tiempo real el pedido o la solicitud de oferta al contabilizarlos. |
| `CUSTOMER_ADD_DATA` | BAdI | Envía un cliente al guardarlo y genera su evento de creación o modificación. |
| `WORKORDER_UPDATE` | BAdI | Envía la orden de producción al crearla o modificarla. |
| `BADI_LE_SHIPMENT` | BAdI | Informa de los transportes y posiciones de transporte borrados en SAP. |
| `NAST` | Tabla (control de salidas) | Se lee para encontrar los mensajes de salida pendientes y el documento de cada uno. |
| `DDIF_FIELDINFO_GET` | Módulo de funciones | Lee las definiciones de tablas y campos que alimentan los alias de campos. |
| `CL_HTTP_CLIENT` | Clase | Envía el documento JSON al destino HTTP definido en SM59. |
| `BAL_LOG_MSG_ADD` | Módulo de funciones | Escribe mensajes en el log de aplicación. |
| `/IWFND/CL_SODATA_HTTP_HANDLER` | Clase | Manejador HTTP de los nodos del servicio OData de datos de extractores. |
| `VBAK`, `LIKP`, `EKKO`, `VTTK`, `TVARVC` | Tablas | Se leen para seleccionar los documentos a enviar y para leer valores configurados. |

## Manuales de uso relacionados

- Parámetros de customizing: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md)
- Creación de entidades y customizing principal: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- Ejecución de entidades en modo batch: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md)
- Trabajo con la entidad ANY: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md)
- Envío de tablas Z con ABAP clásico: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md)
- Personalización del endpoint (SM59): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- Configuración y revisión de logs: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Objetos de este paquete que usa el Data Modeler](06-object-list/zonibex-dl.md)

← Anterior: [ZONIBEX_BW](04-zonibex-bw.md) · Siguiente: [Lista de objetos](06-object-list/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
