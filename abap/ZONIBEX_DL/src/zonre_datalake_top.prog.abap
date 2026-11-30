* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include ZONRE_DATALAKE_TOP                                Modulpool        ZONRE_DATALAKE
*&
*&---------------------------------------------------------------------*
PROGRAM zonre_datalake.

TABLES: zonta_obj_dl,
        zonta_cust_dl,
        zonta_data_lake.


DATA: p_sm59  TYPE c,
      p_datal TYPE c,
      p_tabdl TYPE c,
      p_konv  TYPE c.
