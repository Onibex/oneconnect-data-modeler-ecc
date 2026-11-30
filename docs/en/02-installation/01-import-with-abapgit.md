**English** · [Español](../../es/02-installation/01-import-with-abapgit.md) | [↑ Installation](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# Importing the packages with abapGit

The [`abap/`](../../../abap) folder has one subfolder per ABAP package. Each one uses the native abapGit layout: a `.abapgit.xml` file and a `src/` folder. You import each package as its own **offline** repository in abapGit.

## Requirements

- **SAP release.** SAP NetWeaver 7.40 SP08 or higher. The code uses ABAP 7.40 syntax and was checked against that level; support package 05 is not enough. The source system was SAP ECC 6.0 EhP6 (`SAP_BASIS` 7.40 SP21, `SAP_APPL` 616).
- **abapGit.** Install it in the target system, either as the standalone report `ZABAPGIT_STANDALONE` or as the developer edition. Version 1.121.0 of abapGit was used for the export.
- **Logon language.** English is the original language of the objects, so use an English logon for the import.
- **Authorizations.** Your user must be allowed to create development objects, and you need a workbench request to record them.

## Packages

| Folder | What it contains |
|---|---|
| [`ZONIBEX_ONECONNECT`](../../../abap/ZONIBEX_ONECONNECT) | The core: data modeling, sending, parameters and logs |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../../../abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Custom BOR events for objects that SAP does not signal |
| [`ZONIBEX_BTE`](../../../abap/ZONIBEX_BTE) | Business Transaction Events for Financial Accounting |
| [`ZONIBEX_DL`](../../../abap/ZONIBEX_DL) | Data sending from configured tables, data lake customizing and BW extractor customizing |
| [`ZONIBEX_BW`](../../../abap/ZONIBEX_BW) | Classes that support the sending of BW extractor data |

All five are included in this repository. `ZONIBEX_BW` cannot be activated without objects from `ZONIBEX_DL`, so do not skip `ZONIBEX_DL`.

## Import order

1. `ZONIBEX_ONECONNECT`
2. `ZONIBEX_ONECONNECT_BOR_EVENT`
3. `ZONIBEX_BTE`
4. `ZONIBEX_DL`
5. `ZONIBEX_BW`

The packages depend on each other:

- `ZONIBEX_ONECONNECT` and `ZONIBEX_ONECONNECT_BOR_EVENT` use each other's objects. For example, the structure `ZONST_VBELNR` is in the second one.
- `ZONIBEX_BTE` uses objects of `ZONIBEX_ONECONNECT`.
- `ZONIBEX_DL` and `ZONIBEX_ONECONNECT` also use each other's objects, such as the message class `ZON_CL_DL` and the table `ZONTA_OBJ_OC`.
- `ZONIBEX_BW` uses tables, structures and the message class `ZON_CL_DL` from `ZONIBEX_DL`, so it goes last.

Because of these circular references, some objects stay inactive after the first pull. Activate them again once the packages they refer to are in the system.

## Steps for each package

1. Zip the package folder so that `.abapgit.xml` and `src/` sit at the top level of the `.zip` file.
2. In abapGit, choose **New Offline** and create a repository for the package. Enter the package name.
3. Choose **Import zip** and select the file.
4. Choose **Pull**, then activate the objects and record them in your transport request.

## Next

The import creates development objects only. Continue with [Steps after the import](02-post-installation.md).

← Previous: [Installation](README.md) · Next: [Steps after the import](02-post-installation.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
