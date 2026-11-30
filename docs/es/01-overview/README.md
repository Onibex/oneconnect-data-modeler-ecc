[English](../../en/01-overview/README.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Visión general

Onibex OneConnect Data Modeler es el Real-Time Data Bridge para SAP ECC. Es una herramienta visual y low-code que se instala directamente dentro de su sistema SAP. Esta página explica qué hace, cómo encajan sus cinco paquetes y qué necesita su sistema SAP antes de importarlos.

## El OneConnect Data Modeler en pocas palabras

El Data Modeler convierte datos de SAP en data products. Un data product (en las pantallas, una *entidad*) es un conjunto de tablas de SAP, los joins entre ellas y los campos que usted elige. Se define una sola vez en la transacción de modelado `ZONT_ONECM`. A partir de ahí el sistema lee los datos, arma un mensaje JSON y lo envía por HTTP a OneConnect.

Todo se ejecuta como código ABAP en su propio sistema. El destino HTTP es una destination que usted define en SM59.

### Cómo salen los datos de SAP

| Vía | Cuándo se ejecuta | Dónde está |
|---|---|---|
| Por lotes | Usted lanza un envío desde una pantalla, una selección guardada o una variante. El trabajo se reparte en jobs en segundo plano. | `ZONIBEX_ONECONNECT` |
| Tiempo real, eventos BOR | Se dispara un evento de un objeto de negocio (por ejemplo *creado* o *modificado*). Una vinculación de eventos en SWE2 lo entrega a la función de cola de OneConnect, que envía el objeto. | `ZONIBEX_ONECONNECT`, `ZONIBEX_ONECONNECT_BOR_EVENT` |
| Tiempo real, BTE | Contabilidad financiera de SAP llama a un módulo de Business Transaction Event tras una contabilización o un cambio de datos maestros. El envío corre en la update task, después del commit. | `ZONIBEX_BTE` |
| Tiempo real, BAdIs y enhancements | Implementaciones de BAdI, enhancements y punteros de cambio envían los datos cuando se graba el documento de SAP. | `ZONIBEX_ONECONNECT`, `ZONIBEX_DL` |
| Bajo demanda (capa data lake) | Usted envía los datos de un proceso de negocio, una selección de RR. HH. o cualquier tabla con una condición de consulta. | `ZONIBEX_DL` |

### Conceptos clave

- **Entidad.** Un data product definido en el modelador: tablas, joins, columnas, conversiones, autorizaciones y variantes. Su cabecera se guarda en `ZONTA_OBJ_OC`.
- **Evento.** El disparador que envía una entidad de forma automática. Puede ser un evento BOR, un objeto de documentos de modificación, una BTE, una BAdI o un enhancement.
- **Variante y filtro.** Condiciones de selección guardadas de una entidad. Los valores dinámicos, como las fechas relativas, se resuelven al ejecutar el envío.
- **Destination.** La conexión HTTP de SM59 hacia OneConnect. Se puede configurar una destination secundaria para failover.
- **Proceso de negocio (capa data lake).** En `ZONIBEX_DL`, la unidad de customizing: las tablas y campos clave que se envían para un objeto de documentos de modificación, con sus alias de campo.
- **Alias.** Nombre legible de una tabla o de un campo que se usa en el mensaje JSON; se propone tomando los textos de los elementos de datos.
- **Log.** Cada envío queda en el log de aplicación de SAP y en tablas de ejecución. Los registros guardados para reenvío se almacenan aparte.

## Los paquetes y sus dependencias

| # | Paquete | Función | Referencia |
|---|---|---|---|
| 1 | `ZONIBEX_ONECONNECT` | Núcleo: modela entidades y las envía en tiempo real o por lotes; customizing, variantes, parámetros y logs | [Página](../04-reference/01-zonibex-oneconnect.md) |
| 2 | `ZONIBEX_ONECONNECT_BOR_EVENT` | Dispara eventos BOR de objetos que SAP no señaliza: activos fijos, documentos de medida, definiciones de proyecto, entregas borradas; tipos de objeto BOR propios | [Página](../04-reference/02-zonibex-oneconnect-bor-event.md) |
| 3 | `ZONIBEX_BTE` | Módulos de evento para Contabilidad financiera: documentos contables, clientes, proveedores, cuentas de mayor y tipos de cambio | [Página](../04-reference/03-zonibex-bte.md) |
| 4 | `ZONIBEX_DL` | Capa data lake: envío por tablas configuradas, alias de campos, customizing y envío bajo demanda | [Página](../04-reference/05-zonibex-dl.md) |
| 5 | `ZONIBEX_BW` | Clases de apoyo al envío de datos de extractores BW | [Página](../04-reference/04-zonibex-bw.md) |

Las dependencias entre paquetes son estas.

- `ZONIBEX_ONECONNECT` es la base. Se importa primero.
- `ZONIBEX_ONECONNECT` y `ZONIBEX_ONECONNECT_BOR_EVENT` usan objetos el uno del otro (por ejemplo, el núcleo usa la estructura `ZONST_VBELNR` del paquete BOR).
- `ZONIBEX_BTE` usa objetos del paquete núcleo, como su tabla de entidades `ZONTA_OBJ_OC`.
- `ZONIBEX_BW` necesita objetos de `ZONIBEX_DL` para activarse. Importe `ZONIBEX_DL` antes.

Orden de importación: `ZONIBEX_ONECONNECT`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE`, `ZONIBEX_DL`, `ZONIBEX_BW`. Los pasos están en [Instalación](../02-installation/README.md). Cada objeto figura en la [lista de objetos](../04-reference/06-object-list/README.md). Esta edición no incluye paquete RAP.

## Requisitos de SAP

| Elemento | Valor |
|---|---|
| Producto | SAP ECC 6.0 (el sistema de origen es EhP6, SAP_APPL 616) |
| SAP NetWeaver / SAP_BASIS mínimo | 7.40 SP08. El código fuente se verificó con abaplint en el nivel `v740sp08`; falla en `v740sp05`. |
| Sistema de origen | SAP_BASIS 7.40 SP21 |
| Herramienta de importación | abapGit. La exportación se hizo con la versión 1.121.0. |
| Red | Una destination HTTP (SM59, tipo G) de SAP hacia OneConnect |

abapGit no transporta el customizing, como el contenido de SM30, las vinculaciones de eventos (SWE2), las asignaciones de BTE (FIBF), la determinación de salidas (NACE) ni las destinations de SM59. Eso se configura después de la importación; vea [Instalación](../02-installation/README.md).

← Anterior: [Índice de la documentación](../README.md) · Siguiente: [Instalación](../02-installation/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
