**English** · [Español](../../../es/04-reference/06-object-list/zonibex-bte.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_BTE`

The development objects of the package that the OneConnect Data Modeler uses, grouped by type: the one object of the package and 9 of its 11 function modules. Objects that the Data Modeler does not use stay in the repository and are not listed. *Description in SAP* is the short text maintained in the system; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Function groups](#fugr) | 1 |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFG_OC_BTE` | BTE function group | 11 function modules | Groups the functions that send data to OneConnect when SAP posts accounting documents or changes customers, vendors, G/L accounts or exchange rates. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS` | BTE process | function module | Sends the affected records of a business event to OneConnect, using the delivery settings captured when the event was triggered. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_ACCTDOC` | BTE process | function module | Sends the accounting documents posted in FI, including open and cleared items, to OneConnect. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_GL` | BTE process | function module | Sends G/L account master data to OneConnect when an account is created or changed. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001030` | Send posted accounting documents (BTE 00001030) to OneConnect | function module | Triggers the sending of posted accounting documents to OneConnect when the FI posting event occurs. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001050` | Send posted accounting documents (BTE 00001050) to OneConnect | function module | Triggers the sending of posted accounting documents to OneConnect when the FI posting event occurs. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001320` | Send customer master data changes (BTE 00001320) to OneConnect | function module | Sends customer master data to OneConnect when a customer is created or changed. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001421` | Send vendor master data changes (BTE 00001421) to OneConnect | function module | Sends vendor master data to OneConnect when a vendor is created or changed. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00002310` | Send G/L account master data changes (BTE 00002310) to OneConnect | function module | Triggers the sending of G/L account master data to OneConnect when an account is created or changed. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_RBUS1093` | Send exchange rate changes (TCURR) to OneConnect | function module | Sends inserted, updated and deleted exchange rates to OneConnect. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
