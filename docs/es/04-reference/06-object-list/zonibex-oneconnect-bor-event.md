[English](../../../en/04-reference/06-object-list/zonibex-oneconnect-bor-event.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_ONECONNECT_BOR_EVENT`

Los objetos de desarrollo del paquete que usa el OneConnect Data Modeler, agrupados por tipo: 30 de los 32 objetos del paquete (su módulo de función no figura). Los objetos que el Data Modeler no usa siguen en el repositorio y no figuran en la lista. *Descripción en SAP* es el texto breve que tiene el sistema; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Programas](#prog) | 11 |
| [Clases](#clas) | 2 |
| [Tablas y estructuras](#tabl) | 1 |
| [Tipos de tabla](#ttyp) | 1 |
| [Tipos de objeto BOR](#sobj) | 10 |
| [Implementaciones de ampliación](#enho) | 3 |
| [Implementaciones de BAdI clásicas](#sxci) | 1 |
| [Proyectos de ampliación](#cmod) | 1 |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONBO_0015` | Program for object type ZBUS0015 : Profit center | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_0015 (centro de beneficio). |
| `ZONBO_1001` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_1001 (material). |
| `ZONBO_1011` | Program for object type ZBUS1011 : Bank | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_1011 (banco). |
| `ZONBO_1031` | Program for object type ZBUS1031 : Activity Type | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_1031 (clase de actividad). |
| `ZONBO_BOM` | Program for object type ZBUSBOM : Material BOM | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_BOM (lista de materiales). |
| `ZONBO_MEDO` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_MEDO (documento de medición). |
| `ZONBO_MNIT` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_MNIT (posición de mantenimiento). |
| `ZONBO_SHIP` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_SHIP (transporte). |
| `ZONBO_TRCO` | Program for object type ZBUSONNECT | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO_TRCO (costos de transporte). |
| `ZONBO10312` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZONBO10312 (clase de actividad). |
| `ZXAISU05` |  | Include | Genera un evento de negocio cuando se crea un activo fijo, para que OneConnect pueda reaccionar. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZCL_IM_ONIMPROJDEF_UPDATE` | Imp. class for BAdI imp. ZONIMPROJDEF_UPDATE |  | Dispara un evento cuando se crea o modifica una definicion de proyecto, para que OneConnect la envie. |
| `ZONCL_CENTRAL_BOR_EVENT` | Central Point for BOR Event |  | Punto unico que dispara los eventos de negocio de activos fijos, documentos de medicion y proyectos usados por OneConnect. |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONST_VBELNR` |  | Estructura | Línea de rango de selección (signo, opción, valor inferior y superior) que se usa para pasar números de documento al evento de borrado de entregas. |

<a id="ttyp"></a>

## Tipos de tabla

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONTT_VBELNR` |  | tipo de línea ZONST_VBELNR | Tabla de líneas de rango de selección de números de documento. |

<a id="sobj"></a>

## Tipos de objeto BOR

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONBO_0015` | Profit center | eventos: CHANGED, CREATED | Tipo de objeto BOR de centros de beneficio (subtipo de BUS0015) con los eventos CREATED y CHANGED. |
| `ZONBO_1001` |  | eventos: ZCHANGED | Tipo de objeto BOR de materiales (subtipo de BUS1001006) con el evento ZCHANGED. |
| `ZONBO_1011` | Bank | eventos: CHANGED, CREATED | Tipo de objeto BOR de bancos (subtipo de BUS1011) con los eventos CREATED y CHANGED. |
| `ZONBO_1031` | Activity Type | eventos: CHANGED, CREATED | Tipo de objeto BOR de clases de actividad (subtipo de BUS1031) con los eventos CREATED y CHANGED. |
| `ZONBO_BOM` | Material BOM | eventos: CHANGED, CREATED, DELETED | Tipo de objeto BOR de listas de materiales, con los eventos CREATED, CHANGED y DELETED. |
| `ZONBO_MEDO` | Measurement Document | eventos: CHANGED, CREATED | Tipo de objeto BOR de documentos de medición, con los eventos CREATED y CHANGED. |
| `ZONBO_MNIT` | Maintenance Item | eventos: CHANGED, CREATED | Tipo de objeto BOR de posiciones de mantenimiento, con los eventos CREATED y CHANGED. |
| `ZONBO_SHIP` | Shipment | eventos: CHANGED, CREATED, DELETED | Tipo de objeto BOR de transportes, con los eventos CREATED, CHANGED y DELETED. |
| `ZONBO_TRCO` | OneCostTransport | eventos: CHANGED, CREATED | Tipo de objeto BOR de documentos de costos de transporte, con los eventos CREATED y CHANGED. |
| `ZONBO10312` | Activity Type | eventos: CHANGED, CREATED | Tipo de objeto BOR de clases de actividad (independiente), con los eventos CREATED y CHANGED. |

<a id="enho"></a>

## Implementaciones de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONEI_ASSET_BOR` | BOR EVENT | HOOK_IMPL | Dispara un evento cuando se crea o modifica un activo fijo, para que OneConnect lo envie. |
| `ZONEI_DELIVERY_DELETE` | ONECONNECT Delivery Delete trigger BUS2032 | HOOK_IMPL | Al borrar una entrega, dispara el evento de modificación de sus pedidos de venta relacionados para que se envíen de nuevo a OneConnect. |
| `ZONIE_BOR_IK11_12` | BOR Event IK | HOOK_IMPL | Dispara un evento cuando se crea o modifica un documento de medicion, para que OneConnect lo envie. |

<a id="sxci"></a>

## Implementaciones de BAdI clásicas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONIMPROJDEF_UPDATE` | PROJECTDEF_UPDATE | BAdI PROJECTDEF_UPDATE | Activa la implementacion de definiciones de proyecto que dispara eventos de OneConnect para proyectos. |

<a id="cmod"></a>

## Proyectos de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_BORE` |  | ampliación: AIST0002 | Proyecto de ampliacion que dispara eventos de OneConnect ante cambios en activos fijos y documentos de medicion. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de SAP SE, ni está afiliada a ella.
