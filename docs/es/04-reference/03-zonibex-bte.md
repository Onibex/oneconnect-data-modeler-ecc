[English](../../en/04-reference/03-zonibex-bte.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_BTE — Disparadores de eventos de transacción de negocio

Este paquete conecta los eventos de transacción de negocio (BTE) de Contabilidad Financiera de SAP con OneConnect. Cuando SAP contabiliza un documento o cambia datos de clientes, proveedores, cuentas de mayor o tipos de cambio, el paquete lee los registros afectados y los envía a OneConnect. Cada evento se habilita con una entrada de `ZONTA_OBJ_OC` de clase `BTE_PROCESS` cuyo tipo es el número del evento.

## Qué hace

- **Puntos de entrada por evento.** SAP llama a un módulo de función por evento cuando este ocurre: `ZONFM_PROCESS_00001030` y `ZONFM_PROCESS_00001050` (documentos contables contabilizados), `ZONFM_PROCESS_00001320` (clientes), `ZONFM_PROCESS_00001421` (proveedores), `ZONFM_PROCESS_00002310` (cuentas de mayor) y `ZONFM_PROCESS_RBUS1093` (tipos de cambio). Cada uno comprueba que haya una entidad configurada para su evento antes de trabajar.
- **Documentos contables.** `ZONFM_BTE_PROCESS_ACCTDOC` envía los documentos contabilizados. Para los documentos de pago y compensación lee también las partidas compensadas.
- **Cuentas de mayor.** `ZONFM_BTE_PROCESS_GL` envía los datos maestros de cuentas de mayor. Comprueba que el destino RFC exista y registra cualquier error en el log de aplicación.
- **Clientes, proveedores y tipos de cambio.** Los módulos de evento construyen la clave de cada registro modificado, leen las relaciones de la entidad y pasan los registros a `ZONFM_BTE_PROCESS`.
- **Envío.** `ZONFM_BTE_PROCESS` envía los registros afectados a OneConnect con la configuración capturada al dispararse el evento. Los módulos de envío se ejecutan en la tarea de actualización, así que los datos se envían solo después de confirmar la transacción de SAP.

### Eventos manejados

| Evento | Dato maestro o documento | Módulo de función |
|---|---|---|
| `00001030` | Documentos contables contabilizados | `ZONFM_PROCESS_00001030` |
| `00001050` | Documentos contables contabilizados | `ZONFM_PROCESS_00001050` |
| `00001320` | Datos maestros de clientes | `ZONFM_PROCESS_00001320` |
| `00001421` | Datos maestros de proveedores | `ZONFM_PROCESS_00001421` |
| `00002310` | Datos maestros de cuentas de mayor | `ZONFM_PROCESS_00002310` |
| `RBUS1093` | Tipos de cambio | `ZONFM_PROCESS_RBUS1093` |

## Puntos de entrada

En este paquete no hay transacciones ni programas ejecutables. SAP llama a los módulos de evento una vez asignados a un producto de cliente en la configuración de BTE (transacción `FIBF`).

| Transacción o programa | Propósito |
|---|---|
| `ZONFM_PROCESS_00001030` | Módulo de proceso del evento `00001030`. Registrado para el producto `ZOCBTE` en la configuración base. |
| `ZONFM_PROCESS_00001050` | Módulo de proceso del evento `00001050`. Registrado para el producto `ZOCBTE` en la configuración base. |
| `ZONFM_PROCESS_00001320`, `ZONFM_PROCESS_00001421`, `ZONFM_PROCESS_00002310`, `ZONFM_PROCESS_RBUS1093` | Módulos de proceso de clientes, proveedores, cuentas de mayor y tipos de cambio. Para usarlos, asígnelos en la configuración de BTE. |

## Tablas

Este paquete no tiene tablas propias. Lee las siguientes tablas de otros paquetes del producto.

| Tabla | Función | Tipo |
|---|---|---|
| `ZONTA_OBJ_OC` | Define cada entidad de OneConnect. Una entrada `BTE_PROCESS` por evento habilita ese evento. | configuración |
| `ZONTA_RELATIONS` | Define cómo se unen las tablas de una entidad. | configuración |
| `ZONTA_OC_PARAM` | Parámetros generales de OneConnect, incluido el destino RFC. | configuración |
| `ZONTA_OC_ENDP` | Destinos a los que se envía una entidad. | configuración |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `00001030`, `00001050` | BTE (proceso) | Eventos de contabilización de documentos FI. |
| `00001320` | BTE (proceso) | Evento de cambios en datos maestros de clientes. |
| `00001421` | BTE (proceso) | Evento de cambios en datos maestros de proveedores. |
| `00002310` | BTE (proceso) | Evento de cambios en datos maestros de cuentas de mayor. |
| `RBUS1093` | BTE (proceso) | Evento de cambios en tipos de cambio. |
| `ZOCBTE` | Producto de cliente BTE | Producto al que se registran los módulos de evento (`TBE24`, `TBE34`). |
| `BSAK`, `BSAD` | Tabla | Partidas compensadas de proveedores y clientes que se leen para documentos de pago y compensación. |
| `TCURR` | Tabla | Tipos de cambio insertados o modificados que se leen para enviarlos. |
| `RFCDES` | Tabla | Comprueba que el destino RFC exista. |
| `DDIF_TABL_GET` | Función | Lee los campos de las tablas para construir las claves de los registros. |

## Manuales de uso relacionados

- Cómo configurar y disparar eventos en tiempo real con SAP BTE: [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte)
- Eventos BTE del módulo FI: [Help Center](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events)
- Eventos del módulo FI: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- Arquitectura y componentes: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [Objetos de este paquete que usa el Data Modeler](06-object-list/zonibex-bte.md)

← Anterior: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) · Siguiente: [ZONIBEX_BW](04-zonibex-bw.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
