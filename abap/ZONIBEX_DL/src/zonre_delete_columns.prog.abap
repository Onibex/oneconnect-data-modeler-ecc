* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_DELETE_COLUMNS
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
*                           O N I B E X                                *
*----------------------------------------------------------------------*
* Program name  :  ZONRE_DELETE_COLUMNS                                *
* Description   :  Program to delete lines from table ZONTA_DL_COLUMNS *
*                  which are not part of current SAP version           *
*----------------------------------------------------------------------*




REPORT zonre_delete_columns.
DATA: lt_dfies_tab  TYPE TABLE OF   dfies,
      ls_dfies_tab  TYPE  dfies,
      lt_col_whole  TYPE STANDARD TABLE OF zonta_dl_columns,
      lt_col_delete TYPE STANDARD TABLE OF zonta_dl_columns,
      lt_tables     TYPE STANDARD TABLE OF zonta_dl_columns,
      ls_col        TYPE zonta_dl_columns,
      ls_table      TYPE zonta_dl_columns.


START-OF-SELECTION.

  SELECT *
    INTO TABLE lt_col_whole
    FROM zonta_dl_columns.

  lt_tables[] = lt_col_whole[].
  SORT lt_tables BY tabname.
  DELETE ADJACENT DUPLICATES FROM lt_tables COMPARING tabname.

  LOOP AT lt_tables INTO ls_table.
    CALL FUNCTION 'DDIF_FIELDINFO_GET'
      EXPORTING
        tabname        = ls_table-tabname
        langu          = sy-langu
      TABLES
        dfies_tab      = lt_dfies_tab
      EXCEPTIONS
        not_found      = 1
        internal_error = 2
        OTHERS         = 3.
    IF sy-subrc = 0.

      SORT lt_dfies_tab BY tabname fieldname.
      LOOP AT lt_col_whole INTO ls_col WHERE tabname = ls_table-tabname.
        READ TABLE lt_dfies_tab INTO ls_dfies_tab WITH KEY tabname = ls_table-tabname fieldname = ls_col-fldname BINARY SEARCH.
        IF sy-subrc NE 0.
          APPEND ls_col TO lt_col_delete.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDLOOP.

  DELETE zonta_dl_columns FROM TABLE lt_col_delete.
  IF sy-subrc = 0.
    COMMIT WORK.
  ENDIF.
