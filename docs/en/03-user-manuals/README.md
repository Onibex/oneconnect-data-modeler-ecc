**English** · [Español](../../es/03-user-manuals/README.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# User manuals

Onibex documents the day-to-day use of the Data Modeler (entities, data sending, variants, logs, endpoints and number ranges) in [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) and in the [Help Center](https://help.onibex.com/portal/en/kb). This page indexes the manuals that apply to SAP ECC and to what this repository ships. The manuals are not copied here: they live in those places, in English.

If you do not know the product yet, start with [OneConnect - General Architecture](https://help.onibex.com/portal/en/kb/articles/oneconnect-general-architecture) and the [SAP Data Modeler introduction](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/README.md).

Left out on purpose, because they do not apply to this repository: CDS views, RAP-based Z tables, Smart Gateway deployment and the features reserved for the full product (see [Reference](../04-reference/README.md)).

The manuals with system steps use `ZONT_ONECM` as the main transaction. SAP ECC has no CDS views: in the event tables, ignore the CDS and RAP columns and use the BOR ones, plus BTE.

## Overview

| # | Article | What it covers |
|---|---|---|
| 1 | [Onibex SAP Data Modeler - Functionalities](https://help.onibex.com/portal/en/kb/articles/onibex-sap-data-modeler-functionalities) | The list of Data Modeler capabilities; some (CDS views) depend on HANA. |
| 2 | [OneConnect - General Architecture](https://help.onibex.com/portal/en/kb/articles/oneconnect-general-architecture) | The three components: Data Modeler, Smart Gateway and premium connectors. |
| 3 | [Onibex - SAP Volumetry Estimation Manual](https://help.onibex.com/portal/en/kb/articles/onibex-sap-volumetry-estimation-manual) | Estimate with an Excel sheet the document volume SAP will send (`SE16N`). |

## Installation and configuration

| # | Article | What it covers |
|---|---|---|
| 1 | [SAP Transactions and Roles Required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) | Transactions and authorizations that Basis must provide before installing and operating. |
| 2 | [How to Configure the Z Range When Creating Entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) | The number ranges (`SNUM`) the Data Modeler needs; fixes the "PLEASE CONFIGURE Z RANGE" message. |
| 3 | [OneConnect Parameter Adjustments](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) | The parameter table (RFC destination, SYSID, SYSTEM_OPEN, aliases and tags) to set before sending data. |
| 4 | [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) | Create the HTTP RFC destination (host, port, path prefix, credentials) to the Smart Gateway. |
| 5 | [How to Set Up High Availability for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) | A primary and a secondary endpoint with automatic failover when the primary is unavailable. |
| 6 | [Sap Basis Version](https://help.onibex.com/portal/en/kb/articles/sap-tutorial-eng) | How to read the Basis release in *System → Status*, to compare it with the requirements. |

## Entity modeling

| # | Manual | What it covers |
|---|---|---|
| 1 | [Entity Creation and Main Customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) | Create and configure an entity in `ZONT_ONECM`: domain, tags, tables, joins, aliases, master and transactional data. |
| 2 | [Sending Data with the "ANY" Entity](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) | Create the `ANY` entity to send any SAP table without defining its structure in the model first. |
| 3 | [Working with Variants](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) | Create variants with parameters, dynamic dates and selections, reusable in runs and jobs. |

## Sending data

| # | Article | What it covers |
|---|---|---|
| 1 | [Batch Mode Entity Sending](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) | Run an entity from `ZONT_ONECM`, choosing the output type, output format (KDOC or table) and destination. |
| 2 | [Sending Z Tables from an Internal Table](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) | Send Z tables with the `ANY` entity and a Z program when the data is in an ABAP internal table. |
| 3 | [RFC Data Sending Guide – ZONCL_FETCH_DATA_V2](https://help.onibex.com/portal/en/kb/articles/rfc-data-sending-guide-zoncl-fetch-data-v2) | Send a Z table with the class `ZONCL_FETCH_DATA_V2`, with optional filters and update and delete flags. |

## Real-time events

| # | Article | What it covers |
|---|---|---|
| 1 | [Business Events in SAP: BOR and RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) | What a business event is and how it is triggered; on SAP ECC the BOR part applies. |
| 2 | [FI Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) | Finance entities, their tables and the events that trigger them. |
| 3 | [MM Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/MM_Module.md) | Materials Management entities, their tables and events. |
| 4 | [PM Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) | Plant Maintenance entities, their tables and events. |
| 5 | [PP Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) | Production Planning entities, their tables and events. |
| 6 | [QM Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/QM_Module.md) | Quality Management entities, their tables and events. |
| 7 | [SD Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/SD_Module.md) | Sales and Distribution entities, their tables and events. |
| 8 | [SAP FI Module - BTE Events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) | Per FI entity: transactions, BTE events, tables and the function modules that process them. |
| 9 | [SAP FI Module - How to configure and trigger real-time events using SAP BTE](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte) | Steps in `FIBF` to activate the BTE product and set up the entity in `ZONT_ONECM`. |
| 10 | [PFCT Transaction – Create and Configure Workflow Events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events) | Create a workflow template in `PFTC` and link its events to a function module in `SWE2`. |
| 11 | [Technical Guide: IDoc Outbound Configuration via ONECONNECT](https://help.onibex.com/portal/en/kb/articles/technical-guide-idoc-outbound-configuration-via-oneconnect) | IDocs for sales documents going out: output types, logical system, port, partner profile and distribution model. |
| 12 | [Sending IDocs Using OneConnect](https://help.onibex.com/portal/en/kb/articles/sending-idocs-using-one-connect) | Send IDocs through the Smart Gateway; the example is a sales order (ORDERS). |
| 13 | [IDOC Configuration Manual](https://help.onibex.com/portal/en/kb/articles/idoc-manual) | Configure sales IDoc outputs, with a reference table of IDoc types, output types and process codes. |

## Monitoring and recovery

| # | Manual | What it covers |
|---|---|---|
| 1 | [Working with Logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) | Choose per entity the standard log or a `.txt` file on the server, and how to review each. |
| 2 | [JSON Reprocessing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) | The P, E and R status of each message; review failed ones in `ZONT_REPRO`, change the destination and resend them. |

← Previous: [Installation](../02-installation/README.md) · Next: [Reference](../04-reference/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Microsoft and Excel are trademarks of the Microsoft group of companies. SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with Microsoft Corporation or SAP SE.
