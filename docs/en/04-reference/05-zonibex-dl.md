**English** · [Español](../../es/04-reference/05-zonibex-dl.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_DL — Data sending by configured tables, field aliases and customizing

`ZONIBEX_DL` is the core of the data sending in the SAP ECC version of OneConnect Data Modeler. It reads the data of each business process from the tables configured in customizing, builds a JSON document and posts it to OneConnect over HTTP. It also holds the customizing tables and screens, the field aliases, the logs, the on-demand sending programs, the customizing of BW extractors and the enhancements that trigger real-time sending. `ZONIBEX_BW` needs this package.

## What it does

- **Sending engine.** `ZONCL_ONECONNECT_PROCESS` reads the data of a business process (sales, purchasing, inventory, finance, master data, HR, pricing or any table) and sends it, writing the result to the logs. `ZONCL_JSON_DOCUMENT` builds the JSON document and posts it to the HTTP destination defined in SM59. `ZONCL_ONECONNECT_VALUES` and the type pool `ZONEC` hold the constants. The function module `ZONFM_ONE_CONNECT` is the main entry for sending, and `ZONFM_ONE_CONNECT_COMMIT` runs it in the update task.
- **Real-time sending.** BAdI implementations, classes and enhancements send the data when it is saved in SAP: material documents, purchase orders and requests for quotation, customers, production orders, changed master data (change pointers) and deleted shipments. See the SAP objects table below.
- **Deleted documents.** The function group `ZONFG_OC_DELETION` reports the deleted documents (such as sales orders and deliveries) to OneConnect, using the deletion structure `ZONST_DELETION`.
- **Output messages.** The report `ZONRE_OUTPUT_RELEASE` starts the processing of the pending output messages of sales orders, deliveries and billing documents (program `RSNAST00`), and the function module `ZONFM_JSON_ONEC` sends as JSON the document of an output message record. The processing program that links both is not available in this edition.
- **On-demand sending.** `ZONRE_ONI_HIST_SPL` sends the transactional or master data of a business process, selected by document type, dates and filters. `ZONRE_ONI_HIST_SPL_HR` sends HR master data and organizational structure. `ZONRE_SEND_CUSTOM_TABLE` sends the data of any table selected with a query condition.
- **BW extractors.** The tables listed below hold the customizing, the key fields and the selection filters of the BW extractors (DataSources), and `ZONRE_ONE_EXT_FILTERS` marks a field of an extractor as a selection field. Four ICF nodes belong to an OData service for extractor data, served by the SAP Gateway handler.
- **Customizing.** The tables listed below are maintained with SM30 transactions and with the screen `ZONPG_ONEC_CUSTOMIZING`, which sets the change document object of a process and its tables. `ZONRE_DATALAKE` opens the connection, process and parameter customizing. `ZONRE_ONEC_FILLT` loads the default customizing entries.
- **Field aliases.** `ZONRE_ONE_FILL_ALIAS` proposes readable aliases from the data element texts, with a test mode. `ZONRE_DELETE_COLUMNS` removes the fields that do not exist in the SAP release. The view `ZONTA_ALIAS_FULL` shows the field aliases together with the table alias.
- **Logs.** `ZONRE_ONI_DISPLAY_LOG` shows the application log, filtered by date, table, key and message type. `ZONRE_ONI_DISP_LONG_LOG` shows the detailed send log with the message and the response received. `ZONRE_DELETE_LOGS` deletes the entries older than the retention days entered. The messages are in the message class `ZON_CL_DL`.
- **Business object.** The business object type `ZBUSBOM` (bill of material) has category and number as its key.

## Main entry points

| Transaction or program | Purpose |
|---|---|
| `ZONT_DATALAKE` (`ZONRE_DATALAKE`) | Opens the menu of connection, process and parameter customizing. |
| `ZONT_ONEC_CUS` (`ZONPG_ONEC_CUSTOMIZING`) | Maintains the customizing of a business process and its tables. |
| `ZONT_ONEC_FILLT` (`ZONRE_ONEC_FILLT`) | Loads the default customizing entries of OneConnect. |
| `ZONT_DATALAKE_V` | Maintains the general customizing per business process. |
| `ZONT_DATALAKE_O` | Maintains the business processes available for each change document object. |
| `ZONT_DATALAKE_T` | Maintains the tables and key fields sent for each process. |
| `ZONT_DATALAKE_K` | Maintains the parameter table of the data sending. |
| `ZONT_DATALAKE_A` | Maintains the table alias table. |
| `ZONT_DATALAKE_C` | Maintains the field alias table. |
| `ZONT_DATALAKE_M` | Maintains the customizing of the BW extractors. |
| `ZONT_DATALAKE_E` | Maintains the key fields of the BW extractors. |
| `ZONT_DATALAKE_F` | Maintains the selection filters of the BW extractors. |
| `ZONT_ALIAS` (`ZONRE_ONE_FILL_ALIAS`) | Proposes readable field aliases from data element texts and saves them. |
| `ZONRE_DELETE_COLUMNS` | Removes from the alias table the fields that do not exist in the SAP release. |
| `ZONT_HIST_DL` (`ZONRE_ONI_HIST_SPL`) | Sends to OneConnect, on demand, the transactional or master data of a business process. |
| `ZONT_HIST_DL_HR` (`ZONRE_ONI_HIST_SPL_HR`) | Sends to OneConnect, on demand, the HR master data and organizational structure. |
| `ZONT_ANY_TABLE` (`ZONRE_SEND_CUSTOM_TABLE`) | Sends the data of any table to OneConnect, selected with a query condition. |
| `ZONRE_OUTPUT_RELEASE` | Starts the processing of the pending sales order, delivery and billing output messages. |
| `ZONE_CONECT_SOLUTION` (`ZONIN_EXT_ONE_CONNECT`) | Opens a screen with a button to the manual data sending; its extractor checker button is not available in this edition. |
| `ZONT_BWE_ADDF` (`ZONRE_ONE_EXT_FILTERS`) | Marks a field of a BW extractor as a selection field. |
| `ZONT_ONEC_LOG` (`ZONRE_ONI_DISPLAY_LOG`) | Shows the application log entries of OneConnect. |
| `ZONT_LONGLOG` (`ZONRE_ONI_DISP_LONG_LOG`) | Shows the detailed send log with the response received. |
| `ZONTR_DELETELOG` (`ZONRE_DELETE_LOGS`) | Deletes the old entries of the send logs. |

## Tables

| Table | Role | Kind |
|---|---|---|
| `ZONTA_CUST_DL` | Customizing per business process and change document object: records per packet, lock retries, wait time and days to keep the log. | configuration (base content) |
| `ZONTA_OBJ_DL` | Business processes available for each change document object, with their data type (transactional or master data). | configuration |
| `ZONTA_DATA_LAKE` | Tables and key fields sent for each business process and change document object, with priority and last synchronization date. | configuration (base content) |
| `ZONTA_DL_PARAM` | Parameters of the data sending, such as use of aliases, destination, pricing condition types and log options. | configuration |
| `ZONTA_DL_ALIAS` | Business-friendly alias of each table, sent as the entity name when aliases are active. | configuration (base content) |
| `ZONTA_DL_COLUMNS` | Business-friendly alias of each field of each table, used when aliases are active. | configuration (base content) |
| `ZONTA_KDOC_CUST` | Customizing of the KDOC format: tables of each level, their parent table and their keys. | configuration |
| `ZONTA_CUST_DLEXT` | Customizing per BW extractor: number of records of each packet sent. | configuration |
| `ZONTA_DL_EXTFILT` | Selection field of each BW extractor and whether it filters by date or by fiscal period. | configuration |
| `ZONTA_DL_EXTKEY` | Key fields of each BW extractor. | configuration |
| `ZONTA_LOG_CON` | Connection log: start and end time of each send per process and change document object. | log |
| `ZONTA_LOG_EXT` | Detailed send log: message, return code and response for each table and key sent. | log |
| `ZONTA_INVENTORY` | Material document data, keyed by material, plant and storage location. | application data |
| `ZVBAK` | Sales order totals (document number, net value, net price, gross weight and tax). | application data |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `BDCP_BEFORE_WRITE` | BAdI | Sends a changed material, customer or customer address when its change pointer is written. |
| `MB_DOCUMENT_BADI` | BAdI | Sends each material document in real time when goods movements are posted. |
| `ME_PURCHDOC_POSTED` | BAdI | Sends the purchase order or request for quotation in real time when it is posted. |
| `CUSTOMER_ADD_DATA` | BAdI | Sends a customer when it is saved and raises its created or changed event. |
| `WORKORDER_UPDATE` | BAdI | Sends the production order when it is created or changed. |
| `BADI_LE_SHIPMENT` | BAdI | Reports the shipments and shipment items deleted in SAP. |
| `NAST` | Table (output control) | Read to find the pending output messages and the document of each one. |
| `DDIF_FIELDINFO_GET` | Function module | Reads the table and field definitions that feed the field aliases. |
| `CL_HTTP_CLIENT` | Class | Posts the JSON document to the HTTP destination defined in SM59. |
| `BAL_LOG_MSG_ADD` | Function module | Writes messages to the application log. |
| `/IWFND/CL_SODATA_HTTP_HANDLER` | Class | HTTP handler of the OData service nodes for extractor data. |
| `VBAK`, `LIKP`, `EKKO`, `VTTK`, `TVARVC` | Tables | Read to select the documents to send and to read configured values. |

## Related user manuals

- Customizing parameters: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md)
- Entity creation and main customizing: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- Entity execution in batch mode: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md)
- Working with the ANY entity: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md)
- Sending Z tables with classic ABAP: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md)
- Endpoint customization (SM59): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- Configuring and reviewing logs: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Objects of this package that the Data Modeler uses](06-object-list/zonibex-dl.md)

← Previous: [ZONIBEX_BW](04-zonibex-bw.md) · Next: [Object list](06-object-list/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
