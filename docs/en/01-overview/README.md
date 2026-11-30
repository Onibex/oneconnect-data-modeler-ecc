**English** · [Español](../../es/01-overview/README.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Overview

Onibex OneConnect Data Modeler is the Real-Time Data Bridge for SAP ECC. It is a visual, low-code tool installed directly inside your SAP system. Here you find what it does, how its five packages fit together and what your SAP system needs before you import them.

## The OneConnect Data Modeler in brief

The Data Modeler turns SAP data into data products. A data product (called an *entity* in the screens) is a set of SAP tables, the joins between them and the fields you choose. You define it once in the modeling transaction `ZONT_ONECM`. From then on the system reads the data, builds a JSON message and posts it over HTTP to OneConnect.

Everything runs as ABAP code in your own system. The HTTP target is a destination that you define in SM59.

### How data leaves SAP

| Path | When it runs | Where it lives |
|---|---|---|
| Batch | You start a send from a screen, a saved selection or a variant. The work is split into background jobs. | `ZONIBEX_ONECONNECT` |
| Real-time, BOR events | A business object event (for example *created* or *changed*) fires. An event linkage in SWE2 hands it to the OneConnect queue function, which sends the object. | `ZONIBEX_ONECONNECT`, `ZONIBEX_ONECONNECT_BOR_EVENT` |
| Real-time, BTE | SAP Financial Accounting calls a Business Transaction Event module after a posting or a master data change. The send runs in the update task, after the commit. | `ZONIBEX_BTE` |
| Real-time, BAdIs and enhancements | BAdI implementations, enhancements and change pointers send the data when the SAP document is saved. | `ZONIBEX_ONECONNECT`, `ZONIBEX_DL` |
| On demand (data lake layer) | You send the data of a business process, an HR selection or any table with a query condition. | `ZONIBEX_DL` |

### Key concepts

- **Entity.** A data product defined in the modeler: tables, joins, columns, conversions, authorizations and variants. Its header is stored in `ZONTA_OBJ_OC`.
- **Event.** The trigger that sends an entity automatically. It can be a BOR event, a change document object, a BTE, a BAdI or an enhancement.
- **Variant and filter.** Saved selection conditions of an entity. Dynamic values such as relative dates are resolved when the send runs.
- **Destination.** The SM59 HTTP connection to OneConnect. A secondary destination can be configured for failover.
- **Business process (data lake layer).** In `ZONIBEX_DL`, the unit of customizing: the tables and key fields sent for a change document object, with their field aliases.
- **Alias.** A readable name for a table or field, proposed from data element texts and used in the JSON message.
- **Log.** Each send is recorded in the SAP application log and in execution tables. Records kept for resending are stored separately.

## Packages and how they relate

| # | Package | Role | Reference |
|---|---|---|---|
| 1 | `ZONIBEX_ONECONNECT` | Core: entity modeling, batch and real-time sending, customizing, variants, parameters and logs | [Page](../04-reference/01-zonibex-oneconnect.md) |
| 2 | `ZONIBEX_ONECONNECT_BOR_EVENT` | Raises BOR events for objects SAP does not signal: fixed assets, measurement documents, project definitions, deleted deliveries; custom BOR object types | [Page](../04-reference/02-zonibex-oneconnect-bor-event.md) |
| 3 | `ZONIBEX_BTE` | Event modules for Financial Accounting: accounting documents, customers, vendors, G/L accounts and exchange rates | [Page](../04-reference/03-zonibex-bte.md) |
| 4 | `ZONIBEX_DL` | Data lake layer: sending by configured tables, field aliases, customizing and on-demand sending | [Page](../04-reference/05-zonibex-dl.md) |
| 5 | `ZONIBEX_BW` | Classes that support the sending of BW extractor data | [Page](../04-reference/04-zonibex-bw.md) |

The packages depend on each other as follows.

- `ZONIBEX_ONECONNECT` is the base. Import it first.
- `ZONIBEX_ONECONNECT` and `ZONIBEX_ONECONNECT_BOR_EVENT` use objects of each other (for example, the core uses the structure `ZONST_VBELNR` of the BOR package).
- `ZONIBEX_BTE` uses objects of the core package, such as its entity table `ZONTA_OBJ_OC`.
- `ZONIBEX_BW` needs objects of `ZONIBEX_DL` to activate. Import `ZONIBEX_DL` before it.

Import order: `ZONIBEX_ONECONNECT`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE`, `ZONIBEX_DL`, `ZONIBEX_BW`. The steps are in [Installation](../02-installation/README.md). The [object list](../04-reference/06-object-list/README.md) describes the objects that the Data Modeler uses. This edition has no RAP package.

## SAP requirements

| Item | Value |
|---|---|
| Product | SAP ECC 6.0 (the source system is EhP6, SAP_APPL 616) |
| Minimum SAP NetWeaver / SAP_BASIS | 7.40 SP08. The source was checked with abaplint at the `v740sp08` level; it fails at `v740sp05`. |
| Source system | SAP_BASIS 7.40 SP21 |
| Import tool | abapGit. The export was made with version 1.121.0. |
| Network | An HTTP destination (SM59, type G) from SAP to OneConnect |

abapGit does not carry customizing such as SM30 content, event linkages (SWE2), BTE assignments (FIBF), output determination (NACE) or SM59 destinations. Those are set after the import; see [Installation](../02-installation/README.md).

← Previous: [Documentation index](../README.md) · Next: [Installation](../02-installation/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
