[English](../../en/03-user-manuals/README.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Manuales de usuario

El uso diario del Data Modeler (entidades, envío de datos, logs, variantes, rangos de numeración, destinos) está documentado por Onibex en [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) y en el [Help Center](https://help.onibex.com/portal/en/kb). Esta página es un índice de los manuales que aplican a SAP ECC y a lo que trae este repositorio. Los manuales no se copian aquí: viven en esos sitios, en inglés (por eso los títulos van en inglés).

Si todavía no conoce el producto, empiece por [OneConnect - General Architecture](https://help.onibex.com/portal/en/kb/articles/oneconnect-general-architecture) y por la [introducción al SAP Data Modeler](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/README.md).

Quedan fuera los manuales que no corresponden a este repositorio: vistas CDS, tablas Z con RAP, despliegue del Smart Gateway y las funciones reservadas para el producto completo (vea [Referencia](../04-reference/README.md)).

La transacción principal de los manuales con pasos de sistema es `ZONT_ONECM`. SAP ECC no tiene vistas CDS: en las tablas de eventos ignore las columnas de CDS y de RAP y use las de BOR, además de BTE.

## Visión general

| # | Artículo | De qué trata |
|---|---|---|
| 1 | [Onibex SAP Data Modeler - Functionalities](https://help.onibex.com/portal/en/kb/articles/onibex-sap-data-modeler-functionalities) | Lista de capacidades del Data Modeler; algunas (vistas CDS) dependen de HANA. |
| 2 | [OneConnect - General Architecture](https://help.onibex.com/portal/en/kb/articles/oneconnect-general-architecture) | Los tres componentes: Data Modeler, Smart Gateway y conectores premium. |
| 3 | [Onibex - SAP Volumetry Estimation Manual](https://help.onibex.com/portal/en/kb/articles/onibex-sap-volumetry-estimation-manual) | Estimar con una hoja de Excel el volumen de documentos que SAP enviará (`SE16N`). |

## Instalación y configuración

| # | Artículo | De qué trata |
|---|---|---|
| 1 | [SAP Transactions and Roles Required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) | Transacciones y autorizaciones que Basis debe tener disponibles antes de instalar y operar. |
| 2 | [How to Configure the Z Range When Creating Entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) | Los rangos de numeración (`SNUM`) que el Data Modeler necesita; resuelve el mensaje "PLEASE CONFIGURE Z RANGE". |
| 3 | [OneConnect Parameter Adjustments](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) | La tabla de parámetros (destino RFC, SYSID, SYSTEM_OPEN, alias y tags) que se configura antes de enviar datos. |
| 4 | [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) | Crear el destino RFC de tipo HTTP (host, puerto, prefijo de ruta, credenciales) hacia el Smart Gateway. |
| 5 | [How to Set Up High Availability for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) | Endpoint primario y secundario con conmutación automática si el primario no responde. |
| 6 | [Sap Basis Version](https://help.onibex.com/portal/en/kb/articles/sap-tutorial-eng) | Cómo ver el release de Basis en *System → Status*, útil para comparar con los requisitos. |

## Modelado de entidades

| # | Manual | De qué trata |
|---|---|---|
| 1 | [Entity Creation and Main Customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) | Alta y configuración de una entidad en `ZONT_ONECM`: dominio, tags, tablas, joins, alias y datos maestros o transaccionales. |
| 2 | [Sending Data with the "ANY" Entity](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) | Crear la entidad `ANY` para enviar cualquier tabla SAP sin definir antes su estructura en el modelo. |
| 3 | [Working with Variants](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) | Crear variantes con parámetros, fechas dinámicas y selecciones, reutilizables en ejecuciones y jobs. |

## Envío de datos

| # | Artículo | De qué trata |
|---|---|---|
| 1 | [Batch Mode Entity Sending](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) | Ejecutar una entidad desde `ZONT_ONECM` eligiendo tipo y formato de salida (KDOC o tabla) y destino. |
| 2 | [Sending Z Tables from an Internal Table](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) | Enviar tablas Z con la entidad `ANY` y un programa Z cuando los datos están en una tabla interna ABAP. |
| 3 | [RFC Data Sending Guide – ZONCL_FETCH_DATA_V2](https://help.onibex.com/portal/en/kb/articles/rfc-data-sending-guide-zoncl-fetch-data-v2) | Enviar una tabla Z con la clase `ZONCL_FETCH_DATA_V2`, con filtros opcionales y banderas de update y delete. |

## Eventos en tiempo real

| # | Artículo | De qué trata |
|---|---|---|
| 1 | [Business Events in SAP: BOR and RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) | Qué es un evento de negocio y cómo se dispara; en SAP ECC aplica la parte de BOR. |
| 2 | [FI Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) | Entidades de Finanzas, sus tablas y los eventos que las disparan. |
| 3 | [MM Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/MM_Module.md) | Entidades de Gestión de Materiales, sus tablas y eventos. |
| 4 | [PM Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) | Entidades de Mantenimiento de Planta, sus tablas y eventos. |
| 5 | [PP Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) | Entidades de Planificación de la Producción, sus tablas y eventos. |
| 6 | [QM Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/QM_Module.md) | Entidades de Gestión de Calidad, sus tablas y eventos. |
| 7 | [SD Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/SD_Module.md) | Entidades de Ventas y Distribución, sus tablas y eventos. |
| 8 | [SAP FI Module - BTE Events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) | Por entidad de FI: transacciones, eventos BTE, tablas y módulos de función que los procesan. |
| 9 | [SAP FI Module - How to configure and trigger real-time events using SAP BTE](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte) | Pasos en `FIBF` para activar el producto BTE y configurar la entidad en `ZONT_ONECM`. |
| 10 | [PFCT Transaction – Create and Configure Workflow Events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events) | Plantilla de workflow creada en `PFTC`, con sus eventos vinculados en `SWE2` a un módulo de función. |
| 11 | [Technical Guide: IDoc Outbound Configuration via ONECONNECT](https://help.onibex.com/portal/en/kb/articles/technical-guide-idoc-outbound-configuration-via-oneconnect) | IDocs salientes de ventas: tipos de salida, sistema lógico, puerto y perfil de socio, modelo de distribución. |
| 12 | [Sending IDocs Using OneConnect](https://help.onibex.com/portal/en/kb/articles/sending-idocs-using-one-connect) | Enviar IDocs por el Smart Gateway; el ejemplo es un pedido de venta (ORDERS). |
| 13 | [IDOC Configuration Manual](https://help.onibex.com/portal/en/kb/articles/idoc-manual) | Configurar salidas IDoc de ventas y tabla de referencia de tipos de IDoc, tipos de salida y códigos de proceso. |

## Monitoreo y recuperación

| # | Manual | De qué trata |
|---|---|---|
| 1 | [Working with Logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) | Elegir por entidad el log estándar o un archivo `.txt` en el servidor, y cómo revisar cada uno. |
| 2 | [JSON Reprocessing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) | Estados P, E y R de cada mensaje; revisar los que fallaron en `ZONT_REPRO`, cambiar el destino y reenviarlos. |

← Anterior: [Instalación](../02-installation/README.md) · Siguiente: [Referencia](../04-reference/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Microsoft y Excel son marcas del grupo de empresas Microsoft. SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de Microsoft Corporation ni de SAP SE, ni está afiliada a ninguna de ellas.
