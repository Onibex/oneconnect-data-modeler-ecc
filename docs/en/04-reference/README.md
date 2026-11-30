**English** · [Español](../../es/04-reference/README.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Reference

One page per package, written at a functional level, plus a list of the development objects that the Data Modeler uses, with one line each.

**Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: the graphical editor of table joins, loading entities, fields and aliases from Excel files, sending data from BW extractors (including the extractor checker, background and delta runs, and extractor field aliases), sending documents through output messages, and the OneConnect tree menu. For the complete product, contact contact@onibex.com.

| # | Page | Summary |
|---|---|---|
| 1 | [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md) | Core package: defines entities, sends them in batch or on events, and keeps the customizing, variants, parameters and logs |
| 2 | [`ZONIBEX_ONECONNECT_BOR_EVENT`](02-zonibex-oneconnect-bor-event.md) | Raises BOR events for fixed assets, measurement documents, project definitions and deleted deliveries, and defines custom BOR object types |
| 3 | [`ZONIBEX_BTE`](03-zonibex-bte.md) | Event modules that send posted accounting documents and customer, vendor, G/L account and exchange rate changes |
| 4 | [`ZONIBEX_BW`](04-zonibex-bw.md) | Classes that support the sending of BW extractor data |
| 5 | [`ZONIBEX_DL`](05-zonibex-dl.md) | Sends data of configured tables as JSON, with field aliases, customizing, logs, on-demand programs and the customizing of BW extractors |
| 6 | [Object list](06-object-list/README.md) | The development objects of the five packages that the Data Modeler uses, with their SAP description and purpose |

← Previous: [User manuals](../03-user-manuals/README.md) · Next: [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Microsoft and Excel are trademarks of the Microsoft group of companies. SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with Microsoft Corporation or SAP SE.
