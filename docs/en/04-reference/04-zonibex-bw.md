**English** · [Español](../../es/04-reference/04-zonibex-bw.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_BW — BW extractor support classes

This package holds classes and includes that support the sending of BW extractor (DataSource) data to OneConnect. It has no transactions or reports of its own; the programs that run the extractors are not available in this edition.

## What it does

- **Extractor data.** The class `ZONCL_OC_EXT_PROCESS` builds the messages of extractor data and writes their log, and the class `ZONCL_EXT_JSON_DOC` creates the JSON document.
- **Screen includes.** The includes `ZONIN_ONECSOL_CLASS`, `ZONIN_ONECSOL_PB001` and `ZONIN_ONECSOL_TOP1` hold declarations and event handlers for selection screens.

## Tables

This package has no tables of its own; the structure `ZONST_BAPIRET2` and the table type `ZONTT_BAPIRET2_T` hold return messages. Its classes use these tables of `ZONIBEX_DL`:

| Table | Role | Kind |
|---|---|---|
| `ZONTA_DL_ALIAS` | Alias of each table. | configuration |
| `ZONTA_DL_COLUMNS` | Alias of each field of each table. | configuration |
| `ZONTA_DL_PARAM` | Parameters of the data sending. | configuration |
| `ZONTA_CUST_DL` | Customizing per business process and change document object. | configuration |
| `ZONTA_DATA_LAKE` | Tables and key fields sent per process. | configuration |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `BAL_LOG_MSG_ADD` | Function module | Writes messages to the application log. |
| `ROOSOURCE` | Table | Identifies the BW extractors, in the screen includes. |

## Related user manuals

- Destination (SM59) configuration: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- Configuring and reviewing logs: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Objects of this package that the Data Modeler uses](06-object-list/zonibex-bw.md)

← Previous: [ZONIBEX_BTE](03-zonibex-bte.md) · Next: [`ZONIBEX_DL`](05-zonibex-dl.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
