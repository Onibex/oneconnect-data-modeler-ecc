**English** · [Español](../../es/04-reference/03-zonibex-bte.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_BTE — Business transaction event triggers

This package connects SAP Financial Accounting business transaction events (BTE) to OneConnect. When SAP posts an accounting document or changes customer, vendor, G/L account or exchange rate data, the package reads the affected records and sends them to OneConnect. Each event is enabled by a `ZONTA_OBJ_OC` entry of class `BTE_PROCESS` whose type is the event number.

## What it does

- **Event entry points.** SAP calls one function module per event when the event occurs: `ZONFM_PROCESS_00001030` and `ZONFM_PROCESS_00001050` (posted accounting documents), `ZONFM_PROCESS_00001320` (customers), `ZONFM_PROCESS_00001421` (vendors), `ZONFM_PROCESS_00002310` (G/L accounts) and `ZONFM_PROCESS_RBUS1093` (exchange rates). Each one checks that an entity is configured for its event before doing any work.
- **Accounting documents.** `ZONFM_BTE_PROCESS_ACCTDOC` sends the posted documents. For payment and clearing documents it also reads the cleared open items.
- **G/L accounts.** `ZONFM_BTE_PROCESS_GL` sends G/L account master data. It checks that the RFC destination exists and writes any error to the application log.
- **Customers, vendors and exchange rates.** The event modules build the key of each changed record, read the entity relations and hand the records to `ZONFM_BTE_PROCESS`.
- **Delivery.** `ZONFM_BTE_PROCESS` sends the affected records to OneConnect with the settings captured when the event was triggered. The send modules run in the update task, so data is sent only after the SAP transaction is committed.

### Events handled

| Event | Master data or document | Function module |
|---|---|---|
| `00001030` | Posted accounting documents | `ZONFM_PROCESS_00001030` |
| `00001050` | Posted accounting documents | `ZONFM_PROCESS_00001050` |
| `00001320` | Customer master data | `ZONFM_PROCESS_00001320` |
| `00001421` | Vendor master data | `ZONFM_PROCESS_00001421` |
| `00002310` | G/L account master data | `ZONFM_PROCESS_00002310` |
| `RBUS1093` | Exchange rates | `ZONFM_PROCESS_RBUS1093` |

## Main entry points

There are no transactions or executable programs in this package. SAP calls the event modules after they are assigned to a customer product in the BTE configuration (transaction `FIBF`).

| Transaction or program | Purpose |
|---|---|
| `ZONFM_PROCESS_00001030` | Process module for event `00001030`. Registered for the product `ZOCBTE` in the base configuration. |
| `ZONFM_PROCESS_00001050` | Process module for event `00001050`. Registered for the product `ZOCBTE` in the base configuration. |
| `ZONFM_PROCESS_00001320`, `ZONFM_PROCESS_00001421`, `ZONFM_PROCESS_00002310`, `ZONFM_PROCESS_RBUS1093` | Process modules for customers, vendors, G/L accounts and exchange rates. Assign them in the BTE configuration to use them. |

## Tables

No transparent tables belong to this package. It reads the following tables from other packages of the product.

| Table | Role | Kind |
|---|---|---|
| `ZONTA_OBJ_OC` | Defines each OneConnect entity. A `BTE_PROCESS` entry per event enables that event. | configuration |
| `ZONTA_RELATIONS` | Defines how the tables of an entity are joined. | configuration |
| `ZONTA_OC_PARAM` | General OneConnect parameters, including the RFC destination. | configuration |
| `ZONTA_OC_ENDP` | Destinations an entity is sent to. | configuration |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `00001030`, `00001050` | BTE (process) | Events for FI document posting. |
| `00001320` | BTE (process) | Event for customer master data changes. |
| `00001421` | BTE (process) | Event for vendor master data changes. |
| `00002310` | BTE (process) | Event for G/L account master data changes. |
| `RBUS1093` | BTE (process) | Event for exchange rate changes. |
| `ZOCBTE` | BTE customer product | Product the event modules are registered to (`TBE24`, `TBE34`). |
| `BSAK`, `BSAD` | Table | Cleared vendor and customer items read for payment and clearing documents. |
| `TCURR` | Table | Exchange rates inserted or updated, read for sending. |
| `RFCDES` | Table | Checks that the RFC destination exists. |
| `DDIF_TABL_GET` | Function | Reads table fields to build record keys. |

## Related user manuals

- How to configure and trigger real-time events using SAP BTE: [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte)
- FI module BTE events: [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events)
- FI module events: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- Architecture and components: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [Objects of this package that the Data Modeler uses](06-object-list/zonibex-bte.md)

← Previous: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) · Next: [ZONIBEX_BW](04-zonibex-bw.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
