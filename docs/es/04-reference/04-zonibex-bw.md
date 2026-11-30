[English](../../en/04-reference/04-zonibex-bw.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_BW — Clases de apoyo a extractores BW

Este paquete contiene clases e includes de apoyo al envío a OneConnect de los datos de extractores BW (DataSources). No tiene transacciones ni reportes propios; los programas que ejecutan los extractores no están disponibles en esta edición.

## Qué hace

- **Datos de extractores.** La clase `ZONCL_OC_EXT_PROCESS` arma los mensajes con los datos de extractores y escribe su log, y la clase `ZONCL_EXT_JSON_DOC` crea el documento JSON.
- **Includes de pantalla.** Los includes `ZONIN_ONECSOL_CLASS`, `ZONIN_ONECSOL_PB001` y `ZONIN_ONECSOL_TOP1` contienen declaraciones y manejadores de eventos de pantallas de selección.

## Tablas

Este paquete no tiene tablas propias; la estructura `ZONST_BAPIRET2` y el tipo de tabla `ZONTT_BAPIRET2_T` contienen mensajes de retorno. Sus clases usan estas tablas de `ZONIBEX_DL`:

| Tabla | Función | Tipo |
|---|---|---|
| `ZONTA_DL_ALIAS` | Alias de cada tabla. | configuración |
| `ZONTA_DL_COLUMNS` | Alias de cada campo de cada tabla. | configuración |
| `ZONTA_DL_PARAM` | Parámetros del envío de datos. | configuración |
| `ZONTA_CUST_DL` | Customizing por proceso de negocio y objeto de documentos de modificación. | configuración |
| `ZONTA_DATA_LAKE` | Tablas y campos clave que se envían por proceso. | configuración |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `BAL_LOG_MSG_ADD` | Módulo de función | Escribe mensajes en el log de aplicación. |
| `ROOSOURCE` | Tabla | Identifica los extractores BW, en los includes de pantalla. |

## Manuales de uso relacionados

- Configuración de destinos (SM59): [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- Configuración y revisión de logs: [GitHub](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Objetos de este paquete que usa el Data Modeler](06-object-list/zonibex-bw.md)

← Anterior: [ZONIBEX_BTE](03-zonibex-bte.md) · Siguiente: [`ZONIBEX_DL`](05-zonibex-dl.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
