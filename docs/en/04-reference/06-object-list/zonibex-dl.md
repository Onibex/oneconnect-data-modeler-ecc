**English** · [Español](../../../es/04-reference/06-object-list/zonibex-dl.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_DL`

The development objects of the package that the OneConnect Data Modeler uses, grouped by type: 221 of the 265 objects of the package and 17 of its 18 function modules. Objects that the Data Modeler does not use stay in the repository and are not listed. *Description in SAP* is the short text maintained in the system; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Transactions](#tran) | 21 |
| [Programs](#prog) | 39 |
| [Classes](#clas) | 9 |
| [Function groups](#fugr) | 5 |
| [Tables and structures](#tabl) | 27 |
| [Dictionary views](#view) | 1 |
| [Table types](#ttyp) | 42 |
| [Data elements](#dtel) | 46 |
| [Domains](#doma) | 6 |
| [Type groups](#type) | 1 |
| [Message classes](#msag) | 1 |
| [Table maintenance objects](#tobj) | 11 |
| [BOR object types](#sobj) | 1 |
| [Enhancement implementations](#enho) | 3 |
| [Classic BAdI implementations](#sxci) | 4 |
| [SICF](#sicf) | 4 |

<a id="tran"></a>

## Transactions

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONE_CONECT_SOLUTION` | One Connect Solution | program ZONIN_EXT_ONE_CONNECT | Opens a screen with a button to the manual data sending. |
| `ZONT_ALIAS` | One Connect Transactional/Master Dat | program ZONRE_ONE_FILL_ALIAS | Proposes readable field aliases from data element texts and saves them. |
| `ZONT_ANY_TABLE` | Send Any table | program ZONRE_SEND_CUSTOM_TABLE | Sends the data of any table to OneConnect, selected with a query condition. |
| `ZONT_BWE_ADDF` | One Connect Add Filters to Extractor | program ZONRE_ONE_EXT_FILTERS | Marks a field of a BW extractor as a selection field. |
| `ZONT_DATALAKE` | SAP - Data Lake | program ZONRE_DATALAKE | Opens the menu of connection, process and parameter customizing. |
| `ZONT_DATALAKE_A` | Alias Table | /*SM30 VIEWNAME=zonta_dl_alias;SHOW=X; | Maintains the table alias table. |
| `ZONT_DATALAKE_C` | Columns customizing | /*SM30 VIEWNAME=zonta_dl_columns;SHOW=X; | Maintains the field alias table. |
| `ZONT_DATALAKE_E` | Extractor key customization | /*SM30 VIEWNAME=ZONTA_DL_EXTKEY;SHOW=X; | Maintains the key fields of the BW extractors. |
| `ZONT_DATALAKE_F` | Extractor customizing filter | /*SM30 VIEWNAME=ZONTA_DL_EXTFILT;SHOW=X; | Maintains the selection filters of the BW extractors. |
| `ZONT_DATALAKE_K` | zonta_dl_param | /*SM30 VIEWNAME=zonta_dl_param;SHOW=X; | Maintains the parameter table of the data sending. |
| `ZONT_DATALAKE_M` | Extractor main customization | /*SM30 VIEWNAME=ZONTA_CUST_DLEXT;SHOW=X; | Maintains the customizing of the BW extractors. |
| `ZONT_DATALAKE_O` | Object Customizing | /*SM30 VIEWNAME=zonta_obj_dl;SHOW=X; | Maintains the business processes available for each change document object. |
| `ZONT_DATALAKE_T` | ZONTA_DATA_LAKE | /*SM30 VIEWNAME=ZONTA_DATA_LAKE;SHOW=X; | Maintains the tables and key fields sent for each process. |
| `ZONT_DATALAKE_V` | Customizing Table for One Connect | /*SM30 VIEWNAME=zonta_cust_dl;SHOW=X; | Maintains the general customizing per business process. |
| `ZONT_HIST_DL` | One Connect Transactional/Master Dat | program ZONRE_ONI_HIST_SPL | Sends to OneConnect, on demand, the transactional or master data of a business process. |
| `ZONT_HIST_DL_HR` | One Connect Transactional/Master Dat | program ZONRE_ONI_HIST_SPL_HR | Sends to OneConnect, on demand, the HR master data and organizational structure. |
| `ZONT_LONGLOG` | ONIBEX One Connect Display long log | program ZONRE_ONI_DISP_LONG_LOG | Shows the detailed send log with the response received. |
| `ZONT_ONEC_CUS` | One Connect Customizing | program ZONPG_ONEC_CUSTOMIZING | Maintains the customizing of a business process and its tables. |
| `ZONT_ONEC_FILLT` | One Connect Add Filters to Extractor | program ZONRE_ONEC_FILLT | Loads the default customizing entries of OneConnect. |
| `ZONT_ONEC_LOG` | One Connect Transactional Log | program ZONRE_ONI_DISPLAY_LOG | Shows the application log entries of OneConnect. |
| `ZONTR_DELETELOG` | Delete Logs | program ZONRE_DELETE_LOGS | Deletes the old entries of the send logs. |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUSBOM` |  | Subroutine pool | Program of the business object type ZBUSBOM (bill of material) and its key. |
| `ZONIN_EXT_ONE_CONNECT` |  | Module pool | Module pool of the screen with a button to the manual data sending. |
| `ZONIN_EXT_ONE_CONNECT_STATUO01` |  | Include | Include of ZONIN_EXT_ONE_CONNECT: status of the screen. |
| `ZONIN_EXT_ONE_CONNECT_USER_I01` |  | Include | Include of ZONIN_EXT_ONE_CONNECT: user actions of the screen. |
| `ZONIN_ONE_FILL_ALIAS_FORM` |  | Include | Include of ZONRE_ONE_FILL_ALIAS: routines that build the aliases from data element texts, save and display them. |
| `ZONIN_ONE_FILL_ALIAS_SEL` |  | Include | Include of ZONRE_ONE_FILL_ALIAS: selection screen. |
| `ZONIN_ONE_FILL_ALIAS_TOP` |  | Include | Include of ZONRE_ONE_FILL_ALIAS: global data. |
| `ZONIN_ONEC_CUSTOMIZING_F01` |  | Include | Include of ZONPG_ONEC_CUSTOMIZING: routines of the business process customizing screen. |
| `ZONIN_ONEC_CUSTOMIZING_MODULE` |  | Include | Include of ZONPG_ONEC_CUSTOMIZING: dropdown list of the business objects. |
| `ZONIN_ONEC_CUSTOMIZING_PAI` |  | Include | Include of ZONPG_ONEC_CUSTOMIZING: user actions of the screens. |
| `ZONIN_ONEC_CUSTOMIZING_PBO` |  | Include | Include of ZONPG_ONEC_CUSTOMIZING: screen setup. |
| `ZONIN_ONEC_CUSTOMIZING_TOP` |  | Include | Include of ZONPG_ONEC_CUSTOMIZING: global data. |
| `ZONIN_ONEC_FILLT_F01` |  | Include | Include of ZONRE_ONEC_FILLT: routines that load the default customizing entries. |
| `ZONIN_ONI_HIST_SPL_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include | Include of ZONRE_ONI_HIST_SPL: routines that read the selection and send the data. |
| `ZONIN_ONI_HIST_SPL_HR_F` |  | Include | Include of ZONRE_ONI_HIST_SPL_HR: routines that read the selection and send the HR data. |
| `ZONIN_ONI_HIST_SPL_HR_S` |  | Include | Include of ZONRE_ONI_HIST_SPL_HR: selection screen. |
| `ZONIN_ONI_HIST_SPL_HR_T` |  | Include | Include of ZONRE_ONI_HIST_SPL_HR: global data. |
| `ZONIN_ONI_HIST_SPL_S` |  | Include | Include of ZONRE_ONI_HIST_SPL: selection screen. |
| `ZONIN_ONI_HIST_SPL_T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include | Include of ZONRE_ONI_HIST_SPL: global data. |
| `ZONPG_ONEC_CUSTOMIZING` |  | Module pool | Screen to maintain the customizing of a business process: change document object and tables of the process. |
| `ZONRE_ABAPGIT_STANDALONE` | ZABAPGIT_STANDALONE | Executable | Standalone version of the open source abapGit tool, used to export and import the contents of the package. |
| `ZONRE_DATALAKE` |  | Module pool | Menu with the actions to open the connection, process and parameter customizing. |
| `ZONRE_DATALAKE_PAI` |  | Include | Include of ZONRE_DATALAKE: user actions that open SM59 and the customizing transactions. |
| `ZONRE_DATALAKE_PBO` |  | Include | Include of ZONRE_DATALAKE: screen setup. |
| `ZONRE_DATALAKE_TOP` |  | Include | Include of ZONRE_DATALAKE: global data. |
| `ZONRE_DELETE_COLUMNS` | Delete Columns according to SAP version | Executable | Removes from the field alias table the fields that do not exist in the table definition of the SAP release. |
| `ZONRE_DELETE_LOGS` |  | Executable | Deletes the log entries older than the retention days entered. |
| `ZONRE_ONE_EXT_FILTERS` | Add standard filters to BW extractor | Executable | Marks a field of a BW extractor as a selection field, so it can be used as a filter. |
| `ZONRE_ONE_FILL_ALIAS` | Program to Fill alias tabledata | Executable | Proposes readable field aliases from data element texts for all or selected tables and saves them, with a test mode. |
| `ZONRE_ONEC_FILLT` | Fill tables | Executable | Loads the default customizing entries: business objects, tables per process, process settings and table aliases. |
| `ZONRE_ONI_DISP_LONG_LOG` | One Connect Display long log | Executable | Shows the records of the detailed send log, with the message and the response received. |
| `ZONRE_ONI_DISPLAY_LOG` | One Connect Report Log | Executable | Shows the entries of the application log of OneConnect, filtered by date, table, key and message type. |
| `ZONRE_ONI_DISPLAY_LOG_F01` |  | Include | Include of ZONRE_ONI_DISPLAY_LOG: routines that read the log and show it. |
| `ZONRE_ONI_DISPLAY_LOG_SEL` |  | Include | Include of ZONRE_ONI_DISPLAY_LOG: selection screen. |
| `ZONRE_ONI_DISPLAY_LOG_TOP` |  | Include | Include of ZONRE_ONI_DISPLAY_LOG: global data. |
| `ZONRE_ONI_HIST_SPL` | - Onibex One Connect - | Executable | Sends to OneConnect, on demand, the transactional or master data of a business process, selected by document type, dates and filters. |
| `ZONRE_ONI_HIST_SPL_HR` | - Onibex One Connect - | Executable | Sends to OneConnect, on demand, the HR master data (personnel administration) and organizational structure. |
| `ZONRE_OUTPUT_RELEASE` | Output release | Executable | Starts the processing of the pending output messages of the sales order, delivery and billing output types (program `RSNAST00`). |
| `ZONRE_SEND_CUSTOM_TABLE` | Send internal table | Executable | Sends the data of any table to OneConnect, selected with a query condition. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZCL_IM_ONBI_BDCP_BEFORE_WR` | Imp. class for BAdI imp. ZONBI_BDCP_BEFORE_WR |  | Sends a changed material, customer or customer address to OneConnect when its change pointer is written (BAdI BDCP_BEFORE_WRITE). |
| `ZCL_IM_ONBI_PURCHDOC_POST` | Cl.implement.p.cl.add-in ZONBI_PURCHDOC_POST |  | Sends the purchase order or request for quotation to OneConnect in real time when it is posted (BAdI ME_PURCHDOC_POSTED). |
| `ZONCL_CUSTOMER_ADD_DATA` |  |  | Sends a customer to OneConnect when it is saved and raises its created or changed event (BAdI CUSTOMER_ADD_DATA). |
| `ZONCL_IM_MB_DOCUMENT_BADI` | Imp. class for BAdI imp. ZONBA_MB_DOCUMENT_BA |  | Sends each material document to OneConnect in real time when goods movements are posted (BAdI MB_DOCUMENT_BADI). |
| `ZONCL_IM_ONBA_LE_SHIPMENT` | Imp. class for BAdI imp. ZONBA_LE_SHIPMENT |  | Reports the shipments and shipment items deleted in SAP to OneConnect (BAdI BADI_LE_SHIPMENT). |
| `ZONCL_JSON_DOCUMENT` | JSON Document |  | Builds the JSON document of the data to send and posts it over HTTP to the configured SM59 destination. |
| `ZONCL_ONECONNECT_PROCESS` | ONIBEX Iventory and Price Inteface |  | Reads the data of each business process (sales, purchasing, inventory, finance, master data, HR, pricing, any table) and sends it to OneConnect, writing the result to the logs. |
| `ZONCL_ONECONNECT_VALUES` | One Connect values |  | Holds the constants of the data sending: business process names, change document object classes, parameter names and field names. |
| `ZONCL_WORKORDER_UPDATE` |  |  | Sends the production order to OneConnect when it is changed or created (BAdI WORKORDER_UPDATE). |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFG_DATA_LAKE` |  | 10 function modules, 1 RFC | Function group with the maintenance screens of the customizing tables and the modules that send data to OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DATA_LAKE` |  | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DATA_LAKE` |  | function module |  |
| &nbsp;&nbsp;&#8627; `VIEWFRAME_ZONTA_ALIAS_FULL` | Extended Table Maintenance: Upper Level | function module |  |
| &nbsp;&nbsp;&#8627; `VIEWPROC_ZONTA_ALIAS_FULL` | Lower-level extended table maintenance | function module |  |
| &nbsp;&nbsp;&#8627; `ZONFM_INTERFACE_00001110` | Send accounting documents (BTE 00001110) to OneConnect | function module | Sends an automatic accounting document to OneConnect when it is posted (business transaction event 00001110). |
| &nbsp;&nbsp;&#8627; `ZONFM_JSON_ONEC` |  | function module | Sends to OneConnect the document of an output message record, choosing the business process by its output type. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT` |  | function module, RFC | Sends to OneConnect the data of a business process or change document object according to its customizing and selected keys. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_COMMIT` | Commit function module | function module | Sends data to OneConnect in the update task of the posting. |
| &nbsp;&nbsp;&#8627; `ZONFM_SEND_CUSTOMTABLE_OC` | ZONFG_DATA_LAKE | function module | Sends the data of a table, selected by a query condition, to OneConnect. |
| `ZONFG_DL_COLUMNS` |  | 2 function modules | Function group of the maintenance dialog of the field alias table. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DL_COLUMNS` |  | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DL_COLUMNS` |  | function module |  |
| `ZONFG_DL_PARAM` | Extended Table Maintenance (Generated) | 2 function modules | Function group of the maintenance dialog of the parameter table. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.superior | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.inferior | function module |  |
| `ZONFG_KDOC` | KDOC Function group | 2 function modules | Function group of the maintenance dialog of the KDOC format customizing table. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_KDOC` | Extended Table Maintenance: Upper Level | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_KDOC` | Lower-level extended table maintenance | function module |  |
| `ZONFG_OC_DELETION` | One Connect Deletion | 2 function modules, 1 RFC | Function group with the modules that report the deleted documents to OneConnect. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_DELETE_GENERAL` | Delete needed data | function module, RFC | Reports to OneConnect the rows deleted in a document, taken from its change documents. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONEC_DEL_ANY` | Send deletions from change documents to OneConnect | function module | Reports to OneConnect the rows deleted according to the change documents of any object. |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZJSON_KEY_VALUE` | Estrucutra para JSON | Structure |  |
| `ZON_STRSDSSELOPT` | Structure for One Connect | Structure | Selection field name with its list of selection options, used to pass the keys to send. |
| `ZONST_DATA` | EOSii-991 | Structure |  |
| `ZONST_DELETION` | Deleted rows in change pointers | Structure |  |
| `ZONST_EVENTID` | Structure for Eventid | Structure |  |
| `ZONST_EVENTID_DATA` | Structure for EventID Data | Structure |  |
| `ZONST_KDOC_BASE` | KDOC structure | Structure |  |
| `ZONST_LOG_EXT` | Structure for Log extension | Structure |  |
| `ZONST_LOG_EXT_ALV` | Structure for Log in ALV | Structure |  |
| `ZONST_LOG_EXTU` | Structure for Log | Structure |  |
| `ZONST_METADATA` | Table Metadata | Structure |  |
| `ZONST_PARAMETERS` | Parameters for One Connect | Structure | Parameters of a data sending: business process, change document object, output type, log type, destination and alias option. |
| `ZONST_RFC_DB_FLD` | OneConnect field to read through RFC | Structure |  |
| `ZONTA_CUST_DL` | General Customizing for One Connect | Table, delivery class A | Customizing per business process and change document object: records per packet, lock retries, wait time and days to keep the log. |
| `ZONTA_CUST_DLEXT` | Customizing for One Connect Extractor | Table, delivery class A | Customizing per BW extractor: number of records of each packet sent. |
| `ZONTA_DATA_LAKE` | Module Customization for One Connect | Table, delivery class A | Tables and key fields sent for each business process and change document object, with their priority and last synchronization date. |
| `ZONTA_DL_ALIAS` | Column Definition for One Connect | Table, delivery class A | Business-friendly alias of each table, sent as the entity name when aliases are active. |
| `ZONTA_DL_COLUMNS` | Column Definition for One Connect | Table, delivery class A | Business-friendly alias of each field of each table, used when aliases are active. |
| `ZONTA_DL_EXTFILT` | Filters for One Connect Extractor | Table, delivery class A | Selection field of each BW extractor and whether it filters by date or by fiscal period. |
| `ZONTA_DL_EXTKEY` | Extractor Key for One Connect | Table, delivery class A | Key fields of each BW extractor. |
| `ZONTA_DL_PARAM` | Parameter Customizing for One Connect | Table, delivery class A | Parameters of the data sending, such as use of aliases, destination, pricing condition types and log options. |
| `ZONTA_INVENTORY` | Material Documents | Table, delivery class A |  |
| `ZONTA_KDOC_CUST` | KDOC Customizing | Table, delivery class A | Customizing of the KDOC format: tables of each level, their parent table and their keys. |
| `ZONTA_LOG_CON` | Connection log One Connect | Table, delivery class C | Connection log: start and end time of each send per process and change document object. |
| `ZONTA_LOG_EXT` | Extension log for One Connect | Table, delivery class C | Detailed send log: message, return code and response for each table and key sent. |
| `ZONTA_OBJ_DL` | Object Customizing for One Connect | Table, delivery class A | Business processes available for each change document object, with their data type (transactional or master data). |
| `ZVBAK` | Special table | Table, delivery class A |  |

<a id="view"></a>

## Dictionary views

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONTA_ALIAS_FULL` | Alias view | root table ZONTA_DL_COLUMNS | Maintenance view that shows the field aliases together with the alias of their table. |

<a id="ttyp"></a>

## Table types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZJSON_KEY_VALUE_T` |  | row type ZJSON_KEY_VALUE |  |
| `ZON_TRSDSSELOPT` | Select options for One Connect | row type RSDSSELOPT |  |
| `ZON_TTRSDSSELOPT` | Select options for One Connect | row type ZON_STRSDSSELOPT |  |
| `ZONTA_TT_ALIAS` | Alias for One Connect | row type ZONTA_DL_COLUMNS |  |
| `ZONTA_TT_DATA_LAKE` | Table type for DATA LAKE | row type ZONTA_DATA_LAKE |  |
| `ZONTA_TT_DL_COLUMNS` | Table type for DL_COLUMNS | row type ZONTA_DL_COLUMNS |  |
| `ZONTT_AFKO` | Table type AFKO | row type AFKO |  |
| `ZONTT_AFVV` | Table type AFVV | row type AFVV |  |
| `ZONTT_BKPF` | Table type BKPF | row type BKPF |  |
| `ZONTT_BSAD` | Table type BSAD | row type BSAD |  |
| `ZONTT_BSAK` | Table type BSAK | row type BSAK |  |
| `ZONTT_BSID` | Table type BSID | row type BSID |  |
| `ZONTT_BSIK` | Table type BSIK | row type BSIK |  |
| `ZONTT_CEPC` | Table type CEPC | row type CEPC |  |
| `ZONTT_CRHD` | Table type CRHD | row type CRHD |  |
| `ZONTT_CSKS` | Table type CSKS | row type CSKS |  |
| `ZONTT_DATA` |  | row type  |  |
| `ZONTT_DELETION` |  | row type ZONST_DELETION |  |
| `ZONTT_EBAN` | Table type EBAN | row type EBAN |  |
| `ZONTT_EKKO` | Table type EKKO | row type EKKO |  |
| `ZONTT_EKPO` | Table type EKPO | row type EKPO |  |
| `ZONTT_EVENTID_DATA` | Table type for EventID Data | row type ZONST_EVENTID_DATA |  |
| `ZONTT_FPLA` |  | row type FPLA |  |
| `ZONTT_KDOC_BASE` | KDOC base table | row type ZONST_KDOC_BASE |  |
| `ZONTT_KNA1` | Table type KNA1 | row type KNA1 |  |
| `ZONTT_KONH` | Table type KONH | row type KONH |  |
| `ZONTT_KONP` |  | row type KONP |  |
| `ZONTT_LFA1` | Table type LFA1 | row type LFA1 |  |
| `ZONTT_LIKP` | Table type LIKP | row type LIKP |  |
| `ZONTT_LOG_EXT` |  | row type ZONST_LOG_EXT |  |
| `ZONTT_MARA` | Table type MARA | row type MARA |  |
| `ZONTT_MARD` | Table type MARD | row type MARD |  |
| `ZONTT_METADATA` | Table metadata List | row type ZONST_METADATA |  |
| `ZONTT_MKPF` | Table type MKPF | row type MKPF |  |
| `ZONTT_MSEG` | Table type MSEG | row type MSEG |  |
| `ZONTT_RFC_DB_FLD` | field list table type | row type ZONST_RFC_DB_FLD |  |
| `ZONTT_SKA1` | Table type SKA1 | row type SKA1 |  |
| `ZONTT_STPO` | Table type STPO | row type STPO |  |
| `ZONTT_VBAK` | Table type VBAK | row type VBAK |  |
| `ZONTT_VBPA` | Table type VBPA | row type VBPA |  |
| `ZONTT_VBRK` | Table type VBRK | row type VBRK |  |
| `ZONTT_VTTK` | Table type VTTK | row type VTTK |  |

<a id="dtel"></a>

## Data elements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZEMDE_RESPONSE` | Response message | domain EDI_SDATA |  |
| `ZON_EXTR` | Extractor name | domain ROOSOURCED |  |
| `ZON_TYPE` | Parameter type | domain ZONDO_TIPOP |  |
| `ZONDE_ALIASF` | Field Alias |  |  |
| `ZONDE_ALIAST` | Table Alias |  |  |
| `ZONDE_AUART` | Tipo de documento |  |  |
| `ZONDE_CHAR60` | Char60 | domain CHAR60 |  |
| `ZONDE_CHECKT` | Number of times to verify locked object | domain NUMC4 |  |
| `ZONDE_DESC_OBJECT` | Data lake object type |  |  |
| `ZONDE_DESCRIP` | Description | domain CHAR150 |  |
| `ZONDE_DOC` | Documento |  |  |
| `ZONDE_END_CON` | End connection time | domain UZEIT |  |
| `ZONDE_EVENTID` | Event ID | domain CHAR80 |  |
| `ZONDE_EVENTIDACT` | Event ID Active | domain XFELD |  |
| `ZONDE_EXPLOG` | Number of days for log Expiration | domain NUMC4 |  |
| `ZONDE_ID_OBJECT` | Tipo de objeto Data lake |  |  |
| `ZONDE_ISPARENT` | Is Parent? | domain XFELD |  |
| `ZONDE_JSON` | JSON type | domain STRING |  |
| `ZONDE_KDOC` | Use KDOC format | domain BOOLEAN |  |
| `ZONDE_KEY` | Key | domain CHAR20 |  |
| `ZONDE_KEY1` | Key1 | domain RAW4 |  |
| `ZONDE_KEY2` | Key2 | domain RAW4 |  |
| `ZONDE_KEY3` | Key3 | domain ZONDO_RAW5 |  |
| `ZONDE_KEY4` | Key4 | domain RAW1 |  |
| `ZONDE_KEY5` | Key5 | domain RAW1 |  |
| `ZONDE_KEY6` | Key6 | domain RAW1 |  |
| `ZONDE_LABST_TOT` | Total Unrestricted value by Plant | domain MENG13V |  |
| `ZONDE_LASTSYNCH` | Last sync date | domain DATS |  |
| `ZONDE_LGORT` | Storloc_key | domain LGORT |  |
| `ZONDE_MAIN_LEVEL` | Main Level | domain NUM2 |  |
| `ZONDE_MATNR` | Material_key | domain MATNR |  |
| `ZONDE_NODE` | Node name | domain CHAR20 |  |
| `ZONDE_NROBJ` | ID de objeto | domain ZOND_NROBJ |  |
| `ZONDE_NUM30` | Num30 | domain ZONDO_NUM30 |  |
| `ZONDE_OBJECTID` | Object ID | domain OBJECTCL |  |
| `ZONDE_PARENT_NODE` | Parent Node name | domain CHAR30 |  |
| `ZONDE_PRIMARY` | Primary Key | domain FDNAME |  |
| `ZONDE_PRIORITY` | Priority. | domain ZONDO_PRIORITY |  |
| `ZONDE_PROCESO` | Business Process | domain CHAR40 |  |
| `ZONDE_REGISTROS` | Number of Records | domain NUMC4 |  |
| `ZONDE_SECONDARY` | Secondary Key | domain FDNAME |  |
| `ZONDE_START_CON` | Start connection time | domain UZEIT |  |
| `ZONDE_SYNCH` | Sync | domain BOOLEAN |  |
| `ZONDE_TIPO` | Type of data | domain ZONDO_TIPO |  |
| `ZONDE_WAIT` | Waiting seconds before checking the lock | domain NUMC4 |  |
| `ZONDE_WERKS` | Plant_key | domain WERKS |  |

<a id="doma"></a>

## Domains

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZOND_NROBJ` | ID de objeto | CHAR 10 |  |
| `ZONDO_NUM30` | Number30 | NUMC 30 |  |
| `ZONDO_PRIORITY` | Priority | NUMC 2 |  |
| `ZONDO_RAW5` | Raw5 | RAW 5 |  |
| `ZONDO_TIPO` | Tipo de Datos | CHAR 1 |  |
| `ZONDO_TIPOP` | Parameter type | CHAR 1 |  |

<a id="type"></a>

## Type groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONEC` | One Connect type pool |  | Type pool with the constants used by the data sending. |

<a id="msag"></a>

## Message classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_CL_DL` |  | 18 messages | Messages of the data sending programs. |

<a id="tobj"></a>

## Table maintenance objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONTA_ALIAS_FULLV` | Alias view | function group ZONFG_DATA_LAKE | Maintenance object of the alias view. |
| `ZONTA_CUST_DLEXTS` | Customizing for One Connect Extractor | function group ZONFG_DATA_LAKE | Maintenance object of the extractor customizing table. |
| `ZONTA_CUST_DLS` | General Customizing for One Connect | function group ZONFG_DATA_LAKE | Maintenance object of the general customizing table. |
| `ZONTA_DATA_LAKES` | Module Customization for One Connect | function group ZONFG_DATA_LAKE | Maintenance object of the table of tables per process. |
| `ZONTA_DL_ALIASS` | Column Definition for One Connect | function group ZONFG_DATA_LAKE | Maintenance object of the table alias table. |
| `ZONTA_DL_COLUMNSS` | Column Definition for One Connect | function group ZONFG_DL_COLUMNS | Maintenance object of the field alias table. |
| `ZONTA_DL_EXTFILTS` | Filters for One Connect Extractor | function group ZONFG_DATA_LAKE | Maintenance object of the extractor filter table. |
| `ZONTA_DL_EXTKEYS` | Extractor Key for One Connect | function group ZONFG_DATA_LAKE | Maintenance object of the extractor key table. |
| `ZONTA_DL_PARAMS` | Parameter Customizing for One Connect | function group ZONFG_DL_PARAM | Maintenance object of the parameter table. |
| `ZONTA_KDOC_CUSTS` | KDOC Customizing | function group ZONFG_KDOC | Maintenance object of the KDOC format customizing table. |
| `ZONTA_OBJ_DLS` | Object Customizing for One Connect | function group ZONFG_DATA_LAKE | Maintenance object of the business process table. |

<a id="sobj"></a>

## BOR object types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUSBOM` |  | events: CHANGED, CREATED, DELETED | Business object type for the bill of material, with category and number as key. |

<a id="enho"></a>

## Enhancement implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_EI_MB_DOCUMENT_BADI` | Inventory Mgmt One Connect | BADI_IMPL / MB_DOCUMENT_BADI / MB_GOODSMOVEMENT | Implementation of the BAdI MB_DOCUMENT_BADI that sends the material documents to OneConnect. |
| `ZON_EI_WORKORDER_UPDATE` |  | BADI_IMPL / WORKORDER_UPDATE / WORKORDER_UPDATE | Implementation of the BAdI WORKORDER_UPDATE that sends the production orders to OneConnect. |
| `ZONEI_CUSTOMER_ADD_DATA` | OneConnect Customer | BADI_IMPL / CUSTOMER_ADD_DATA / CUSTOMER_ADD_DATA | Implementation of the BAdI CUSTOMER_ADD_DATA that sends the customers to OneConnect. |

<a id="sxci"></a>

## Classic BAdI implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONBA_LE_SHIPMENT` | BADI for shipment deletion - One Connect | BAdI BADI_LE_SHIPMENT | Active implementation of the BAdI BADI_LE_SHIPMENT that reports deleted shipments. |
| `ZONBA_MB_DOCUMENT_BA` | Implementation for Inventory Mgmt One Connect | BAdI MB_DOCUMENT_BADI | Active implementation of the BAdI MB_DOCUMENT_BADI that sends the material documents. |
| `ZONBI_BDCP_BEFORE_WR` | Implementacion BDCP_BEFORE_WRITE | BAdI BDCP_BEFORE_WRITE | Active implementation of the BAdI BDCP_BEFORE_WRITE that sends changed material, customer and address data. |
| `ZONBI_PURCHDOC_POST` | OneConnect Purchase Order Real Time | BAdI ME_PURCHDOC_POSTED | Active implementation of the BAdI ME_PURCHDOC_POSTED that sends the purchase documents. |

<a id="sicf"></a>

## SICF

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `CED10048       5DD272FF627679BF7D1BFC645` |  |  | ICF node of an OData service for the extractor data, served by the SAP Gateway handler. |
| `CED10048       93CBE2D258F39F72D4A0AF9C2` |  |  | ICF node of an OData service for the extractor data, served by the SAP Gateway handler. |
| `CED10049       3B233485C2E0472EE6E218642` |  |  | ICF node of an OData service for the extractor data, served by the SAP Gateway handler. |
| `CED10049       45FF7CF2E213501C623A2E5CB` |  |  | ICF node of an OData service for the extractor data, served by the SAP Gateway handler. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Microsoft and Excel are trademarks of the Microsoft group of companies. SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with Microsoft Corporation or SAP SE.
