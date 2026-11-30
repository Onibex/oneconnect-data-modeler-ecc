**English** · [Español](../../es/02-installation/02-post-installation.md) | [↑ Installation](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# Steps after the import

abapGit imports only the development objects. What follows is kept in SAP standard tables or cannot be transported, so each system needs it done separately. Configure only the parts you plan to use. The linked manuals are in English.

## 1. RFC destination

OneConnect Data Modeler sends its HTTP calls through a type G RFC destination, which you maintain in `SM59`. Create it following [Endpoint customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md). If you want a primary and a secondary endpoint, also read [High availability](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md). Enter the destination name in the parameter `RFC_DESTINATION` (step 2).

When the parameter `RFC_DESTINATION` (step 2) is not set, the Data Modeler sends through a destination named `ONIBEX_KDOCS`. Either give your destination that name or set the parameter.

## 2. Parameters

The table `ZONTA_OC_PARAM` sets how data is sent. Open it from transaction `ZONT_ONECM`: menu **Execution**, then **Parameter Table**. The manual [Customizing parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) explains each one. Set at least these before you send anything:

| Parameter | Value to set | Purpose |
|---|---|---|
| `RFC_DESTINATION` | The name of your RFC destination from step 1 | Endpoint that receives the data |
| `SYSID` | `X` | Sends the system ID with the data |
| `SYSTEM_OPEN` | `X` | Lets any user create, change and delete entities. Blank means closed: users can only run existing entities |
| `TRANSMISSION_MEDIUM` | `T` | Sends the data in table mode |
| `USE_ALIAS` | `X` | Sends table and column aliases instead of technical names |
| `TAG2` | A label for your SAP version | Identifies the SAP version in each entity |
| `TAG3` | Your client number | Identifies the client in each entity |

Wrong values affect the real-time extraction directly. Save the changes in a transport request.

## 3. Number ranges

abapGit imports the number range objects `ZONR_ENTIT` (entities) and `ZONR_COL_A` (columns) with no intervals. Define the intervals in `SNRO`, following [Configuring ID ranges](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md). Until they exist, creating an entity stops with the message "PLEASE CONFIGURE Z RANGE".

## 4. Application logs

The application log object of OneConnect is `ZONI_OC`. Define it in `SLG0` together with the subobjects in the table: one for each business domain, and the technical ones (marked \*). To read the log, use transaction `ZONT_OC_LOG`; see [Configuring and reviewing logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md).

| Subobject | Description |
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

Sending by configured tables (`ZONIBEX_DL`) writes to a second application log object, `ZONE_CONNECT`, with one subobject per sending process:

| Subobject | Description |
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

Real-time Financial Accounting events use Business Transaction Events. In `FIBF`, create the customer product `ZOCBTE` and activate it. Then register these function modules as process modules:

| Process | Function module |
|---|---|
| `00001030` | `ZONFM_PROCESS_00001030` |
| `00001050` | `ZONFM_PROCESS_00001050` |

Further reading: [SAP FI module – BTE events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) and [how to configure and trigger real-time events using SAP BTE](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte).

## 6. Event linkages

Event type linkages (`SWE2`) pass BOR and class events to OneConnect. The receiver is the OneConnect queue manager: a function module for BOR object types and a class for ABAP class events. Create the linkages only for the objects you will send. The table lists the linkages of the source system.

| Category | Object type | Event | Receiver type | Receiver |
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

BO means BOR object type and CL means ABAP class. Receiver types that start with `WS` start a workflow template (see step 8). For background, see [Business events overview](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md). The events of each module are in the [User manuals](../03-user-manuals/README.md).

## 7. Transactions and authorizations

Assign your users the transactions and authorizations from [SAP transactions and roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md).

## 8. Optional: workflow template

A workflow template (task type WS) built in `PFTC` can also trigger event-based sending. Details in [PFTC transaction – create and configure workflow events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events).

← Previous: [Importing the packages with abapGit](01-import-with-abapgit.md) · Next: [User manuals](../03-user-manuals/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
