**English** · [Español](../../../es/04-reference/06-object-list/zonibex-oneconnect-bor-event.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_ONECONNECT_BOR_EVENT`

The development objects of the package that the OneConnect Data Modeler uses, grouped by type: 30 of the 32 objects of the package (its function module is not listed). Objects that the Data Modeler does not use stay in the repository and are not listed. *Description in SAP* is the short text maintained in the system; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Programs](#prog) | 11 |
| [Classes](#clas) | 2 |
| [Tables and structures](#tabl) | 1 |
| [Table types](#ttyp) | 1 |
| [BOR object types](#sobj) | 10 |
| [Enhancement implementations](#enho) | 3 |
| [Classic BAdI implementations](#sxci) | 1 |
| [Customer enhancement projects](#cmod) | 1 |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONBO_0015` | Program for object type ZBUS0015 : Profit center | Subroutine pool | Implementation program of the BOR object type ZONBO_0015 (profit center). |
| `ZONBO_1001` |  | Subroutine pool | Implementation program of the BOR object type ZONBO_1001 (material). |
| `ZONBO_1011` | Program for object type ZBUS1011 : Bank | Subroutine pool | Implementation program of the BOR object type ZONBO_1011 (bank). |
| `ZONBO_1031` | Program for object type ZBUS1031 : Activity Type | Subroutine pool | Implementation program of the BOR object type ZONBO_1031 (activity type). |
| `ZONBO_BOM` | Program for object type ZBUSBOM : Material BOM | Subroutine pool | Implementation program of the BOR object type ZONBO_BOM (material BOM). |
| `ZONBO_MEDO` |  | Subroutine pool | Implementation program of the BOR object type ZONBO_MEDO (measurement document). |
| `ZONBO_MNIT` |  | Subroutine pool | Implementation program of the BOR object type ZONBO_MNIT (maintenance item). |
| `ZONBO_SHIP` |  | Subroutine pool | Implementation program of the BOR object type ZONBO_SHIP (shipment). |
| `ZONBO_TRCO` | Program for object type ZBUSONNECT | Subroutine pool | Implementation program of the BOR object type ZONBO_TRCO (shipment cost). |
| `ZONBO10312` |  | Subroutine pool | Implementation program of the BOR object type ZONBO10312 (activity type). |
| `ZXAISU05` |  | Include | Raises a business event when a fixed asset is created, so OneConnect can react to it. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZCL_IM_ONIMPROJDEF_UPDATE` | Imp. class for BAdI imp. ZONIMPROJDEF_UPDATE |  | Raises an event when a project definition is created or changed, so OneConnect can send it. |
| `ZONCL_CENTRAL_BOR_EVENT` | Central Point for BOR Event |  | Single place that raises the business events for assets, meter readings and projects used by OneConnect. |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONST_VBELNR` |  | Structure | Selection-range line (sign, option, low, high) used to pass document numbers to the delivery-deletion event. |

<a id="ttyp"></a>

## Table types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONTT_VBELNR` |  | row type ZONST_VBELNR | Table of selection-range lines of document numbers. |

<a id="sobj"></a>

## BOR object types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONBO_0015` | Profit center | events: CHANGED, CREATED | BOR object type for profit centers (subtype of BUS0015) with the events CREATED and CHANGED. |
| `ZONBO_1001` |  | events: ZCHANGED | BOR object type for materials (subtype of BUS1001006) with the event ZCHANGED. |
| `ZONBO_1011` | Bank | events: CHANGED, CREATED | BOR object type for banks (subtype of BUS1011) with the events CREATED and CHANGED. |
| `ZONBO_1031` | Activity Type | events: CHANGED, CREATED | BOR object type for activity types (subtype of BUS1031) with the events CREATED and CHANGED. |
| `ZONBO_BOM` | Material BOM | events: CHANGED, CREATED, DELETED | BOR object type for material BOMs, with the events CREATED, CHANGED and DELETED. |
| `ZONBO_MEDO` | Measurement Document | events: CHANGED, CREATED | BOR object type for measurement documents, with the events CREATED and CHANGED. |
| `ZONBO_MNIT` | Maintenance Item | events: CHANGED, CREATED | BOR object type for maintenance items, with the events CREATED and CHANGED. |
| `ZONBO_SHIP` | Shipment | events: CHANGED, CREATED, DELETED | BOR object type for shipments, with the events CREATED, CHANGED and DELETED. |
| `ZONBO_TRCO` | OneCostTransport | events: CHANGED, CREATED | BOR object type for shipment cost documents, with the events CREATED and CHANGED. |
| `ZONBO10312` | Activity Type | events: CHANGED, CREATED | BOR object type for activity types (stand-alone), with the events CREATED and CHANGED. |

<a id="enho"></a>

## Enhancement implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONEI_ASSET_BOR` | BOR EVENT | HOOK_IMPL | Raises an event when a fixed asset is created or changed, so OneConnect can send it. |
| `ZONEI_DELIVERY_DELETE` | ONECONNECT Delivery Delete trigger BUS2032 | HOOK_IMPL | When a delivery is deleted, raises the changed event of its related sales orders so that they are sent again to OneConnect. |
| `ZONIE_BOR_IK11_12` | BOR Event IK | HOOK_IMPL | Raises an event when a measurement document is created or changed, so OneConnect can send it. |

<a id="sxci"></a>

## Classic BAdI implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONIMPROJDEF_UPDATE` | PROJECTDEF_UPDATE | BAdI PROJECTDEF_UPDATE | Activates the project definition implementation that raises OneConnect events for projects. |

<a id="cmod"></a>

## Customer enhancement projects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_BORE` |  | enhancement: AIST0002 | Enhancement project that raises OneConnect events for asset and measurement document changes. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
