[English](../../en/04-reference/02-zonibex-oneconnect-bor-event.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_ONECONNECT_BOR_EVENT — Disparadores de eventos de objetos de negocio

Este paquete genera eventos de objetos de negocio (BOR) para objetos que SAP no señala por sí mismo: activos fijos, documentos de medición, definiciones de proyecto y entregas eliminadas. También define tipos de objeto BOR propios con sus eventos. OneConnect recoge estos eventos mediante vínculos de eventos (SWE2) y envía los datos afectados.

## Qué hace

- **Generación central de eventos.** `ZONCL_CENTRAL_BOR_EVENT` genera el evento de creación o modificación de los tipos estándar para definiciones de proyecto, activos fijos y documentos de medición. Los genera en la tarea de actualización, salvo los de proyectos, que se generan de inmediato.
- **Activos fijos.** La mejora `ZONEI_ASSET_BOR` genera el evento de creación o modificación al grabar un activo. El include de exit de cliente `ZXAISU05` genera el evento de creación de un activo. Ambos pertenecen al proyecto `ZON_BORE`, que activa el exit `AIST0002`.
- **Documentos de medición.** La mejora `ZONIE_BOR_IK11_12` genera el evento de creación o modificación por cada documento de medición insertado o actualizado.
- **Definiciones de proyecto.** La implementación de BAdI `ZONIMPROJDEF_UPDATE` (clase `ZCL_IM_ONIMPROJDEF_UPDATE`) genera el evento de creación o modificación antes de actualizar una definición de proyecto.
- **Entregas eliminadas.** La mejora `ZONEI_DELIVERY_DELETE` reúne los documentos precedentes de las posiciones de la entrega eliminada y llama a `ZONFM_BUS2032_FROM_LIKP`, que genera el evento de modificación de los pedidos de venta relacionados para que OneConnect los envíe de nuevo.
- **Estructura de selección.** `ZONST_VBELNR` y el tipo de tabla `ZONTT_VBELNR` pasan los números de documento al evento de entregas como un rango de selección.

### Tipos de objeto BOR propios

Cada tipo de objeto tiene un programa de implementación (un pool de subrutinas) con los campos clave del objeto.

| Tipo de objeto BOR | Objeto | Eventos |
|---|---|---|
| `ZONBO_0015` | Centro de beneficio | CHANGED, CREATED |
| `ZONBO_1001` | Material | ZCHANGED |
| `ZONBO_1011` | Banco | CHANGED, CREATED |
| `ZONBO_1031` | Clase de actividad | CHANGED, CREATED |
| `ZONBO10312` | Clase de actividad | CHANGED, CREATED |
| `ZONBO_BOM` | Lista de materiales | CHANGED, CREATED, DELETED |
| `ZONBO_MEDO` | Documento de medición | CHANGED, CREATED |
| `ZONBO_MNIT` | Posición de mantenimiento | CHANGED, CREATED |
| `ZONBO_SHIP` | Transporte | CHANGED, CREATED, DELETED |
| `ZONBO_TRCO` | Costes de transporte | CHANGED, CREATED |

### Vínculos de eventos que entregan estos eventos

La configuración base (SWE2) vincula los siguientes eventos con la función de cola de OneConnect `ZONFM_QUEUE_MANAGER`, que envía el objeto a OneConnect.

| Tipo de objeto | Evento | Tipo de receptor |
|---|---|---|
| `BUS2032` | CHANGED | `ONECONNECT_CHANGED` |
| `ZBUS0015` | CREATED | `ONECONNECT_CREATED` |
| `ZBUS0015` | CHANGED | `ONECONNECT_CHANGED` |
| `ZBUS1011` | CREATED | `ONECONNECT_CREATED` |
| `ZBUS1031_2` | CREATED | `ONECONNECT_CREATED` |
| `ZBUS1031_2` | CHANGED | `ONECONNECT_CHANGED` |

## Puntos de entrada

| Transacción o programa | Propósito |
|---|---|
| — | En este paquete no hay transacciones ni programas ejecutables. Todo se ejecuta de forma automática desde las mejoras, el exit y el BAdI al grabar o eliminar el documento SAP. |

## Tablas

Este paquete no tiene tablas transparentes propias. Solo contiene la estructura `ZONST_VBELNR` y el tipo de tabla `ZONTT_VBELNR`. Los vínculos de eventos en los que se apoya se guardan en la configuración estándar de SAP.

| Tabla | Función | Tipo |
|---|---|---|
| — | Este paquete no tiene tablas transparentes. | — |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `RA_ASSET_MODIFIKATION` | Módulo de funciones (punto de mejora) | Final de la función: genera el evento del activo por cada activo grabado. |
| `AIST0002` | Exit de cliente (mejora CMOD) | Activado por `ZON_BORE`; su include genera el evento de creación del activo. |
| `TABLE_IMRG_UPDATE` | Módulo de funciones (punto de mejora) | Final de la función: genera el evento del documento de medición por las filas insertadas y actualizadas. |
| `PROJECTDEF_UPDATE` | BAdI clásico | Genera el evento de la definición de proyecto antes de la actualización. |
| `SAPMV50A` / `USEREXIT_DELETE_DOCUMENT` | Programa, user exit (punto de mejora) | Final del form: reacciona a una entrega eliminada. |
| `BUS1022` | Tipo BOR (activo fijo) | Eventos de creación y modificación generados para activos. |
| `ZBUSMEADOC` | Tipo BOR (documento de medición) | Eventos de creación y modificación generados para documentos de medición. |
| `BUS2001` | Tipo BOR (definición de proyecto) | Eventos de creación y modificación generados para definiciones de proyecto. |
| `BUS2032` | Tipo BOR (pedido de venta) | Evento de modificación generado para los pedidos relacionados con una entrega eliminada. |
| `SWE_EVENT_CREATE` | Módulo de funciones | Genera el evento BOR, en la tarea de actualización o de inmediato. |
| `ANLA`, `IMRG`, `PROJ` | Tablas | Estructuras que aportan las claves de los eventos de activos, documentos de medición y proyectos. |

## Manuales de uso relacionados

- Resumen de eventos de negocio: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- Eventos de FI (activos): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- Eventos de PM (documentos de medición, posiciones de mantenimiento): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md)
- Eventos de PP (listas de materiales): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md)
- Crear y configurar eventos de workflow: [Help Center](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- [Objetos de este paquete que usa el Data Modeler](06-object-list/zonibex-oneconnect-bor-event.md)

← Anterior: [ZONIBEX_ONECONNECT](01-zonibex-oneconnect.md) · Siguiente: [ZONIBEX_BTE](03-zonibex-bte.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
