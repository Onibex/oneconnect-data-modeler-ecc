**English** · [Español](../../es/04-reference/01-zonibex-oneconnect.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_ONECONNECT — Core data modeling, sending and logging

This is the core package of OneConnect Data Modeler. It lets you define data products (entities) from SAP tables, generate their structures and send their data to OneConnect, as batch jobs or as real-time events. It also holds the customizing tables, the variants and filters, the endpoint settings and the processing logs.

## What it does

- **Entity modeling.** The main application `ZONPG_ONECONNECT_CUST_EXE` (transaction `ZONT_ONECM`) defines, copies, runs, exports and transports entities, with their tables, join relations, columns, authorizations, conversions and variants. The class `ZONCL_OC_CUSTOMIZING` supports the screens.
- **Generated objects.** Programs regenerate the objects created for each entity (`ZONPG_REGENERATE_ALL`), delete all entities with their generated objects (`ZONPG_ONECONNECT_DELALL`) and change the original system and responsible person of repository objects (`ZONPG_ONECONNECT_REORG`). Changes are recorded in a transport request.
- **Data reading and sending.** `ZONCL_FETCH_DATA` and `ZONCL_FETCH_DATA_V2` are the entry points that read the data of an entity, build the JSON message and send it to the configured destination. The handlers `ZONCL_OC_BASE_HANDLER`, `ZONCL_OC_TABLE_HANDLER`, `ZONCL_OC_KDOC_HANDLER` and `ZONCL_OC_ANY_HANDLER` follow the interface `ZONIF_OC_DATA_HANDLER` for table mode, document mode and entities defined over any table. Delivery uses the HTTP destinations defined in SM59, with a primary and a secondary destination for failover.
- **Batch sending.** `ZONPG_OC_ANY_UI` (`ZONT_BATCH_ENTITY`) selects the data and launches a background job. `ZONPG_OC_ANY_ENTITY` (`ZONT_ENTITY_ANY`) computes the root keys and starts one worker job per table (`ZONPG_OC_ANY_WORKER`). `ZONPG_ONECONNECT_BATCH` runs a send from a saved selection or variant. The function groups `ZONFG_ONE_CONNECT_BATCH` and `ZONFG_ONE_CONNECT_OPENCURS` send data packages in the background. Job status is kept in `ZONTA_OC_BATCH`.
- **Document programs.** `ZONPG_SALES_WORKER`, `ZONPG_BILLING_WORKER` and `ZONPG_JOURNAL_ENTRY_WORKER` send sales documents, billing documents and accounting documents selected by number or date, in packages. `ZONPG_ONECONNECT_A_TABLES` loads pricing condition tables from a file and sends their records.
- **Real-time events.** `ZONCL_QUEUE_MANAGER` and the queue function module in `ZONFG_ONE_CONNECT_BATCH` receive business events and trigger the automatic send of the matching entity. Events come from BOR object types, change document objects, BAdI implementations and enhancements (see the table below).
- **Variants and filters.** `ZONCL_DYNAMIC_INTERPRETER` resolves dynamic date, time and variable values used in selection filters.
- **Logs and resending.** `ZONRE_OC_DISPLAY_LOG` displays the OneConnect processing log. `ZONRE_OC_DELETE_LOG` deletes old application logs and, optionally, the execution and sent-record tables. Each execution is recorded in `ZONTA_OC_EXLOG`, and records kept for resending are stored in `ZONTA_OC_FETCH_R` and `ZONTA_OC_FETCHRP`. `ZONCL_JSON_SAVE_LOG` reads the parameters that decide whether JSON messages are saved to the log.
- **Metadata.** `ZONRE_OC_SYNCH_METADATA` downloads, previews or sends the data model metadata of selected entities. `ZONCL_UI2_CL_JSON` converts ABAP data to and from JSON.
- **Event check monitor.** `ZONRE_OC_CONFIG_EVENT_CHECK` shows whether each event is fully configured in SAP and lets you add the missing settings.
- **Custom code extension.** The interface `ZONIF_CODE` and the example class `ZONCL_SAMPLE_CODE` show how to send your own data to OneConnect from custom code.
- **HR data.** `ZONFG_ONE_CONNECT_HCM` sends SAP HCM personnel and organizational data to OneConnect.
- **Maintenance objects.** The function groups `ZONFG_ONECONNECT`, `ZONFG_DOMAINS`, `ZONFG_OC_FETCH` and `ZFG_OC_OTY_STR` provide the table maintenance dialogs. The view cluster `ZONT_INTCUST` groups the customizing tables. The number ranges `ZONR_ENTIT` and `ZONR_COL_A` assign IDs to entities and column definitions. The message class `ZON_CL_OC` holds the messages of the customizing screens and classes.

### Real-time event sources

| Source | Objects | Event |
|---|---|---|
| BOR object types | `ZBUSONNECT`, `ZBUSONEPR`, `ZBUS2075` | Freight cost documents, price conditions and internal orders are created, changed or deleted |
| Classic BAdI implementations | `ZCL_IM_ONCONN_EVENT_BILL`, `ZCL_IM_ONCONN_EVENT_GM` | Billing documents and material documents |
| Enhancements | `ZONCONN_EI_MATERIAL_DOCUMENT`, `ZONEI_INTERNAL_ORDER` | Material document posting and internal order saving |
| Change document objects | `ZONCONNBILL` | Billing changes are recorded |

## Main entry points

| Transaction or program | Purpose |
|---|---|
| `ZONT_ONECM` (`ZONPG_ONECONNECT_CUST_EXE`) | Main screen to define and maintain entities, relations and variants |
| `ZONT_VARIANT` (`ZONPG_ONECONNECT_CUST_EXE`) | Opens the variant screen of the main program |
| `ZONT_BATCH_ENTITY` (`ZONPG_OC_ANY_UI`) | Selects an entity and its data and sends it as a background job |
| `ZONT_ENTITY_ANY` (`ZONPG_OC_ANY_ENTITY`) | Sends an entity in batch, one job per table |
| `ZONT_SALES_BATCH` (`ZONPG_SALES_WORKER`) | Sends sales documents selected by number or date |
| `ZONT_BILL_BATCH` (`ZONPG_BILLING_WORKER`) | Sends billing documents selected by number or date |
| `ZONT_JOURNAL` (`ZONPG_JOURNAL_ENTRY_WORKER`) | Sends accounting documents selected by company code, year, number or date |
| `ZONT_A_TABLE` (`ZONPG_ONECONNECT_A_TABLES`) | Uploads a file of pricing condition tables and sends their records |
| `ZONT_OC_SYNCH_META` (`ZONRE_OC_SYNCH_METADATA`) | Downloads, previews or sends the data model metadata |
| `ZONT_OC_LOG` (`ZONRE_OC_DISPLAY_LOG`) | Displays the processing log, filtered by date, table, key, user, message code and result |
| `ZONT_REPRO` | Reprocesses JSON messages |
| `ZONT_OC_PARAM` | Maintains the parameter table `ZONTA_OC_PARAM` |
| `ZONT_INTCUST` | Maintains the customizing tables through the view cluster |
| `ZONT_REGEN_ALL` (`ZONPG_REGENERATE_ALL`) | Regenerates the objects of all entities |
| `ZONT_DELETE` (`ZONPG_ONECONNECT_DELALL`) | Deletes all entities, optionally with their generated tables |
| `ZONT_OC_CONVERT` (`ZONPG_CONVERT_COLUMNS`) | Moves the column definitions of existing entities to the newer column table |
| `ZONT_OC_DELMEM` (`ZONPG_ONECONNECT_DELETE_MEM`) | Cleans up batch send records and the memory areas they used |
| `ZONT_REORG` (`ZONPG_ONECONNECT_REORG`) | Changes the original system and responsible person of listed repository objects |
| `ZONPG_ONECONNECT_BATCH` | Job program that runs a send from a saved selection or variant |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor of the event configuration |
| `ZONRE_OC_DELETE_LOG` | Deletes old logs, with a test run option |

## Tables

| Table | Role | Kind |
|---|---|---|
| `ZONTA_OBJ_OC` | Defines each entity: domain, business process, type, event, tags and record count | configuration |
| `ZONTA_OC_COLUMNS` | Fields selected per table in an entity, with key, selection and description flags | configuration |
| `ZONTA_OC_COL_ALL` | Fields of the tables of an entity by column ID, with alias and key flags | configuration |
| `ZONTA_OC_CONV` | Conversion of field values of an entity column | configuration |
| `ZONTA_OC_DDIC` | Data dictionary objects that make up an entity | configuration |
| `ZONTA_OC_ANYALIA` | Alias of a table used by an entity defined over any table | configuration |
| `ZONTA_RELATIONS` | How the tables of an entity are joined: fields, join type, sequence and level | configuration |
| `ZONTA_OC_ENDP` | Destinations an entity is sent to, with transmission medium and type | configuration |
| `ZONTA_OC_AUTH` | Authorization object and field values checked for an entity | configuration |
| `ZONTA_OC_OTY_STR` | Structure to read and options for each business object type | configuration |
| `ZONTA_OC_VARIANT` | Variants of an entity: variable type, dynamic value and offsets per field | configuration |
| `ZONTA_OC_VAR_IT` | Integer range values of a variant item | configuration |
| `ZONTA_OC_FILTERS` | Selection conditions per variant, table and field | configuration |
| `ZONTA_OC_FRANGES` | Selection ranges (sign, option, low, high) per variant, table and field | configuration |
| `ZONTA_OC_EVENTS` | Change document objects and business object types available as events | configuration (base content) |
| `ZONTA_DOMAINS` | Domains that group entities, with a description per language | configuration (base content) |
| `ZONTA_DATAPRODC` | Classification of data products by process prefix, module, submodule, solution and line of business | configuration (base content) |
| `ZONTA_OC_PARAM` | General OneConnect parameters: name, kind, sign, option and values | configuration (base content) |
| `ZONTA_OC_RESERV` | Reserved words that cannot be used as names | configuration (base content) |
| `ZONTA_OC_VARDYN` | Dynamic date values for variants, with description, window and option flag | configuration (base content) |
| `ZONTA_OC_EXLOG` | One entry per send execution: domain, entity, size, requests, mode, duration, date, time and user | log |
| `ZONTA_OC_FETCH_R` | Header of each record kept for resending: domain, entity, event, status, user and dates | application data |
| `ZONTA_OC_FETCHRP` | JSON content and status of each record kept for resending | application data |
| `ZONTA_OC_BATCH` | Background jobs created to send an entity in batch, with their status | job control |
| `ZONTCONNECTBATCH` | Cluster table that keeps selection conditions in memory for batch sends | temporary |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `MB_DOCUMENT_BADI` | BAdI | Material document posting raises an event for OneConnect |
| `SD_CIN_LV60AU02` | BAdI | Billing document creation and changes are recorded as change documents |
| `SAPMKAUF` (form `SICHERN`) | Implicit enhancement | Saving an internal order raises an event |
| `BUS2075` | BOR object type | Internal orders; the subtype `ZBUS2075` adds the event `CREATED_Z` |
| `SWE_EVENT_CREATE` | Function module | Raises BOR events |
| `JOB_OPEN`, `JOB_CLOSE` | Function modules | Create the background jobs used for batch sending |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE`, `BAL_DB_SEARCH` | Function modules | Write and read the OneConnect application log (log object `ZONI_OC`) |
| `CL_HTTP_CLIENT` | Class | Sends the JSON messages to the destinations defined in SM59 |
| `RFCDES` | Table | Checks that the configured destination exists |
| `DDIF_TABL_PUT`, `DDIF_TABL_ACTIVATE`, `DDIF_TTYP_PUT`, `DDIF_TTYP_ACTIVATE` | Function modules | Create and activate the tables and table types generated for an entity |
| `DDIF_FIELDINFO_GET`, `DD03L`, `DD02L` | Function module, tables | Read table and field definitions |
| `TR_TADIR_INTERFACE`, `TRINT_ORDER_CHOICE`, `RS_CORR_INSERT`, `TR_APPEND_TO_COMM_OBJS_KEYS` | Function modules | Register generated and deleted objects in a transport request |
| `FREE_SELECTIONS_INIT`, `FREE_SELECTIONS_DIALOG` | Function modules | Build dynamic selection screens |
| `CDHDR`, `CDPOS` | Tables | Read change documents when building event data |
| `TVARVC` | Table | Read selection variables |
| `TBTCO` | Table | Read job status |
| `S_TCODE`, `S_APPL_LOG`, `S_TABU_DIS`, `S_QUERY` | Authorization objects | Checked in the customizing and log functions |

## Related user manuals

- Entity creation and main customizing: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-modeler-main-customizing-and-entity-creation)
- Entity execution in batch mode: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-modeler-batch)
- Working with the entity ANY: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-any-entity)
- Customizing parameters: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-customizing-parameters)
- Configuring and reviewing logs: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-logs)
- Working with variants: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-working-with-variants)
- Configuring ID ranges: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-configuring-id-ranges)
- High availability setup: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) · [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-set-up-high-availability-for-one-connect-for-sap)
- Endpoint customization in SM59: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- SAP transactions and roles: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- Creating and configuring workflow events: [Help Center](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- [Objects of this package that the Data Modeler uses](06-object-list/zonibex-oneconnect.md)

← Previous: [Reference](README.md) · Next: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
