[English](../../en/02-installation/01-import-with-abapgit.md) · **Español** | [↑ Instalación](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Importar los paquetes con abapGit

La carpeta [`abap/`](../../../abap) tiene una subcarpeta por paquete ABAP. Cada una usa el formato nativo de abapGit: un archivo `.abapgit.xml` y una carpeta `src/`. Cada paquete se importa como su propio repositorio **offline** en abapGit.

## Requisitos

- **Versión de SAP.** SAP NetWeaver 7.40 SP08 o superior. El código usa sintaxis ABAP 7.40 y se comprobó contra ese nivel; con el paquete de soporte 05 no alcanza. El sistema de origen fue SAP ECC 6.0 EhP6 (`SAP_BASIS` 7.40 SP21, `SAP_APPL` 616).
- **abapGit.** Instálelo en el sistema destino, ya sea como el reporte independiente `ZABAPGIT_STANDALONE` o como edición para desarrolladores. La exportación se hizo con la versión 1.121.0 de abapGit.
- **Idioma de inicio de sesión.** Los objetos se crearon en inglés. Inicie sesión en inglés para importarlos.
- **Autorizaciones.** Su usuario debe poder crear objetos de desarrollo, y necesita una orden de workbench que los registre.

## Paquetes

| Carpeta | Qué contiene |
|---|---|
| [`ZONIBEX_ONECONNECT`](../../../abap/ZONIBEX_ONECONNECT) | El núcleo: modelado de datos, envío, parámetros y logs |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../../../abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Eventos BOR propios para objetos que SAP no señaliza |
| [`ZONIBEX_BTE`](../../../abap/ZONIBEX_BTE) | Business Transaction Events de Contabilidad Financiera |
| [`ZONIBEX_DL`](../../../abap/ZONIBEX_DL) | Envío de datos desde tablas configuradas, customizing del data lake y de extractores BW |
| [`ZONIBEX_BW`](../../../abap/ZONIBEX_BW) | Clases de apoyo al envío de datos de extractores BW |

Los cinco paquetes están incluidos en este repositorio. `ZONIBEX_BW` no se puede activar sin objetos de `ZONIBEX_DL`, así que no omita `ZONIBEX_DL`.

## Orden de importación

1. `ZONIBEX_ONECONNECT`
2. `ZONIBEX_ONECONNECT_BOR_EVENT`
3. `ZONIBEX_BTE`
4. `ZONIBEX_DL`
5. `ZONIBEX_BW`

Los paquetes dependen unos de otros:

- `ZONIBEX_ONECONNECT` y `ZONIBEX_ONECONNECT_BOR_EVENT` usan objetos del otro. Por ejemplo, la estructura `ZONST_VBELNR` está en el segundo.
- `ZONIBEX_BTE` usa objetos de `ZONIBEX_ONECONNECT`.
- `ZONIBEX_DL` y `ZONIBEX_ONECONNECT` también usan objetos del otro, como la clase de mensajes `ZON_CL_DL` y la tabla `ZONTA_OBJ_OC`.
- `ZONIBEX_BW` usa tablas, estructuras y la clase de mensajes `ZON_CL_DL` de `ZONIBEX_DL`, por eso va al final.

Por estas referencias circulares, algunos objetos quedan inactivos tras el primer pull. Actívelos de nuevo cuando los paquetes a los que hacen referencia ya estén en el sistema.

## Pasos para cada paquete

1. Genere un `.zip` de la carpeta del paquete, con `.abapgit.xml` y `src/` en el primer nivel.
2. En abapGit, elija **New Offline** y cree un repositorio para el paquete. Indique el nombre del paquete.
3. Elija **Import zip** y seleccione el archivo.
4. Elija **Pull**; después active los objetos y regístrelos en su orden de transporte.

## Siguiente

La importación crea solo objetos de desarrollo. Continúe con [Pasos posteriores a la importación](02-post-installation.md).

← Anterior: [Instalación](README.md) · Siguiente: [Pasos posteriores a la importación](02-post-installation.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
