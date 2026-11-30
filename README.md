![Onibex OneConnect Data Modeler banner](docs/images/oneconnect-banner.png)

# Onibex OneConnect Data Modeler for SAP ECC: ABAP Packages for Real-Time SAP Data Integration

> **The Real-Time Data Bridge for SAP ECC.** A visual, low-code tool installed directly inside your SAP system.

[Quick start](#quick-start) · [Documentation](#documentation) · [Packages](#packages) · [FAQ](#faq) · [Support](SUPPORT.md)

[![Version 1.0.0](https://img.shields.io/badge/version-1.0.0-blue.svg)](CHANGELOG.md) [![SAP ECC 6.0 - NetWeaver 7.40 SP08+](https://img.shields.io/badge/SAP-ECC_6.0_%C2%B7_NW_7.40_SP08%2B-0a6ed1.svg)](#requirements) [![Languages: English · Español](https://img.shields.io/badge/Languages-English_%C2%B7_Espa%C3%B1ol-blue.svg)](#documentation)
[![Source-available: PolyForm Strict or Free Trial](https://img.shields.io/badge/licence-PolyForm%20Strict%20%7C%20Free%20Trial-6f42c1.svg)](LICENSE) [![Commercial license available](https://img.shields.io/badge/commercial_license-available-2ea44f.svg)](COMMERCIAL-LICENSE.md)

**Commercial license available:** [contact@onibex.com](mailto:contact@onibex.com) · **Licencia comercial disponible:** [contact@onibex.com](mailto:contact@onibex.com)

**Keywords:** SAP ECC, ABAP, abapGit, real-time data integration, data modeling, business transaction events, source-available

**Palabras clave:** SAP ECC, ABAP, abapGit, integración de datos en tiempo real, modelado de datos, eventos de transacción de negocio, código fuente disponible

**Languages / Idiomas:** [English](#english) · [Español](#español)

---

## English

### What the OneConnect Data Modeler does

The Onibex OneConnect Data Modeler is the first phase of OneConnect: **Model**. You install it in your SAP ECC system and use it to describe the data you want to share: which tables, which fields, which filters, and which event sends them. OneConnect then carries that data out of SAP in real time or in batches.

This repository holds its ABAP source code in the native abapGit format, together with technical documentation in English and Spanish. It does not hold the other parts of OneConnect. The day-to-day user manuals live in [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs).

**Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: the graphical editor of table joins, loading entities, fields and aliases from Excel files, sending data from BW extractors (including the extractor checker, background and delta runs, and extractor field aliases), sending documents through output messages, and the OneConnect tree menu. For the complete product, contact contact@onibex.com.

### Packages

Five ABAP packages, one folder each under [`abap/`](abap).

| Package | What it does |
|---|---|
| [`ZONIBEX_ONECONNECT`](abap/ZONIBEX_ONECONNECT) | The core: entity modeling, batch and real-time sending, variants and filters, endpoints, processing logs. See the [reference page](docs/en/04-reference/01-zonibex-oneconnect.md). |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Raises business object (BOR) events for objects that SAP does not signal, and defines custom BOR object types. See the [reference page](docs/en/04-reference/02-zonibex-oneconnect-bor-event.md). |
| [`ZONIBEX_BTE`](abap/ZONIBEX_BTE) | Connects Financial Accounting business transaction events to OneConnect: accounting documents, customers, vendors, G/L accounts and exchange rates. See the [reference page](docs/en/04-reference/03-zonibex-bte.md). |
| [`ZONIBEX_DL`](abap/ZONIBEX_DL) | Sending by configured tables: the engine that builds the JSON, field aliases, customizing, logs and on-demand sending. See the [reference page](docs/en/04-reference/05-zonibex-dl.md). |
| [`ZONIBEX_BW`](abap/ZONIBEX_BW) | Classes that support the sending of BW extractor data. Needs objects of `ZONIBEX_DL`. See the [reference page](docs/en/04-reference/04-zonibex-bw.md). |

The [object list](docs/en/04-reference/06-object-list/README.md) describes the 549 objects (of 684 in `abap/`) and the 43 function modules (of 52) that the Data Modeler uses.

### Requirements

- **SAP NetWeaver 7.40 SP08 or higher.** The packages were developed on SAP ECC 6.0 EhP6 (`SAP_BASIS` 7.40 SP21, `SAP_APPL` 616). A syntax check with abaplint for release 7.40 SP08 passes; with 7.40 SP05 it fails.
- **abapGit** in the target system, for example the standalone report `ZABAPGIT_STANDALONE` (the packages use the format of abapGit 1.121.0).
- **An English logon**: English is the original language of the objects.
- **Authorizations** for creating development objects, plus a workbench request to record them.

### Quick start

1. Zip each folder under `abap/` separately; `.abapgit.xml` and `src/` go at the top level of each zip.
2. For each package, open abapGit, add a **New Offline** repository, choose **Import zip** and then **Pull**.
3. Import in this order, and activate the objects:

   `ZONIBEX_ONECONNECT` → `ZONIBEX_ONECONNECT_BOR_EVENT` → `ZONIBEX_BTE` → `ZONIBEX_DL` → `ZONIBEX_BW`

4. Carry out the [steps after the import](docs/en/02-installation/02-post-installation.md): the RFC destination, OneConnect parameters, number range intervals, application log objects, business transaction events, event linkages and roles.

The full procedure is in [Importing the packages with abapGit](docs/en/02-installation/01-import-with-abapgit.md).

### Documentation

| English | Español |
|---|---|
| [Documentation index](docs/en/README.md) | [Índice de la documentación](docs/es/README.md) |
| [Overview](docs/en/01-overview/README.md) | [Visión general](docs/es/01-overview/README.md) |
| [Installation](docs/en/02-installation/README.md) | [Instalación](docs/es/02-installation/README.md) |
| [User manuals](docs/en/03-user-manuals/README.md) | [Manuales de usuario](docs/es/03-user-manuals/README.md) |
| [Reference](docs/en/04-reference/README.md) | [Referencia](docs/es/04-reference/README.md) |

### How to use this repository

- **Read it** to see what each package does and which SAP standard objects it builds on.
- **Install it** in your SAP system by following the quick start above.
- **Change it** by following [CONTRIBUTING.md](CONTRIBUTING.md). Keep the abapGit folder structure intact so that the packages can be imported again.
- Do not commit `.zip` files. The repository holds the unpacked files.

### Where to start

| You are... | Start here |
|---|---|
| New to the product | [Overview](docs/en/01-overview/README.md) |
| Installing it in an SAP system | [Importing the packages with abapGit](docs/en/02-installation/01-import-with-abapgit.md) |
| Configuring it after the import | [Steps after the import](docs/en/02-installation/02-post-installation.md) |
| Looking for how to use it day to day | [User manuals](docs/en/03-user-manuals/README.md) |
| Looking for a specific object | [Object list](docs/en/04-reference/06-object-list/README.md) |
| Reporting a problem | [SUPPORT.md](SUPPORT.md) |

### FAQ

**Is this open source?**
No. It is source-available under PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0: noncommercial use, research, evaluation and personal study are permitted, and production or any other commercial use requires a commercial license from Onibex, LLC. See [License, contributing and support](#license-contributing-and-support).

**Which SAP release do I need?**
SAP NetWeaver 7.40 SP08 or higher. The code uses ABAP 7.40 syntax up to support package 08.

**In which order do I import the packages?**
`ZONIBEX_ONECONNECT`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE`, `ZONIBEX_DL`, `ZONIBEX_BW`. Some objects only activate once a package they reference is in the system; activate them after the next import.

**Why does `ZONIBEX_BW` fail to activate?**
It uses tables, structures and the message class `ZON_CL_DL` of `ZONIBEX_DL`. Import `ZONIBEX_DL` first.

**Why is there no `.abapgit.xml` at the root of the repository?**
Each package is its own abapGit repository, so each folder of `abap/` carries its own `.abapgit.xml`. Import them one by one as offline repositories.

**Where are the user manuals?**
In [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) and the [Onibex Help Center](https://help.onibex.com/portal/en/kb). The [user manuals](docs/en/03-user-manuals/README.md) page indexes them.

**How do I report a security vulnerability?**
With GitHub private vulnerability reporting, not a public issue. See [SECURITY.md](SECURITY.md).

**Is there a version for SAP S/4HANA or for older SAP releases?**
Yes. Versions of the OneConnect Data Modeler for other SAP releases are available from Onibex: write to [contact@onibex.com](mailto:contact@onibex.com).

**Who do I contact about licensing or production use?**
[contact@onibex.com](mailto:contact@onibex.com). For support: [support@onibex.com](mailto:support@onibex.com).

### Related solutions

| Repository | What it is |
|---|---|
| [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) | The OneConnect documentation hub: the SAP Data Modeler manuals and the other phases of the platform. |
| [`Onibex/agentic-semantic-knowledge-ask`](https://github.com/Onibex/agentic-semantic-knowledge-ask) | Onibex ASK: ask enterprise data questions in plain language and get governed SQL from a semantic layer. |
| [`Onibex/ecommerce-docs`](https://github.com/Onibex/ecommerce-docs) | The documentation hub of Onibex eCommerce 360°. |

### About Onibex

Onibex builds OneConnect, the real-time data bridge for SAP ECC. The Data Modeler is its visual, low-code modeling tool, installed directly inside the SAP system.

- Website: [onibex.com](https://onibex.com/)
- Email: [contact@onibex.com](mailto:contact@onibex.com)
- Support: [support@onibex.com](mailto:support@onibex.com)

### Citation

If you reference this project, please cite it with the metadata in [`CITATION.cff`](CITATION.cff).

### License, contributing and support

**Source-available, not open source.** Licensed under
**[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** OR
**[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, at your
option: noncommercial use, research, evaluation and personal study are permitted indefinitely
under Strict, or you can evaluate the software for your business for **less than 32 consecutive
calendar days** under Free Trial. Production or any other commercial use requires a commercial
license from [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): the full terms.
- [`NOTICE`](NOTICE): copyright, third-party and trademark notices.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): how to license production use.
- **Commercial license available:** write to [contact@onibex.com](mailto:contact@onibex.com).
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): the third-party code included, and the terms of each piece.
- Contributing: [CONTRIBUTING.md](CONTRIBUTING.md)
- Security: [SECURITY.md](SECURITY.md)
- Support: [SUPPORT.md](SUPPORT.md)

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Microsoft and Excel are trademarks of the Microsoft group of companies. SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with Microsoft Corporation or SAP SE.

---

## Español

### Qué hace el OneConnect Data Modeler

El Onibex OneConnect Data Modeler es la primera fase de OneConnect: **Model**. Se instala en su sistema SAP ECC y sirve para describir los datos que quiere compartir: qué tablas, qué campos, qué filtros y qué evento los envía. Después OneConnect saca esos datos de SAP en tiempo real o por lotes.

Este repositorio contiene su código fuente ABAP en el formato nativo de abapGit, junto con documentación técnica en inglés y español. No contiene las demás partes de OneConnect. Los manuales de uso diario están en [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs).

**Edición pública.** Algunas funciones no están incluidas en este repositorio y se reservan para quienes adquieran el producto OneConnect completo: el editor gráfico de uniones entre tablas, la carga de entidades, campos y alias desde archivos Excel, el envío de datos de extractores BW (incluidos el verificador de extractores, las ejecuciones en segundo plano y delta, y los alias de campos de extractores), el envío de documentos por mensajes de salida y el menú en árbol de OneConnect. Para el producto completo, escriba a contact@onibex.com.

### Paquetes

El código está en [`abap/`](abap): cinco paquetes ABAP, cada uno en su propia carpeta.

| Paquete | Qué hace |
|---|---|
| [`ZONIBEX_ONECONNECT`](abap/ZONIBEX_ONECONNECT) | El núcleo: modela entidades y las envía en tiempo real o por lotes; variantes y filtros, destinos, registros de procesamiento. Vea la [página de referencia](docs/es/04-reference/01-zonibex-oneconnect.md). |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Genera eventos de objetos de negocio (BOR) para objetos que SAP no señala, y define tipos de objeto BOR propios. Vea la [página de referencia](docs/es/04-reference/02-zonibex-oneconnect-bor-event.md). |
| [`ZONIBEX_BTE`](abap/ZONIBEX_BTE) | Conecta los eventos de transacción de negocio de Contabilidad Financiera con OneConnect: documentos contables, clientes, proveedores, cuentas de mayor y tipos de cambio. Vea la [página de referencia](docs/es/04-reference/03-zonibex-bte.md). |
| [`ZONIBEX_DL`](abap/ZONIBEX_DL) | Envío por tablas configuradas: el motor que arma el JSON, alias de campos, customizing, registros y envío bajo demanda. Vea la [página de referencia](docs/es/04-reference/05-zonibex-dl.md). |
| [`ZONIBEX_BW`](abap/ZONIBEX_BW) | Clases de apoyo al envío de datos de extractores BW. Necesita objetos de `ZONIBEX_DL`. Vea la [página de referencia](docs/es/04-reference/04-zonibex-bw.md). |

La [lista de objetos](docs/es/04-reference/06-object-list/README.md) describe los 549 objetos (de 684 en `abap/`) y los 43 módulos de función (de 52) que usa el Data Modeler.

### Requisitos

- **SAP NetWeaver 7.40 SP08 o superior.** Los paquetes se desarrollaron en SAP ECC 6.0 EhP6 (`SAP_BASIS` 7.40 SP21, `SAP_APPL` 616). La verificación de sintaxis con abaplint para la versión 7.40 SP08 pasa; con 7.40 SP05 falla.
- **abapGit** en el sistema de destino, por ejemplo el reporte independiente `ZABAPGIT_STANDALONE` (los paquetes usan el formato de abapGit 1.121.0).
- **Inicio de sesión en inglés**: el inglés es el idioma original de los objetos.
- **Autorizaciones** para crear objetos de desarrollo, más una orden de workbench que los registre.

### Instalación rápida

1. Comprima cada carpeta de `abap/` en su propio `.zip`, con `.abapgit.xml` y `src/` en la raíz del zip.
2. Para cada paquete, abra abapGit, agregue un repositorio **New Offline**, elija **Import zip** y después **Pull**.
3. Importe en este orden y active los objetos:

   `ZONIBEX_ONECONNECT` → `ZONIBEX_ONECONNECT_BOR_EVENT` → `ZONIBEX_BTE` → `ZONIBEX_DL` → `ZONIBEX_BW`

4. Realice los [pasos posteriores a la importación](docs/es/02-installation/02-post-installation.md): el destino RFC, los parámetros de OneConnect, los intervalos de rangos de números, los objetos de log de aplicación, los eventos de transacción de negocio, los vínculos de eventos y los roles.

Todos los pasos están en [Importar los paquetes con abapGit](docs/es/02-installation/01-import-with-abapgit.md).

### Documentación

| Español | English |
|---|---|
| [Índice de la documentación](docs/es/README.md) | [Documentation index](docs/en/README.md) |
| [Visión general](docs/es/01-overview/README.md) | [Overview](docs/en/01-overview/README.md) |
| [Instalación](docs/es/02-installation/README.md) | [Installation](docs/en/02-installation/README.md) |
| [Manuales de usuario](docs/es/03-user-manuals/README.md) | [User manuals](docs/en/03-user-manuals/README.md) |
| [Referencia](docs/es/04-reference/README.md) | [Reference](docs/en/04-reference/README.md) |

### Cómo usar este repositorio

- **Léalo** para conocer la función de cada paquete y los objetos estándar de SAP que utiliza.
- **Instálelo** en su sistema SAP siguiendo la instalación rápida de arriba.
- **Cámbielo** siguiendo [CONTRIBUTING.md](CONTRIBUTING.md). Mantenga intacta la estructura de carpetas de abapGit para poder importar los paquetes de nuevo.
- No suba archivos `.zip`. El repositorio contiene los archivos descomprimidos.

### Por dónde empezar

| Usted es... | Empiece aquí |
|---|---|
| Nuevo en el producto | [Visión general](docs/es/01-overview/README.md) |
| Quien lo instala en un sistema SAP | [Importar los paquetes con abapGit](docs/es/02-installation/01-import-with-abapgit.md) |
| Quien lo configura tras la importación | [Pasos posteriores a la importación](docs/es/02-installation/02-post-installation.md) |
| Quien busca cómo usarlo a diario | [Manuales de usuario](docs/es/03-user-manuals/README.md) |
| Quien busca un objeto concreto | [Lista de objetos](docs/es/04-reference/06-object-list/README.md) |
| Quien quiere reportar un problema | [SUPPORT.md](SUPPORT.md) |

### Preguntas frecuentes

**¿Es código abierto?**
No. Es de código fuente disponible (source-available), bajo PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0: se permiten el uso no comercial, la investigación, la evaluación y el estudio personal, y el uso en producción o cualquier otro uso comercial requiere una licencia comercial de Onibex, LLC. Vea [Licencia, contribuciones y soporte](#licencia-contribuciones-y-soporte).

**¿Qué versión de SAP necesito?**
SAP NetWeaver 7.40 SP08 o superior. El código usa sintaxis ABAP 7.40 hasta el support package 08.

**¿En qué orden importo los paquetes?**
`ZONIBEX_ONECONNECT`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE`, `ZONIBEX_DL`, `ZONIBEX_BW`. Algunos objetos solo se activan cuando el paquete que referencian ya está en el sistema; actívelos después de la siguiente importación.

**¿Por qué `ZONIBEX_BW` no se activa?**
Usa tablas, estructuras y la clase de mensajes `ZON_CL_DL` de `ZONIBEX_DL`. Importe primero `ZONIBEX_DL`.

**¿Por qué no hay un `.abapgit.xml` en la raíz del repositorio?**
Cada paquete es su propio repositorio de abapGit, así que cada carpeta de `abap/` lleva su `.abapgit.xml`. Impórtelas una por una como repositorios offline.

**¿Dónde están los manuales de usuario?**
En [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) y en el [Centro de ayuda de Onibex](https://help.onibex.com/portal/en/kb). La página de [manuales de usuario](docs/es/03-user-manuals/README.md) los indexa.

**¿Cómo reporto una vulnerabilidad de seguridad?**
Con el reporte privado de vulnerabilidades de GitHub, no con un issue público. Vea [SECURITY.md](SECURITY.md).

**¿Hay una versión para SAP S/4HANA o para versiones anteriores de SAP?**
Sí. Onibex ofrece versiones del OneConnect Data Modeler para otras versiones de SAP: escriba a [contact@onibex.com](mailto:contact@onibex.com).

**¿Con quién hablo sobre licencias o uso productivo?**
[contact@onibex.com](mailto:contact@onibex.com). Para soporte: [support@onibex.com](mailto:support@onibex.com).

### Soluciones relacionadas

| Repositorio | Qué es |
|---|---|
| [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) | Documentación de OneConnect: manuales del SAP Data Modeler y de las demás fases de la plataforma. |
| [`Onibex/agentic-semantic-knowledge-ask`](https://github.com/Onibex/agentic-semantic-knowledge-ask) | Onibex ASK: consulte datos empresariales en lenguaje natural y obtenga SQL gobernado desde una capa semántica. |
| [`Onibex/ecommerce-docs`](https://github.com/Onibex/ecommerce-docs) | El centro de documentación de Onibex eCommerce 360°. |

### Acerca de Onibex

Onibex desarrolla OneConnect, el puente de datos en tiempo real para SAP ECC. El Data Modeler es su herramienta visual de modelado, de poco código, que se instala dentro del propio sistema SAP.

- Sitio web: [onibex.com](https://onibex.com/)
- Correo: [contact@onibex.com](mailto:contact@onibex.com)
- Soporte: [support@onibex.com](mailto:support@onibex.com)

### Cómo citar

Si hace referencia a este proyecto, cítelo con los metadatos de [`CITATION.cff`](CITATION.cff).

### Licencia, contribuciones y soporte

**Código fuente disponible (source-available), no código abierto.** Licenciado bajo
**[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** O
**[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, a su
elección: bajo Strict se permiten sin límite de tiempo el uso no comercial, la investigación, la
evaluación y el estudio personal, o puede evaluar el software para su empresa durante **menos de 32
días naturales consecutivos** bajo Free Trial. El uso en producción o cualquier otro uso comercial
requiere una licencia comercial de [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): los términos completos (en inglés).
- [`NOTICE`](NOTICE): avisos de copyright, de terceros y de marcas.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): cómo licenciar el uso productivo.
- **Licencia comercial disponible:** escriba a [contact@onibex.com](mailto:contact@onibex.com).
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): el código de terceros incluido, y los términos de cada parte.
- Contribuciones: [CONTRIBUTING.md](CONTRIBUTING.md)
- Seguridad: [SECURITY.md](SECURITY.md)
- Soporte: [SUPPORT.md](SUPPORT.md)

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Microsoft y Excel son marcas del grupo de empresas Microsoft. SAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada de SAP) en Alemania y en otros países. Onibex es una empresa independiente y no cuenta con el respaldo ni el patrocinio de Microsoft Corporation ni de SAP SE, ni está afiliada a ninguna de ellas.
