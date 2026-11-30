* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZONIN_ONE_FILL_ALIAS_SEL
*&---------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-t01.
  PARAMETERS: p_all   RADIOBUTTON GROUP rada USER-COMMAND proc DEFAULT 'X' MODIF ID all,
              p_table RADIOBUTTON GROUP rada MODIF ID all.
  SELECT-OPTIONS: s_table FOR zonta_data_lake-tabname MODIF ID tab.

SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE TEXT-t02.
  PARAMETERS: p_short  RADIOBUTTON GROUP radb USER-COMMAND prod DEFAULT 'X' MODIF ID all,
              p_medium RADIOBUTTON GROUP radb MODIF ID all.
SELECTION-SCREEN END OF BLOCK b2.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE TEXT-t03.
  PARAMETERS: p_test  AS CHECKBOX.
SELECTION-SCREEN END OF BLOCK b3.
