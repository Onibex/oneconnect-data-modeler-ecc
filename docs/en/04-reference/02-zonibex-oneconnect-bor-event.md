**English** · [Español](../../es/04-reference/02-zonibex-oneconnect-bor-event.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_ONECONNECT_BOR_EVENT — Business object event triggers

This package raises SAP business object (BOR) events for objects that SAP does not signal on its own: fixed assets, measurement documents, project definitions and deleted deliveries. It also defines custom BOR object types with their events. OneConnect picks up these events through event linkages (SWE2) and sends the affected data.

## What it does

- **Central event raising.** `ZONCL_CENTRAL_BOR_EVENT` raises the created or changed event of the standard types for fixed assets, measurement documents and project definitions. It raises them in the update task, except for projects, which are raised immediately.
- **Fixed assets.** The enhancement `ZONEI_ASSET_BOR` raises the created or changed event when an asset is saved. The customer exit include `ZXAISU05` raises the created event for an asset. Both belong to the project `ZON_BORE`, which activates the exit `AIST0002`.
- **Measurement documents.** The enhancement `ZONIE_BOR_IK11_12` raises the created or changed event for each measurement document inserted or updated.
- **Project definitions.** The BAdI implementation `ZONIMPROJDEF_UPDATE` (class `ZCL_IM_ONIMPROJDEF_UPDATE`) raises the created or changed event before a project definition is updated.
- **Deleted deliveries.** The enhancement `ZONEI_DELIVERY_DELETE` collects the preceding documents of the deleted delivery items and calls `ZONFM_BUS2032_FROM_LIKP`, which raises the changed event of the related sales orders so that OneConnect sends them again.
- **Selection structure.** `ZONST_VBELNR` and the table type `ZONTT_VBELNR` pass the document numbers to the delivery event as a selection range.

### Custom BOR object types

Each object type has an implementation program (a subroutine pool) with the key fields of the object.

| BOR object type | Object | Events |
|---|---|---|
| `ZONBO_0015` | Profit center | CHANGED, CREATED |
| `ZONBO_1001` | Material | ZCHANGED |
| `ZONBO_1011` | Bank | CHANGED, CREATED |
| `ZONBO_1031` | Activity type | CHANGED, CREATED |
| `ZONBO10312` | Activity type | CHANGED, CREATED |
| `ZONBO_BOM` | Material BOM | CHANGED, CREATED, DELETED |
| `ZONBO_MEDO` | Measurement document | CHANGED, CREATED |
| `ZONBO_MNIT` | Maintenance item | CHANGED, CREATED |
| `ZONBO_SHIP` | Shipment | CHANGED, CREATED, DELETED |
| `ZONBO_TRCO` | Shipment cost | CHANGED, CREATED |

### Event linkages that deliver these events

The base configuration (SWE2) links the following events to the OneConnect queue function `ZONFM_QUEUE_MANAGER`, which sends the object to OneConnect.

| Object type | Event | Receiver type |
|---|---|---|
| `BUS2032` | CHANGED | `ONECONNECT_CHANGED` |
| `ZBUS0015` | CREATED | `ONECONNECT_CREATED` |
| `ZBUS0015` | CHANGED | `ONECONNECT_CHANGED` |
| `ZBUS1011` | CREATED | `ONECONNECT_CREATED` |
| `ZBUS1031_2` | CREATED | `ONECONNECT_CREATED` |
| `ZBUS1031_2` | CHANGED | `ONECONNECT_CHANGED` |

## Main entry points

| Transaction or program | Purpose |
|---|---|
| — | The package has no transaction or executable program. Everything runs automatically from the enhancements, the exit and the BAdI when the SAP document is saved or deleted. |

## Tables

This package has no transparent tables of its own. It contains only the structure `ZONST_VBELNR` and the table type `ZONTT_VBELNR`. The event linkages it relies on are stored in standard SAP configuration.

| Table | Role | Kind |
|---|---|---|
| — | No transparent tables in this package. | — |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `RA_ASSET_MODIFIKATION` | Function module (enhancement point) | End of the function: raises the asset event for each saved asset. |
| `AIST0002` | Customer exit (CMOD enhancement) | Activated by `ZON_BORE`; its include raises the asset created event. |
| `TABLE_IMRG_UPDATE` | Function module (enhancement point) | End of the function: raises the measurement document event for inserted and updated rows. |
| `PROJECTDEF_UPDATE` | Classic BAdI | Raises the project definition event before the update. |
| `SAPMV50A` / `USEREXIT_DELETE_DOCUMENT` | Program, user exit (enhancement point) | End of the form: reacts to a deleted delivery. |
| `BUS1022` | BOR type (fixed asset) | Created and changed events raised for assets. |
| `ZBUSMEADOC` | BOR type (measurement document) | Created and changed events raised for measurement documents. |
| `BUS2001` | BOR type (project definition) | Created and changed events raised for project definitions. |
| `BUS2032` | BOR type (sales order) | Changed event raised for the orders related to a deleted delivery. |
| `SWE_EVENT_CREATE` | Function module | Raises the BOR event, in the update task or immediately. |
| `ANLA`, `IMRG`, `PROJ` | Tables | Structures that supply the event keys for assets, measurement documents and projects. |

## Related user manuals

- Business events overview: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- FI events (assets): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- PM events (measurement documents, maintenance items): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md)
- PP events (bills of material): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md)
- Create and configure workflow events: [Help Center](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- [Objects of this package that the Data Modeler uses](06-object-list/zonibex-oneconnect-bor-event.md)

← Previous: [ZONIBEX_ONECONNECT](01-zonibex-oneconnect.md) · Next: [ZONIBEX_BTE](03-zonibex-bte.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
