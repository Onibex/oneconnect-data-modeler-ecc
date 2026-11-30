[English](../../../en/04-reference/06-object-list/zonibex-bte.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_BTE`

Los objetos de desarrollo del paquete que usa el OneConnect Data Modeler, agrupados por tipo: el objeto del paquete y 9 de sus 11 módulos de función. Los objetos que el Data Modeler no usa siguen en el repositorio y no figuran en la lista. *Descripción en SAP* es el texto breve que tiene el sistema; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Grupos de funciones](#fugr) | 1 |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFG_OC_BTE` | BTE function group | 11 módulos de función | Agrupa las funciones que envían datos a OneConnect cuando SAP contabiliza documentos o cambia clientes, proveedores, cuentas de mayor o tipos de cambio. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS` | BTE process | módulo de función | Envía a OneConnect los registros afectados por un evento de negocio, con la configuración de envío capturada al dispararse el evento. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_ACCTDOC` | BTE process | módulo de función | Envía a OneConnect los documentos contables registrados en FI, incluidas las partidas abiertas y compensadas. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_GL` | BTE process | módulo de función | Envía a OneConnect los datos maestros de cuentas de mayor cuando se crea o cambia una cuenta. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001030` | Send posted accounting documents (BTE 00001030) to OneConnect | módulo de función | Dispara el envío a OneConnect de los documentos contables contabilizados cuando ocurre el evento de contabilización FI. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001050` | Send posted accounting documents (BTE 00001050) to OneConnect | módulo de función | Dispara el envío a OneConnect de los documentos contables contabilizados cuando ocurre el evento de contabilización FI. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001320` | Send customer master data changes (BTE 00001320) to OneConnect | módulo de función | Envía a OneConnect los datos maestros de clientes cuando se crea o cambia un cliente. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001421` | Send vendor master data changes (BTE 00001421) to OneConnect | módulo de función | Envía a OneConnect los datos maestros de proveedores cuando se crea o cambia un proveedor. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00002310` | Send G/L account master data changes (BTE 00002310) to OneConnect | módulo de función | Dispara el envío a OneConnect de los datos maestros de cuentas de mayor cuando se crea o cambia una cuenta. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_RBUS1093` | Send exchange rate changes (TCURR) to OneConnect | módulo de función | Envía a OneConnect los tipos de cambio insertados, modificados y eliminados. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
