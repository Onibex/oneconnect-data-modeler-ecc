* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZONIN_ONE_FILL_ALIAS_TOP
*&---------------------------------------------------------------------*

TABLES: zonta_data_lake,
        zonta_dl_columns.

TYPES: BEGIN OF st_alias,
         tabname TYPE tabname,
         alias   TYPE zonde_aliasf,
         cons    TYPE i,
       END OF st_alias.

DATA: gt_alias TYPE STANDARD TABLE OF zonta_dl_columns,
      gt_ind   TYPE STANDARD TABLE OF st_alias.
