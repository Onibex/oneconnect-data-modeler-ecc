[English](../../en/02-installation/02-post-installation.md) · **Español** | [↑ Instalación](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Pasos posteriores a la importación

abapGit trae los objetos de desarrollo. Los ajustes siguientes se guardan en tablas estándar de SAP o no son transportables, así que se hacen en cada sistema. Configure solo las partes que piense usar. Los manuales enlazados están en inglés.

## 1. Destino RFC

OneConnect Data Modeler hace sus llamadas HTTP mediante un destino RFC tipo G, mantenido en `SM59`. Créelo siguiendo [Endpoint customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md). Si quiere un endpoint principal y otro secundario, lea también [High availability](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md). Escriba el nombre del destino en el parámetro `RFC_DESTINATION` (paso 2).

Si el parámetro `RFC_DESTINATION` (paso 2) no está definido, el Data Modeler envía por un destino llamado `ONIBEX_KDOCS`. Dé ese nombre a su destino o defina el parámetro.

## 2. Parámetros

La tabla `ZONTA_OC_PARAM` define cómo se envían los datos. Ábrala desde la transacción `ZONT_ONECM`: menú **Execution** y luego **Parameter Table**. El manual [Customizing parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) explica cada uno. Antes de enviar nada, ajuste al menos estos:

| Parámetro | Valor a poner | Para qué sirve |
|---|---|---|
| `RFC_DESTINATION` | El nombre de su destino RFC del paso 1 | Endpoint que recibe los datos |
| `SYSID` | `X` | Envía el ID del sistema junto con los datos |
| `SYSTEM_OPEN` | `X` | Permite que cualquier usuario cree, modifique y elimine entidades. En blanco significa cerrado: los usuarios solo pueden ejecutar entidades existentes |
| `TRANSMISSION_MEDIUM` | `T` | Envía los datos en modo tabla |
| `USE_ALIAS` | `X` | Envía alias de tablas y columnas en lugar de nombres técnicos |
| `TAG2` | Una etiqueta de su versión de SAP | Identifica la versión de SAP en cada entidad |
| `TAG3` | Su número de mandante | Identifica el mandante en cada entidad |

Los valores incorrectos afectan directamente la extracción en tiempo real. Guarde los cambios en una orden de transporte.

## 3. Rangos de números

abapGit importa sin intervalos los dos objetos de rango de números: `ZONR_ENTIT` para entidades y `ZONR_COL_A` para columnas. Defina los intervalos en `SNRO` según [Configuring ID ranges](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md). Mientras no existan, crear una entidad se detiene con el mensaje "PLEASE CONFIGURE Z RANGE".

## 4. Logs de aplicación

El objeto de log de aplicación de OneConnect es `ZONI_OC`. Defínalo en `SLG0` junto con los subobjetos de la tabla: uno para cada dominio de negocio, y los técnicos (marcados con \*). Para leer el log, use la transacción `ZONT_OC_LOG`; vea [Configuring and reviewing logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md).

| Subobjeto | Descripción |
|---|---|
| `ANY`\* | ANY |
| `ASSET ACCOUNTING / M` | Asset Accounting / Management |
| `BTE_EVENT`\* | BTE Events |
| `CUSTOMER SERVICE` | Customer Service |
| `ENVIRONMENT, HEALTH` | Environment, Health & Safety |
| `EXTENDED WAREHOUSE M` | Extended Warehouse Management |
| `FETCH_LOG`\* | Log of send again json |
| `FINANCE` | FINANCE |
| `FORECAST TO PLAN` | Forecast To Plan |
| `GOVERNANCE, RISK & C` | Governance, Risk & Compliance |
| `HIRE TO RETIRE` | Hire To Retire |
| `HUMAN CAPITAL MANAGE` | HUMAN CAPITAL MANAGEMENT |
| `INVENTORY MANAGEMENT` | INVENTORY MANAGEMENT |
| `JSON_SEND`\* | SAVE JSON SEND IN LOG |
| `LEAD TO CASH` | Lead To Cash |
| `MAKE TO ORDER / MAKE` | Make To Order / Make To Stock |
| `ORDER TO CASH` | ORDER TO CASH |
| `ORGANIZATIONAL STRUC` | ORGANIZATIONAL STRUCTURE |
| `PLANT MAINTENANCE` | PLANT MAINTENANCE |
| `PLANT TO PRODUCE` | PLANT TO PRODUCE |
| `PROCESS_LOG`\* | Process Log |
| `PROCURE TO PAY` | Procure To Pay |
| `PRODUCT LIFECYCLE MA` | Product Lifecycle Management |
| `PROJECT SYSTEM` | Project System |
| `QUALITY MANAGEMENT` | Quality Management |
| `RAP_EVENT`\* | Rap Events |
| `RECORD TO REPORT (R2` | Record To Report (R2R) |
| `SALES & OPERATIONS P` | Sales & Operations Planning |
| `SUPPLY CHAIN MANAGEM` | Supply Chain Management |
| `TREASURY & RISK MANA` | Treasury & Risk Management |
| `WAREHOUSE MANAGEMENT` | Warehouse Management |

El envío por tablas configuradas (`ZONIBEX_DL`) escribe en un segundo objeto de log de aplicación, `ZONE_CONNECT`, con un subobjeto por proceso de envío:

| Subobjeto | Descripción |
|---|---|
| `ACCOUNT` | Account data |
| `ACCT_DOC_AUTOMATIC` | Accounting Documents |
| `ACCT_DOC_CUSTOMER` | Customer Accounting Documents |
| `ACCT_DOC_SUPPLIER` | Supplier Accounting Documents |
| `ANY`\* | Any Record |
| `BILL_OF_MATERIALS` | Bill of Materials Data |
| `COST_CENTER` | Cost Center Data |
| `CUSTOMER` | Customer Data |
| `INVENTORY` | Inventory Data |
| `INVENTORY_INI` | Inventory First load |
| `MATERIAL` | Material Data |
| `PREQUISITION` | Purchase requisition Data |
| `PRODUCTION` | Production Data |
| `PROFIT_CENTER` | Profit Center Data |
| `PURCHASE` | Purchase order Data |
| `ROUTINGS` | Routing Data |
| `SALES` | Sales Data (Order, Contract, Quotation, Delivery, Invoice) |
| `SHIPMENT` | Shipment Data |
| `VENDOR` | Vendor Data |
| `WORK_CENTER` | Work Center Data |

## 5. Business Transaction Events (FI)

Los eventos en tiempo real de Contabilidad Financiera usan Business Transaction Events. En `FIBF`, cree el producto de cliente `ZOCBTE` y actívelo. Después registre estos módulos de función como módulos de proceso:

| Proceso | Módulo de función |
|---|---|
| `00001030` | `ZONFM_PROCESS_00001030` |
| `00001050` | `ZONFM_PROCESS_00001050` |

Para ampliar: [SAP FI module – BTE events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) y [how to configure and trigger real-time events using SAP BTE](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte).

## 6. Enlaces de eventos

Los eventos BOR y de clase llegan a OneConnect mediante enlaces de tipo de evento (`SWE2`). El receptor es el administrador de colas de OneConnect: un módulo de función para los tipos de objeto BOR y una clase para los eventos de clases ABAP. Cree los enlaces solo para los objetos que vaya a enviar. La tabla muestra los enlaces del sistema de origen.

| Categoría de objeto | Tipo de objeto | Evento | Tipo de receptor | Módulo o clase receptora |
|---|---|---|---|---|
| BO | `BKPF` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BSEG` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `ASSIGNED` | `ONECONNECT_ASSIGNED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `VIEWCREATED` | `ONECONNECT_VIEWCREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `ZCHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `ASSIGNED` | `WS90000005` | `SWW_WI_CREATE_VIA_EVENT_IBF` |
| BO | `BUS2007` | `CHANGEVAPLZ` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `COMPLETED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `COMPLETED` | `ONECONNECT_COMPLETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `CREATED` | `WS90000005` | `SWW_WI_CREATE_VIA_EVENT_IBF` |
| BO | `BUS2007` | `FINCONFIRMED` | `ONECONNECT_FINCONFIRMED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `RELEASED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `RELEASED` | `WS90000005` | `SWW_WI_CREATE_VIA_EVENT_IBF` |
| BO | `BUS2017` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `DELETED` | `ONECONNECT_DELETE` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2045` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2045` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2116` | `MAXDIFFERENCEEXCEEDED` | `ONECONNECT_MAXDIFFERENCEEXCEEDED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFB1` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFM1` | `BLOCKEDFORPURCHORG` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `CHANGED` | `ONECONNECT_CHANGED2` | `ZONFM_BUS2032_FROM_LIKP` |
| BO | `LIKP` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `CREATED` | `ONECONNECT_CREATED2` | `ZONFM_BUS2032_FROM_LIKP` |
| BO | `LIKP` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `MDMLFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `VBRK` | `ASSIGNED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `VBRK` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS0015` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS0015` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1011` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1031_2` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1031_2` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS2075` | `CREATED_Z` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEPR` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_COND_PRICE` |
| BO | `ZBUSONEPR` | `UPDATE` | `ONECONNECT_CHANGED` | `ZONFM_COND_PRICE` |
| BO | `ZBUSONNECT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONNECT` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `DELETED` | `ONECONNECT_DELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMCHANGED` | `ONECONNECT_ITEMCHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMCREATED` | `ONECONNECT_ITEMCREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMDELETED` | `ONECONNECT_ITEMDELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_CO_WF_PRODUCTION_ORDER` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_CO_WF_PRODUCTION_ORDER` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MDM_PRD_EVENTS` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MM_PUR_WF_OBJECT_PO` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MM_PUR_WF_OBJECT_PO` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MMIM_MATDOC_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `DELETED` | `ONECONNECT_DELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_SD_BIL_BD_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_SD_BIL_BD_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |

BO significa tipo de objeto BOR y CL significa clase ABAP. Los tipos de receptor que empiezan por `WS` inician una plantilla de workflow (vea el paso 8). Como contexto, vea [Business events overview](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md). Los eventos de cada módulo están en los [Manuales de uso](../03-user-manuals/README.md).

## 7. Transacciones y autorizaciones

Asigne a sus usuarios las transacciones y autorizaciones indicadas en [SAP transactions and roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md).

## 8. Opcional: plantilla de workflow

Con `PFTC` también se puede crear una plantilla de workflow (tarea de tipo WS) que dispare el envío basado en eventos. Detalles en [PFTC transaction – create and configure workflow events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events).

← Anterior: [Importar los paquetes con abapGit](01-import-with-abapgit.md) · Siguiente: [Manuales de uso](../03-user-manuals/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
