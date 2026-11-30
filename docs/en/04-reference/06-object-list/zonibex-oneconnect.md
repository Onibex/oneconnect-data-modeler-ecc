**English** · [Español](../../../es/04-reference/06-object-list/zonibex-oneconnect.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_ONECONNECT`

The development objects of the package that the OneConnect Data Modeler uses, grouped by type: 297 of the 378 objects of the package and 17 of its 22 function modules. Objects that the Data Modeler does not use stay in the repository and are not listed. *Description in SAP* is the short text maintained in the system; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Transactions](#tran) | 18 |
| [Programs](#prog) | 38 |
| [Classes](#clas) | 15 |
| [Interfaces](#intf) | 2 |
| [Function groups](#fugr) | 8 |
| [Tables and structures](#tabl) | 50 |
| [Table types](#ttyp) | 20 |
| [Data elements](#dtel) | 85 |
| [Domains](#doma) | 22 |
| [Search helps](#shlp) | 7 |
| [Message classes](#msag) | 1 |
| [Number range objects](#nrob) | 2 |
| [Table maintenance objects](#tobj) | 19 |
| [View clusters](#vcls) | 1 |
| [Change document objects](#chdo) | 1 |
| [BOR object types](#sobj) | 3 |
| [Enhancement implementations](#enho) | 2 |
| [Composite enhancements](#enhc) | 1 |
| [Classic BAdI implementations](#sxci) | 2 |

<a id="tran"></a>

## Transactions

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_A_TABLE` | ONECONNECT Send A Tables | program ZONPG_ONECONNECT_A_TABLES | Uploads a file of pricing condition table records and sends them to OneConnect. |
| `ZONT_BATCH_ENTITY` | Send Entity in Batch | program ZONPG_OC_ANY_UI | Selects an entity and its data and sends it to OneConnect as a background job. |
| `ZONT_BILL_BATCH` | Send Billing documents | program ZONPG_BILLING_WORKER | Sends billing documents selected by number or date to OneConnect. |
| `ZONT_DELETE` | Delete all entities | program ZONPG_ONECONNECT_DELALL | Deletes the defined OneConnect entities, optionally together with their generated tables. |
| `ZONT_ENTITY_ANY` | Send Entity by Any | program ZONPG_OC_ANY_ENTITY | Sends an entity in batch: computes the root keys and launches one job per table. |
| `ZONT_INTCUST` | Internal Customization | /*SM34 VCLDIR-VCLNAME=ZONT_INTCUST;SHOW=X; | Maintains the internal OneConnect customizing settings. |
| `ZONT_JOURNAL` | Send Journal Entity | program ZONPG_JOURNAL_ENTRY_WORKER | Sends accounting documents selected by company code, year, number or date to OneConnect. |
| `ZONT_OC_CONVERT` | Convert Columns to new Table | program ZONPG_CONVERT_COLUMNS | Moves the column definitions of existing entities to the newer column table. |
| `ZONT_OC_DELMEM` | Delete memory areas | program ZONPG_ONECONNECT_DELETE_MEM | Cleans up the batch send records and the memory areas they used. |
| `ZONT_OC_LOG` | One Connect Transactional Log | program ZONRE_OC_DISPLAY_LOG | Opens the OneConnect processing log. |
| `ZONT_OC_PARAM` | Parameter table | /*SM30 UPDATE=X;VIEWNAME=ZONTA_OC_PARAM; | Maintains the OneConnect parameter table. |
| `ZONT_OC_SYNCH_META` | Synch Metadata | program ZONRE_OC_SYNCH_METADATA | Downloads, previews or sends the OneConnect data model metadata. |
| `ZONT_ONECM` | One Connect Main transaction | program ZONPG_ONECONNECT_CUST_EXE | Opens the main OneConnect screen to define and maintain entities, relations and variants. |
| `ZONT_REGEN_ALL` | Regenerate all entities | program ZONPG_REGENERATE_ALL | Regenerates the objects generated for all defined OneConnect entities. |
| `ZONT_REORG` | Reorganization of objects | program ZONPG_ONECONNECT_REORG | Changes the original system and person responsible of a list of repository objects. |
| `ZONT_REPRO` | OneConnect Json Reprocess | program ZONRE_OC_FETCH_REPRO | Reprocesses JSON messages in OneConnect. |
| `ZONT_SALES_BATCH` | Send Sales documents | program ZONPG_SALES_WORKER | Sends sales documents selected by number or date to OneConnect. |
| `ZONT_VARIANT` | One Connect Main transaction | program ZONPG_ONECONNECT_CUST_EXE | Opens the variant screen of the main OneConnect program. |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONECONNECT_COST_TRANSPORT` |  | Subroutine pool | Program of the BOR object type ZBUSONNECT (shipment cost document). |
| `ZONECONNECT_PRICE_CONDITIONS` | Program for object type ZBUSONEPR : Price Conditions | Subroutine pool | Business object type for price condition records, identified by the condition record number. |
| `ZONIN_OC_ANY_ENTITY_F01` |  | Include | Selects the data of an entity and distributes its tables to background jobs that send them to OneConnect. |
| `ZONIN_OC_ANY_ENTITY_TOP` |  | Include | Selection parameters and global data for sending an entity table by table. |
| `ZONIN_OC_ANY_WORKER_F01` |  | Include | Reads the records of one table for the received keys in packages and sends them to OneConnect. |
| `ZONIN_OC_ANY_WORKER_TOP` |  | Include | Parameters and global data of the worker that sends one table to OneConnect. |
| `ZONIN_OC_SYNCH_METADATA_FORMS` |  | Include | Generates the metadata of selected entities and downloads or previews it as a JSON file. |
| `ZONIN_OC_SYNCH_METADATA_TOP` |  | Include | Selection screen and global data for the entity metadata export. |
| `ZONPG_BILLING_WORKER` | Billing Entity Batch | Executable | Sends billing documents (header and items) selected by number or date to OneConnect, in packages. |
| `ZONPG_CONVERT_COLUMNS` | Convert column Table | Executable | Copies the column definitions of the selected entities into the per-alias columns table. |
| `ZONPG_JOURNAL_ENTRY_WORKER` | Billing Entity Batch | Executable | Sends accounting documents (headers, line items, and open and cleared items) selected by company code, year, number or date, in packages. |
| `ZONPG_OC_ANY_ENTITY` | Entity send by ANY | Executable | Sends the data of an entity to OneConnect table by table, using background workers. |
| `ZONPG_OC_ANY_UI` | Send Entity in Batch | Executable | Lets the user choose the selection for an entity and launches its sending to OneConnect as a background job. |
| `ZONPG_OC_ANY_WORKER` | Worker program to send Entity by Any | Executable | Worker that sends the records of one table of an entity to OneConnect. |
| `ZONPG_ONECONNECT_A_TABLES` | ONECONNECT A Tables (Pricing) | Executable | Loads a list of pricing tables from a file, prepares their columns and sends their records to OneConnect. |
| `ZONPG_ONECONNECT_BATCH` | OneConnect Execution in Batch | Executable | Runs a OneConnect send in the background using a saved selection or variant and records the execution. |
| `ZONPG_ONECONNECT_BATCH_F01` |  | Include | Builds the selection conditions from a saved variant for background execution. |
| `ZONPG_ONECONNECT_CUS_EXE_CLS` |  | Include | Handles grid, drag and drop and toolbar events of the entity maintenance application. |
| `ZONPG_ONECONNECT_CUS_EXE_TOP` |  | Include | Global declarations of the entity maintenance application. |
| `ZONPG_ONECONNECT_CUST_EXE` |  | Module pool | Main application to define, maintain, copy, run and transport OneConnect entities, their tables, columns, authorizations and variants. |
| `ZONPG_ONECONNECT_CUST_EXE_F01` |  | Include | Subroutines of the entity maintenance application: save, generate, copy, delete, import and export of entities. |
| `ZONPG_ONECONNECT_CUST_EXE_PAI` |  | Include | Processes user actions on the screens of the entity maintenance application. |
| `ZONPG_ONECONNECT_CUST_EXE_PBO` |  | Include | Prepares the screens and grids of the entity maintenance application before display. |
| `ZONPG_ONECONNECT_DELALL` | Deletion of Entities | Executable | Deletes all entities and their generated objects after confirmation, recording the changes in a transport request. |
| `ZONPG_ONECONNECT_DELETE_MEM` | Delete Memory areas for Not active jobs | Executable | Cleans the batch execution log and releases the stored selections of inactive jobs. |
| `ZONPG_ONECONNECT_REORG` | Reorganization of objects | Executable | Updates the original system and person responsible of the repository objects listed in a file. |
| `ZONPG_REGENERATE_ALL` | Regenerate all Active Entities | Executable | Regenerates the objects of all active entities and records them in a transport request. |
| `ZONPG_REGENERATE_ALL_F01` |  | Include | Subroutines to regenerate entity objects and add them to a transport request. |
| `ZONPG_SALES_WORKER` | Sales Entity Batch | Executable | Sends sales documents (header and items) selected by number or date to OneConnect, in packages. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor to Check OneConnect Events | Executable | Shows in a monitor whether each OneConnect event is fully configured in SAP and lets you add the missing settings. |
| `ZONRE_OC_DELETE_LOG` | DELETE LOGS | Executable | Deletes old OneConnect application logs and, optionally, the execution and sent-record log tables, with a test run option. |
| `ZONRE_OC_DISPLAY_LOG` | One Connect Report Log | Executable | Displays the OneConnect processing log, filtered by date, table, key, user, message code and result. |
| `ZONRE_OC_DISPLAY_LOG_CLASS` |  | Include | Handles the toolbar actions of the OneConnect log display. |
| `ZONRE_OC_DISPLAY_LOG_F01` |  | Include | Reads the OneConnect log entries and prepares them for display with status icons. |
| `ZONRE_OC_DISPLAY_LOG_SEL` | Include ZONRE_ONI_DISPLAY_LOG_SEL | Include | Defines the selection screen of the OneConnect log report. |
| `ZONRE_OC_DISPLAY_LOG_TOP` |  | Include | Declares the data shared by the OneConnect log report. |
| `ZONRE_OC_SYNCH_METADATA` | Send Metadata to ASK | Executable | Downloads, previews or sends the OneConnect data model metadata for the selected domains and entities. |
| `ZRBUS2075` | Program for object type ZBUS2075 : Internal Order SUB | Subroutine pool | Defines the custom business object type for internal orders, identified by the order number. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZCL_IM_ONCONN_EVENT_BILL` | Imp. class for BAdI imp. ZONCONN_EVENT_BILL |  | Records a change document whenever a billing document is created, cancelled or changed. |
| `ZCL_IM_ONCONN_EVENT_GM` | Imp. class for BAdI imp. ZONCONN_EVENT_GM |  | Raises a standard goods movement event when a material document is posted, so it can be sent to OneConnect. |
| `ZONCL_DYNAMIC_COMBINER` | DYNAMIC_COMBINER |  | Merges two records of the same structure, keeping the non-empty value of each field. |
| `ZONCL_DYNAMIC_INTERPRETER` | One Connect Dynamic Interpreter |  | Resolves dynamic date, time and variable values used in OneConnect selection filters. |
| `ZONCL_FETCH_DATA` | Main class One Connect |  | Main entry point to read entity data, build its JSON and send it to OneConnect, including event-driven sends. |
| `ZONCL_FETCH_DATA_V2` | One Connect |  | Second-generation entry point to read entity data, build its JSON and send it to OneConnect, in real time or in batch. |
| `ZONCL_JSON_SAVE_LOG` | Save json in log SAP |  | Reads the logging parameters that control whether OneConnect JSON messages are saved to the SAP log. |
| `ZONCL_OC_ANY_HANDLER` | KDOC Handler for One Connect |  | Sends OneConnect entities defined over any table, with variants for prices, HR and parallel processing. |
| `ZONCL_OC_BASE_HANDLER` | Base Class for One Connect procedure |  | Base logic shared by the OneConnect data handlers: filters, variants, metadata, JSON building and delivery to the destination. |
| `ZONCL_OC_CUSTOMIZING` | Customizing objects for One Connect |  | Supports the entity customizing screens: join tables, filter options, field aliases and metadata export to JSON or Excel. |
| `ZONCL_OC_KDOC_HANDLER` | KDOC Handler for One Connect |  | Handler that builds and sends an entity's data to OneConnect in document (KDOC) mode. |
| `ZONCL_OC_TABLE_HANDLER` | KDOC Handler for One Connect |  | Handler that builds and sends an entity's data to OneConnect in table mode. |
| `ZONCL_QUEUE_MANAGER` | Event Queue Manager |  | Receives business events and triggers the automatic send of the matching entity to OneConnect. |
| `ZONCL_SAMPLE_CODE` | One Connect Sample Code |  | Example implementation showing how to send custom data to OneConnect from your own code. |
| `ZONCL_UI2_CL_JSON` | JSON converter |  | Converts ABAP data to and from JSON text. Third-party code (abap-to-json) - see [THIRD-PARTY-NOTICES](../../../../THIRD-PARTY-NOTICES.md). |

<a id="intf"></a>

## Interfaces

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONIF_CODE` | One Connect |  | Contract that custom code implements to send its own data to OneConnect and to build its selection conditions. |
| `ZONIF_OC_DATA_HANDLER` | Interface for One Connect |  | Contract shared by the OneConnect data handlers to set their context, read data, send it and delete it. |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZFG_OC_OTY_STR` | Extended Table Maintenance (Generated) | 2 function modules | Maintenance of the structure definitions of each OneConnect object type. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZFG_OC_OTY_STR` | Upper-level extended table maintenance | function module | Upper-level processing of the generated maintenance for the structure definitions of each OneConnect object type. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZFG_OC_OTY_STR` | Lower-level extended table maintenance | function module | Lower-level processing of the generated maintenance for the structure definitions of each OneConnect object type. |
| `ZONFG_DOMAINS` | Extended Table Maintenance (Generated) | 2 function modules | Maintenance of the data product classifications. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DOMAINS` | Extended Table Maintenance: Upper Level | function module | Upper-level processing of the generated maintenance for the data product classifications. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DOMAINS` | Lower-level extended table maintenance | function module | Lower-level processing of the generated maintenance for the data product classifications. |
| `ZONFG_OC_FETCH` | Extended Table Maintenance (Generated) | 2 function modules | Maintenance of the fetch records settings used by OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_OC_FETCH` | Upper-level extended table maintenance | function module | Upper-level processing of the generated maintenance for the fetch records settings used by OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_OC_FETCH` | Lower-level extended table maintenance | function module | Lower-level processing of the generated maintenance for the fetch records settings used by OneConnect. |
| `ZONFG_OC_FUNCTIONS` | Function Group for One Connect | 3 function modules, 1 RFC | Groups general OneConnect functions to send the document of an output message record and price conditions. |
| &nbsp;&nbsp;&#8627; `ZONFM_BUS2032_FROM_LIKP` | Send Bus2032 from LIKP | function module | Raises the sales order CHANGED event for the sales orders linked to a delivery. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_EVENTSEND` | Envía JSON One Connect | function module | Sends to OneConnect the data of the document of an output message record. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_PRICE_EVENT` | PRICE CONDITION REAL TIME | function module, RFC | Sends a price condition record with its header and item data to OneConnect. |
| `ZONFG_ONE_CONNECT_BATCH` | One Connect Batch Process | 3 function modules, 2 RFC | Groups the functions that send data to OneConnect in the background or in response to business events. |
| &nbsp;&nbsp;&#8627; `ZONFM_COND_PRICE` | Send price condition records (event receiver) to OneConnect | function module, RFC | Sends the price condition tables affected by a created or changed price condition to OneConnect. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_BATCH` | One Connec batch process | function module | Sends the selected data of a business entity or table to OneConnect as a background process. |
| &nbsp;&nbsp;&#8627; `ZONFM_QUEUE_MANAGER` | Send business object events (event receiver) to OneConnect | function module, RFC | Reacts to SAP business object events and sends the created, changed or deleted object to OneConnect. |
| `ZONFG_ONE_CONNECT_HCM` | One Connect HCM | 2 function modules | Groups the functions that send SAP HCM personnel and organizational data to OneConnect. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_HCM` | OneConnect HCM | function module | Sends changed HCM personnel infotype records to OneConnect. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_ORG` | OneConnect HCM | function module | Sends changed HCM organizational management records to OneConnect. |
| `ZONFG_ONE_CONNECT_OPENCURS` | OneConnect OPEn Cursor | 3 function modules, 2 RFC | Groups the functions that send data packages to OneConnect over a dedicated connection. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_CURSOR_UPDAT` | OneConnect open cursor in separate task | function module | Sends a prepared data package to OneConnect when the surrounding update completes. |
| `ZONFG_ONECONNECT` | Extended Table Maintenance (Generated) | 2 function modules | Maintenance of the main OneConnect configuration tables. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_ONECONNECT` | Upper-level extended table maintenance | function module | Upper-level processing of the generated maintenance for the main OneConnect configuration tables. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_ONECONNECT` | Lower-level extended table maintenance | function module | Lower-level processing of the generated maintenance for the main OneConnect configuration tables. |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONST_AUTH_ALV` | Structure for Authorizations in ALV | Structure | Pairs an authorization field with its value for display in a grid. |
| `ZONST_COLUMNS_ALV` | Structure for Columns in ALV | Structure | Describes the fields of a table in an entity: alias, key, selection and description flags. |
| `ZONST_COLUMNS_ALV_EXT` | Structure for Columns in ALV | Structure | Extends the column description with field position and cell styles for the grid. |
| `ZONST_CRHD` | Structure for key of CL_PP_WORK_CENTER_EVENT | Structure | Identifies a work center by object ID and object type. |
| `ZONST_FIELD50` | Structure Field 50 char | Structure | Holds a single 50-character field value. |
| `ZONST_LOG_OTEL` | Structure - Log OTEL | Structure | Structured log message with service, details, context and metadata sections. |
| `ZONST_LOG_OTEL_CONTEXT` | Structure - Log OTEL - Segment Context | Structure | Log context section: trace, span, user and request identifiers with correlation IDs. |
| `ZONST_LOG_OTEL_CORR` | Correlation IDs | Structure | Holds a correlation identifier of a log message. |
| `ZONST_LOG_OTEL_DETAILS` | Structure - Log OTEL - Segment Details | Structure | Log details section: query, database, duration, row count, error code and stack. |
| `ZONST_LOG_OTEL_METADATA` | Structure - Log OTEL - Segment Metadata | Structure | Log metadata section: environment, region, custom key, error code, possible cause and fix. |
| `ZONST_LOG_OTEL_SERVICE` | Structure - Log OTEL - Segment Service | Structure | Log service section: name, instance and version of the reporting service. |
| `ZONST_MKPF` | Structure for key of CL_MMIM_MATDOC_EVENT | Structure | Identifies a material document by its number and year. |
| `ZONST_OC_BTE` | BTE structure | Structure | Describes how a business transaction event is sent to OneConnect: domain, entity, destination and options. |
| `ZONST_OC_DATE` | Date from/to | Structure | Holds a start date and an end date. |
| `ZONST_OC_EVENTID` | Structure for Eventid | Structure | Describes an event identifier: change document object, event ID and up to five tags. |
| `ZONST_OC_FETCH` | for output alv send again json | Structure | Describes a stored record that can be sent again, with status, event, user, message and JSON. |
| `ZONST_OC_LOG_EXT` | Structure for Log extension | Structure | Log entry of a send: process, object, table, key, message and destination. |
| `ZONST_OC_LOG_EXT_ALV` | Structure for Log in ALV | Structure | Log entry for display in a grid, with date, time, user, process and message. |
| `ZONST_OC_LOG_EXTU` | Structure for Log | Structure | Log entry of a send with a free comment: process, object, table, key and destination. |
| `ZONST_OC_RSPARAMS` | OneConnect selection parameter or select-option | Structure | Holds a parameter or select-option value: table, name, kind, sign, option, low and high. |
| `ZONST_OC_VAR` | One Connect variant structure | Structure | Holds a variant variable type with its description, sign and option. |
| `ZONST_OC_VARIANT` | Structure to show variant information | Structure | Shows variant information: field, variable type, option, text, name and flag. |
| `ZONST_TABLES_ALV` | Structure to show table data in ALV | Structure | Shows the tables of an entity in a grid: alias, description, joined fields, join type and sequence. |
| `ZONST_WTABLE` | Structure for where | Structure | Pairs a table name with a WHERE condition line. |
| `ZONTA_DATAPRODC` | Data Product Classification | Table, delivery class A | Classifies data products by process prefix, module, submodule, solution and line of business. |
| `ZONTA_DOMAINS` | Domain Values. | Table, delivery class A | Defines the domains that group OneConnect entities, with a description per language. |
| `ZONTA_OBJ_OC` | Object Customizing for One Connect. | Table, delivery class A | Defines each OneConnect entity: domain, business process, type, event, tags and record count. |
| `ZONTA_OC_ANYALIA` | Alias for Any Tables | Table, delivery class A | Assigns an alias to a table used by any entity. |
| `ZONTA_OC_AUTH` | Authorization object per Entity | Table, delivery class A | Defines the authorization object and field values checked for an entity. |
| `ZONTA_OC_BATCH` | Batch information to create jobs for One Connect | Table, delivery class A | Tracks the background jobs created to send an entity in batch, with their status. |
| `ZONTA_OC_COL_ALL` | Column Definition for One Connect. | Table, delivery class A | Defines the fields of the tables of an entity by column ID, with alias and key flags. |
| `ZONTA_OC_COLUMNS` | Column Definition for One Connect. | Table, delivery class A | Defines the fields selected per table in an entity, with key, selection and description flags. |
| `ZONTA_OC_CONV` | Column Definition for One Connect. | Table, delivery class A | Defines the conversion of field values of an entity column. |
| `ZONTA_OC_DDIC` | Table of  DDIC objects per Entity | Table, delivery class A | Lists the data dictionary objects that make up an entity. |
| `ZONTA_OC_ENDP` | EndPoint data for One Connect | Table, delivery class A | Defines the destinations an entity is sent to, with transmission medium and type. |
| `ZONTA_OC_EVENTS` | Events for One Connect | Table, delivery class A | Lists the change document objects and business object types available as events, with a description. |
| `ZONTA_OC_EXLOG` | Execution Logs from One Connect App | Table, delivery class A | Logs each send execution: domain, entity, size, requests, mode, duration, date, time and user. |
| `ZONTA_OC_FETCH_R` | Fetch Records for One Connect | Table, delivery class A | Stores the header of each record kept for resending: domain, entity, event, status, user and dates. |
| `ZONTA_OC_FETCHRP` | Items for Json | Table, delivery class A | Stores the JSON content and status of each stored record available for resending. |
| `ZONTA_OC_FILTERS` | Table of Variant Variables | Table, delivery class A | Stores the selection conditions per variant, table and field of an entity. |
| `ZONTA_OC_FRANGES` | Filters in ranges form for One Connect | Table, delivery class A | Stores the selection ranges (sign, option, low, high) per variant, table and field of an entity. |
| `ZONTA_OC_OTY_STR` | Structure definition to Object Type for One Connect | Table, delivery class A | Assigns to each business object type the structure to read and its options. |
| `ZONTA_OC_PARAM` | Parameter Customizing for One Connect | Table, delivery class A | Stores general OneConnect parameters as name, kind, sign, option and values. |
| `ZONTA_OC_RESERV` | Reserved words | Table, delivery class A | Lists the reserved words that cannot be used as names. |
| `ZONTA_OC_VAR_IT` | One Connect variant table | Table, delivery class A | Stores the integer range values of a variant item. |
| `ZONTA_OC_VARDYN` | Dynamic Values for Dates One Connect | Table, delivery class A | Defines dynamic date values for variants, with description, window and option flag. |
| `ZONTA_OC_VARIANT` | One Connect variant table | Table, delivery class A | Stores the variants of an entity: variable type, dynamic value and offsets per field. |
| `ZONTA_RELATIONS` | Relation table for One Connect | Table, delivery class C | Defines how the tables of an entity are joined: fields, join type, sequence and level. |
| `ZONTCONNECTBATCH` | INDX-Like Database Table | Table, delivery class A | Cluster table that keeps selection conditions in memory for batch sends. |
| `ZONTRSDSWHERE` | OneConnect WHERE condition line | Structure | Holds one line of a dynamic selection condition. |

<a id="ttyp"></a>

## Table types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_OC_TRSDSSELOPT` | Select options for One Connect | row type RSDSSELOPT | List of selection ranges (sign, option, low and high values). |
| `ZONTT_COL_ALL` | Columns Table type | row type ZONTA_OC_COL_ALL | List of all available columns of an entity. |
| `ZONTT_COLUMNS` | Columns Table type | row type ZONTA_OC_COLUMNS | List of columns configured for an entity. |
| `ZONTT_COLUMNS_ALV_EXT` | Table type for ALV | row type ZONST_COLUMNS_ALV_EXT | List of columns shown in the customizing ALV grid. |
| `ZONTT_DD03P` | Table type dd03p  for One Connect | row type DD03P | List of field definitions of a dictionary table. |
| `ZONTT_E071` | Table type for E071 | row type E071 | List of transport request objects. |
| `ZONTT_FILTERS` | Filters Table type | row type ZONTA_OC_FILTERS | List of filters applied to an entity. |
| `ZONTT_LOG_OTEL_CORR` | Correlation IDs | row type ZONST_LOG_OTEL_CORR | List of correlation identifiers used to trace log entries. |
| `ZONTT_OC_BTE` | Table type | row type ZONST_OC_BTE | List of event definitions based on business transaction events. |
| `ZONTT_OC_COLUMNS` | Table type - ZONTA_OC_COLUMNS | row type ZONTA_OC_COLUMNS | List of columns configured for an entity. |
| `ZONTT_OC_DATE` | Date table | row type ZONST_OC_DATE | List of date values. |
| `ZONTT_OC_DDIC` | Table type for DDIC objects | row type ZONTA_OC_DDIC | List of dictionary objects. |
| `ZONTT_OC_ENDP` | Table type | row type ZONTA_OC_ENDP | List of endpoints to which data is sent. |
| `ZONTT_OC_LOG_EXT` | Table type | row type ZONST_OC_LOG_EXT | List of extended log entries. |
| `ZONTT_OC_RSPARAMS_TT` | Table type for Variants | row type ZONST_OC_RSPARAMS | List of selection parameters passed to a variant. |
| `ZONTT_OC_VAR_IT` | One Connect variant table TT | row type ZONTA_OC_VAR_IT |  |
| `ZONTT_RANGES` | Type table of ranges | row type ZONTA_OC_FRANGES | List of value ranges defined for a filter. |
| `ZONTT_RELATIONS` | Table type for Relations table | row type ZONTA_RELATIONS | List of relations between the tables of an entity. |
| `ZONTT_WTABLE` | Table type for where | row type ZONST_WTABLE | List of selection (WHERE) conditions of an event definition. |
| `ZONTTRSDSWHERE` | Where Conditions | row type ZONTRSDSWHERE | List of selection (WHERE) conditions applied when extracting data. |

<a id="dtel"></a>

## Data elements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | domain ZABAP_BOOLEAN | Boolean flag: X means true, blank means false. |
| `ZOND_STRING` | String |  | Free-length text string. |
| `ZONDE_ALIAS` | Use Alias | domain CHAR1 |  |
| `ZONDE_ALIASFLD` | Field Alias | domain ZONDO_ALIASFLD | Alias of a field in the data model. |
| `ZONDE_ALIASTAB` | Table Alias | domain CHAR54 | Alias of a table in the data model. |
| `ZONDE_COUNTER` | Counter. | domain INT3 | Sequential counter for items such as filters. |
| `ZONDE_DDLNAME` | Program Name | domain PROGNAME |  |
| `ZONDE_DE_RAW` | Raw value | domain ZONDO_RAW |  |
| `ZONDE_DESCFLD` | Field Description | domain CHAR120 | Description of a field. |
| `ZONDE_DESCRIPTION` | Description | domain CHAR150 | Description text (up to 150 characters). |
| `ZONDE_DESCRIPTIONS` | Description | domain ZONDO_DESCRIPTIONS | Short description text (up to 60 characters). |
| `ZONDE_DESCTAB` | Table Description | domain CHAR120 | Description of a table. |
| `ZONDE_DOMAIN` | Domain | domain CHAR50 | Name of a domain. |
| `ZONDE_E2E` | E2E Solution Scenario | domain CHAR100 | End-to-end solution scenario of a data product. |
| `ZONDE_EVENTIDACTN` | Event ID Active | domain XFELD | Event identifier of the action that triggers sending. |
| `ZONDE_FIELD50` | Field 50 Char | domain CHAR50 | Field name of up to 50 characters. |
| `ZONDE_FIELDM` | Field Main | domain CHAR120 | Main field of a table relation. |
| `ZONDE_FIELDNAME_LONG` | Field Name | domain CHAR120 | Field name (up to 120 characters). |
| `ZONDE_FIELDNAME1` | Field name part 1 | domain FDNAME | First field name of a field pair to convert. |
| `ZONDE_FIELDNAME2` | Field name part 2 | domain CHAR100 | Second field name of a field pair to convert. |
| `ZONDE_FIELDS` | Field Secondary | domain CHAR120 | Secondary field of a table relation. |
| `ZONDE_ID` | ID | domain ZONDO_ID | Numeric identifier of OneConnect configuration entries. |
| `ZONDE_IDJ` | ID Job | domain CHAR20 | Identifier of a batch execution. |
| `ZONDE_INDEX` | ID | domain NUM3 |  |
| `ZONDE_JOINTYP` | Join Type | domain ZONDO_JOINT | Join type between tables: left outer or inner. |
| `ZONDE_JSON_ID` | JSON ID | domain NUMC10 | Numeric identifier of a JSON message. |
| `ZONDE_KEYFLAG` | Key Flag | domain XFELD | Marks a column as a key field. |
| `ZONDE_LEVEL` | Level | domain NUM2 | Hierarchy level of a table in the data model. |
| `ZONDE_LOB` | Line of Business(LoB) | domain CHAR100 | Line of business of a data product. |
| `ZONDE_MEMORY` | Memory Deleted | domain BOOLEAN | Indicates whether the memory of a batch execution has been released. |
| `ZONDE_MODULE` | Module | domain CHAR10 | SAP module of a data product. |
| `ZONDE_OC_CDOBJECTCL` | Change doc. Object | domain OBJECTCL | Change document object that triggers an event. |
| `ZONDE_OC_COMMENTS` | Comments | domain CHAR88 | Comments of a log entry. |
| `ZONDE_OC_DESCRIPTION` | Description | domain CHAR250 | Description text (up to 250 characters). |
| `ZONDE_OC_DURATION` | Duration in Secs | domain ZONDO_OC_NUM30 | Duration of an execution, in seconds. |
| `ZONDE_OC_ENDP_TYPE` | EndPoint Type | domain ZONDO_OC_ENDP_TYPE | Type of destination endpoint: Restful or [Apache Kafka®](https://kafka.apache.org/). |
| `ZONDE_OC_EVENTID` | EventID | domain CHAR80 | Event identifier. |
| `ZONDE_OC_KEY` | Key | domain CHAR20 | Key value of a record in the log. |
| `ZONDE_OC_LEVEL` | Level | domain NUM3 | Hierarchy level of a table in a relation. |
| `ZONDE_OC_LOG_TYPE` | Log Type | domain ZONDO_OC_LOG_TYPE | Where logs are written: standard application log (SLG1) or a server file. |
| `ZONDE_OC_LOGID` | Execution ID | domain INT10 | Identifier of an execution log. |
| `ZONDE_OC_MODE` | Execution mode | domain ZONDO_OC_MODE | Execution mode: background or online. |
| `ZONDE_OC_NUM30` | Num30 | domain ZONDO_OC_NUM30 | Numeric value of up to 30 digits, used for counters, sizes and offsets. |
| `ZONDE_OC_REQ` | Number of Requests | domain ZONDO_OC_NUM30 | Number of requests made during an execution. |
| `ZONDE_OC_RSVARSVAR` | Variable type | domain ZONDO_OC_RSVARSVAR | Variable type for selection variables: table variable (TVARVC) or dynamic date calculation. |
| `ZONDE_OC_RSVARSVARS` | Variable type | domain ZONDO_OC_RSVARSVARS | Variable type restricted to table variables (TVARVC). |
| `ZONDE_OC_SAPVAR` | SAP Variable | domain CHAR50 | Name of an SAP variable used in selections. |
| `ZONDE_OC_SIBFTYPEID` | Object Type | domain SIBFTYPEID | Business object type that triggers an event. |
| `ZONDE_OC_SIZE` | Size of JSON sent | domain ZONDO_OC_NUM30 | Size of the JSON message sent. |
| `ZONDE_OC_STATUS` | Status send json | domain ZOND_OC_STATUS | Processing status of a sent message: reprocess, process or error. |
| `ZONDE_OC_STATUS_HEADER` | Status send json | domain ZOND_OC_STATUS | Processing status of a JSON message sent to OneConnect (process, reprocess or error). |
| `ZONDE_OC_TAG_DATA` | Tag Data | domain XFELD | Indicator that the data section is included for an entity. |
| `ZONDE_OC_TAG_METADATA` | Tag MetaData | domain XFELD | Indicator that the metadata section is included for an entity. |
| `ZONDE_OC_TAG2` | Tag2 | domain ZONDO_OC_TAG | Free-text tag (up to 200 characters) that can be assigned to an entity or event definition. |
| `ZONDE_OC_TAG3` | Tag3 | domain ZONDO_OC_TAG | Free-text tag (up to 200 characters) that can be assigned to an entity or event definition. |
| `ZONDE_OC_TAG4` | Tag4 | domain ZONDO_OC_TAG | Free-text tag (up to 200 characters) that can be assigned to an entity or event definition. |
| `ZONDE_OC_TAG5` | Tag5 | domain ZONDO_OC_TAG | Free-text tag (up to 200 characters) that can be assigned to an entity or event definition. |
| `ZONDE_OC_TRANSMEDIUM` | Transmission Medium | domain ZONDO_OC_TRANSMEDIUM | Medium used to transmit data: table, KDOC or both. |
| `ZONDE_OC_TRESENAME` | Reserved name | domain ZONDO_OC_OBJNAME | Name of a reserved word, up to 30 characters. |
| `ZONDE_OFFSET1` | Offset 1 | domain ZONDO_OFFSET | Start position (offset) of the first value in a variable's selection condition. |
| `ZONDE_OFFSET2` | Offset 2 | domain ZONDO_OFFSET | Start position (offset) of the second value in a variable's selection condition. |
| `ZONDE_OPTIONF` | Option enabled? | domain XFELD | Indicator that an option is enabled. |
| `ZONDE_PARENTREL` | Parent Relation | domain TABNAME | Name of the parent table in a relation between tables. |
| `ZONDE_POSNR` | Item Number | domain POSNR | Item number of a variant line. |
| `ZONDE_PROCESS` | Entity | domain CHAR40 | Name of the entity (business process) being modeled, up to 40 characters. |
| `ZONDE_PROCPREF` | ProcessID Prefix | domain CHAR12 | Prefix that identifies the process in the data product catalog. |
| `ZONDE_REGISTROSN` | Number of Records | domain NUMC4 | Number of records (up to four digits). |
| `ZONDE_SELFLAG` | Selection Field | domain XFELD | Indicator that a column is a selection field. |
| `ZONDE_SEQUENCE` | Sequence | domain INT3 | Sequence number that sets the processing order. |
| `ZONDE_SIGN` | Sign | domain ZONDO_SIGN | Sign of a selection condition: include (+) or exclude (-). |
| `ZONDE_SKEYFLAG` | Secondary Key Flag | domain XFELD | Indicator that a column is part of a secondary key. |
| `ZONDE_SMODULE` | Sub-Module | domain CHAR10 | Name of the sub-module that a data product belongs to. |
| `ZONDE_SOLPG` | Solution Process Group | domain CHAR100 | Solution process group that a data product belongs to. |
| `ZONDE_STRING` | String | domain STRING | Free-length text string. |
| `ZONDE_SUBMNAME` | Submodule Name | domain CHAR100 | Descriptive name of a sub-module in the data product catalog. |
| `ZONDE_SUBSEQUENCE` | Sub-Sequence | domain INT3 | Sub-sequence number within a sequence. |
| `ZONDE_TAG2` | Tag2 | domain STRING | Free-length text tag. |
| `ZONDE_TAG3` | Tag3 | domain STRING | Free-length text tag. |
| `ZONDE_TYPE` | Type of data | domain ZONDO_TIPE | Type of data of an entity: master data or transactional data. |
| `ZONDE_UPDATEDBY` | Updated By | domain USNAM | User who last updated the record. |
| `ZONDE_UPDATEDON` | Updated on | domain DATS | Date on which the record was last updated. |
| `ZONDE_VDESC` | Variant Description | domain CHAR120 | Description of a variant, up to 120 characters. |
| `ZONDE_VTYPE` | Variant Type | domain ZONDO_VTYPE | Variant type: dynamic or fixed. |
| `ZONDE_WHERE` | Where Clause |  | Text line of a selection (WHERE) condition. |
| `ZONDE_WINDOW` | Window | domain ZONDO_WINDOW | Type of selection window: single parameter, double parameter or none. |

<a id="doma"></a>

## Domains

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | CHAR 1 | Boolean flag: X means true, blank means false. |
| `ZOND_OC_STATUS` | Status send json | CHAR 2 | Processing status of a sent message: reprocess, process or error. |
| `ZONDO_ALIASFLD` | Alias Fieldname | CHAR 60 | Free-text alias for a field name (up to 60 characters, case-sensitive). |
| `ZONDO_DESCRIPTIONS` | Description | CHAR 60 | Free-text description (up to 60 characters, case-sensitive). |
| `ZONDO_ID` | ID for One Connect | NUMC 6 | Six-digit numeric identifier for OneConnect configuration entries. |
| `ZONDO_JOINT` | Join Type | CHAR 10 | Join type between tables: left outer or inner. |
| `ZONDO_OC_ENDP_TYPE` | EndPoint Type | CHAR 1 | Type of destination endpoint: Restful or Apache Kafka. |
| `ZONDO_OC_LOG_TYPE` | Log Type | CHAR 1 | Where logs are written: standard application log (SLG1) or a server file. |
| `ZONDO_OC_MODE` | Execution Mode | CHAR 1 | Execution mode: background or online. |
| `ZONDO_OC_NUM30` | Number30 | NUMC 30 | Numeric value of up to 30 digits, used for counters, sizes and durations. |
| `ZONDO_OC_OBJNAME` | DD: Domain for SAP object name | CHAR 30 | Name of an SAP repository object (up to 30 characters). |
| `ZONDO_OC_RSVARSVAR` | Variable type | CHAR 1 | Variable type for selection variables: table variable (TVARVC) or dynamic date calculation. |
| `ZONDO_OC_RSVARSVARS` | Variable type | CHAR 1 | Variable type restricted to table variables (TVARVC). |
| `ZONDO_OC_TAG` | Tag | CHAR 200 | Text of a tag in the data sent (up to 200 characters). |
| `ZONDO_OC_TRANSMEDIUM` | Transmission Medium | CHAR 1 | Transmission medium for change data: table, KDOC, or both. |
| `ZONDO_OFFSET` | Offset | INT2 5 | Position offset within a string (small integer). |
| `ZONDO_RAW` | RAW 3200 | RAW 3200 | Raw binary value of up to 3200 bytes. |
| `ZONDO_SIGN` | Sign | CHAR 1 | Sign of a range condition: plus or minus. |
| `ZONDO_TIPE` | Type | CHAR 1 | Type of data: master data or transactional data. |
| `ZONDO_TYPE` | Type | CHAR 1 | Type of data: master data or transactional data. |
| `ZONDO_VTYPE` | Variant type | CHAR 1 | Variant type: dynamic or fixed. |
| `ZONDO_WINDOW` | Window | CHAR 1 | Selection window mode: single parameter, double parameter or no window. |

<a id="shlp"></a>

## Search helps

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONSH_BUS` | Search help for Change doc |  | Lists the change document objects and business object types configured for events. |
| `ZONSH_CHD` | Search help for Change doc |  | Lists the change document objects and business object types configured for events. |
| `ZONSH_DOMAIN` | Domain |  | Lists the OneConnect domains with their description. |
| `ZONSH_ENTITY` | Entity |  | Lists the OneConnect entities by domain with their description. |
| `ZONSH_FETCH_INSTID` | Search Help instid |  | Lists the object keys and types of the records stored for resending. |
| `ZONSH_FETCH_TYPEID` | Search Help typeid |  | Lists the object keys and types of the records stored for resending. |
| `ZONSH_TABNAME` | Search help for Table name |  | Lists the tables of the data dictionary to pick a table name. |

<a id="msag"></a>

## Message classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_CL_OC` |  | 131 messages | Messages shown by the OneConnect customizing screens and classes (save results, validations, authorizations). |

<a id="nrob"></a>

## Number range objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONR_COL_A` | ID for columns in ZONTA_OC_COL_ALL | number length from ZONDO_ID; intervals are not transported | Number range used to assign IDs to the column definition records of an entity. |
| `ZONR_ENTIT` | Entity for One Connect | number length from ZONDO_ID; intervals are not transported | Number range used to assign IDs to OneConnect entities. |

<a id="tobj"></a>

## Table maintenance objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_INTCUSTC` | Internal customization | function group  | Maintenance cluster that edits together the internal customizing tables of OneConnect entities. |
| `ZONTA_DATAPRODCS` | Data Product Classification | function group ZONFG_DOMAINS | Maintenance of the data product classification (module, submodule, area and solution) per process prefix. |
| `ZONTA_DOMAINSS` | Domain Values. | function group ZONFG_ONECONNECT | Maintenance of the domain values (business domains) with their descriptions by language. |
| `ZONTA_OBJ_OCS` | Object Customizing for One Connect. | function group ZONFG_ONECONNECT | Maintenance of the main entity definitions: process, event, object type, destination layout and tags. |
| `ZONTA_OC_ANYALIAS` | Alias for Any Tables | function group ZONFG_ONECONNECT | Maintenance of the aliases given to tables used in any-table entities. |
| `ZONTA_OC_AUTHS` | Authorization object per Entity | function group ZONFG_ONECONNECT | Maintenance of the authorization object and field values required per entity. |
| `ZONTA_OC_COL_ALLS` | Column Definition for One Connect. | function group ZONFG_ONECONNECT | Maintenance of the column definitions of all entities, with aliases, key, selection and description flags and order. |
| `ZONTA_OC_COLUMNSS` | Column Definition for One Connect. | function group ZONFG_ONECONNECT | Maintenance of the column definitions of an entity (key, selection and description flags, order). |
| `ZONTA_OC_CONVS` | Column Definition for One Connect. | function group ZONFG_ONECONNECT | Maintenance of the field conversions applied to entity columns, with source and converted names and aliases. |
| `ZONTA_OC_DDICS` | Table of  DDIC objects per Entity | function group ZONFG_ONECONNECT | Maintenance of the dictionary objects associated with each entity. |
| `ZONTA_OC_ENDPS` | EndPoint data for One Connect | function group ZONFG_ONECONNECT | Maintenance of the destination endpoints of each entity (transmission medium, endpoint type). |
| `ZONTA_OC_EVENTSS` | Events for One Connect | function group ZONFG_ONECONNECT | Maintenance of the events (change document or business object type) that can trigger a send. |
| `ZONTA_OC_FETCH_RS` | Fetch Records for One Connect | function group ZONFG_OC_FETCH | Maintenance of the records of data fetches (entity, event, date, time, user, destination, status). |
| `ZONTA_OC_OTY_STRS` | Structure definition to Object Type for One Connect | function group ZFG_OC_OTY_STR | Maintenance of the structure that corresponds to each business object type. |
| `ZONTA_OC_PARAMS` | Parameter Customizing for One Connect | function group ZONFG_ONECONNECT | Maintenance of general OneConnect parameters stored as name, type and value ranges. |
| `ZONTA_OC_RESERVS` | Reserved words | function group ZONFG_ONECONNECT | Maintenance of the reserved words that cannot be used as names in entities. |
| `ZONTA_OC_VARDYNS` | Dynamic Values for Dates One Connect | function group ZONFG_ONECONNECT | Maintenance of the dynamic date values that can be used in entity filters. |
| `ZONTA_OC_VARIANTS` | One Connect variant table | function group ZONFG_ONECONNECT | Maintenance of the selection variants of each entity. |
| `ZONTA_RELATIONSS` | Relation table for One Connect | function group ZONFG_ONECONNECT | Maintenance of the table relations (joins) that make up each entity. |

<a id="vcls"></a>

## View clusters

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_INTCUST` | Internal customization | objects: ZONTA_OBJ_OC, ZONTA_RELATIONS, ZONTA_OC_COL_ALL, ZONTA_OC_COLUMNS, ZONTA_OC_PARAM, ZONTA_OC_ANYALIA, ZONTA_DOMAINS, ZONTA_OC_RESERV, ZONTA_OC_AUTH, ZONTA_OC_CONV | Groups the OneConnect customizing tables so they are maintained together. |

<a id="chdo"></a>

## Change document objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCONNBILL` | Oneconnect Bill Change Document | tables: VBRK | Change document object that records creation and changes of billing documents so OneConnect can react to them. |

<a id="sobj"></a>

## BOR object types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUS2075` | Internal Order SUB | events: CREATED_Z | Business object type that raises an event when an internal order is saved, so OneConnect can send it. |
| `ZBUSONEPR` | Price Conditions | events: CREATED, DELETE, UPDATE | Business object type that raises events when price conditions are created, updated or deleted, so OneConnect can send them. |
| `ZBUSONNECT` | OneCostTransport | events: CHANGED, CREATED | BOR object type for freight cost documents, with the events CREATED and CHANGED. |

<a id="enho"></a>

## Enhancement implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCONN_EI_MATERIAL_DOCUMENT` | One Connect Material Document Event | BADI_IMPL / MB_DOCUMENT_BADI / MB_GOODSMOVEMENT | Implements the material document BAdI so OneConnect receives an event when a material document is posted. |
| `ZONEI_INTERNAL_ORDER` | Internal order | HOOK_IMPL | Raises an event when an internal order is saved, so OneConnect can send it. |

<a id="enhc"></a>

## Composite enhancements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONECONNECTV2` |  | contains: ZONCONN_EI_MATERIAL_DOCUMENT | Groups the OneConnect material document event enhancement. |

<a id="sxci"></a>

## Classic BAdI implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCONN_EVENT_BILL` | Event Bill on VA01 | BAdI SD_CIN_LV60AU02 | Activates the billing document implementation that records change documents for OneConnect. |
| `ZONCONN_EVENT_GM` | Event Material Document | BAdI MB_DOCUMENT_BADI | Activates the material document implementation that raises a goods movement event for OneConnect. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. Microsoft and Excel are trademarks of the Microsoft group of companies. SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with the Apache Software Foundation, Microsoft Corporation, or SAP SE.
