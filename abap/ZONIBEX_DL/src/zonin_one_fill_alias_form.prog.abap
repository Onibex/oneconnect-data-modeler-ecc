* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZONIN_ONE_FILL_ALIAS_FORM
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form selectionscreen
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM selectionscreen .

  LOOP AT SCREEN.
    IF  screen-group1 = 'TAB' AND p_table = abap_false.
      screen-active = '0'.
    ELSEIF screen-group1 = 'TAB' AND p_table = abap_true.
      screen-active = '1'.
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_data .

  DATA: lt_dfies_tab TYPE TABLE OF   dfies,
        ls_dfies_tab TYPE  dfies,
        lv_fldname   TYPE zonta_dl_columns-fldname,
        lv_fld1      TYPE zonta_dl_columns-fldname,
        lv_fld2      TYPE zonta_dl_columns-fldname,
        lv_fld3      TYPE zonta_dl_columns-fldname.

  DATA: lt_columns TYPE STANDARD TABLE OF zonta_dl_columns,
        lt_col     TYPE STANDARD TABLE OF zonta_dl_columns,
        lt_tables  TYPE STANDARD TABLE OF zonta_dl_alias,
        ls_table   like line of lt_tables,
        ls_column  LIKE LINE OF lt_columns.

  CLEAR:   gt_alias[],
           gt_ind[].

  SELECT *
    INTO TABLE lt_columns
    FROM zonta_dl_columns.


  SELECT *
    INTO TABLE lt_tables
    FROM zonta_dl_alias
    WHERE tabname IN s_table.

  SORT lt_columns BY tabname fldname.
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

      READ TABLE lt_columns INTO ls_column WITH KEY tabname = ls_table-tabname BINARY SEARCH.
      IF sy-subrc = 0.
        lt_col[] = lt_columns[].
        SORT lt_dfies_tab BY position.
        DELETE lt_col WHERE tabname NE ls_table-tabname.
        SORT lt_dfies_tab BY position.
        SORT lt_col BY fldname.

        LOOP AT lt_dfies_tab INTO ls_dfies_tab.
          READ TABLE lt_col INTO ls_column WITH KEY fldname = ls_dfies_tab-fieldname BINARY SEARCH.
          IF sy-subrc = 0.
            PERFORM add_alias_line USING ls_dfies_tab.
          ENDIF.
        ENDLOOP.

      ELSE.
        SORT lt_dfies_tab BY position.
        LOOP AT lt_dfies_tab INTO ls_dfies_tab.
          PERFORM add_alias_line USING ls_dfies_tab.
        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form add_alias_line
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> LS_DFIES
*&---------------------------------------------------------------------*
FORM add_alias_line  USING    ls_dfies_tab TYPE dfies.
  CONSTANTS: c_undersc       TYPE c VALUE '_',
             c_node          TYPE string VALUE 'NODE',
             c_dot           TYPE c VALUE '.',
             c_perc          TYPE c VALUE '%',
             c_dots          TYPE c VALUE ':',
             c_sum           TYPE c VALUE '+',
             c_guion         TYPE c VALUE '-',
             c_percentage(4) TYPE c VALUE 'perc',
             c_aa(1)         TYPE c VALUE 'á',
             c_a(1)          TYPE c VALUE 'a',
             c_ee(1)         TYPE c VALUE 'é',
             c_e(1)          TYPE c VALUE 'e',
             c_ii(1)         TYPE c VALUE 'í',
             c_i(1)          TYPE c VALUE 'i',
             c_oo(1)         TYPE c VALUE 'ó',
             c_o(1)          TYPE c VALUE 'o',
             c_uu(1)         TYPE c VALUE 'ú',
             c_u(1)          TYPE c VALUE 'u',
             c_as(1)         TYPE c VALUE 'Á',
             c_ass(1)        TYPE c VALUE 'A',
             c_es(1)         TYPE c VALUE 'É',
             c_ess(1)        TYPE c VALUE 'E',
             c_is(1)         TYPE c VALUE 'Í',
             c_iss(1)        TYPE c VALUE 'I',
             c_os(1)         TYPE c VALUE 'Ó',
             c_oss(1)        TYPE c VALUE 'O',
             c_us(1)         TYPE c VALUE 'Ú',
             c_uss(1)        TYPE c VALUE 'U',
             c_n(1)          TYPE c VALUE 'ñ',
             c_nn(1)         TYPE c VALUE 'n'.


  DATA: lv_fldname TYPE zonta_dl_columns-fldname,
        lv_fld1    TYPE zonta_dl_columns-fldname,
        lv_fld2    TYPE zonta_dl_columns-fldname,
        lv_fld3    TYPE zonta_dl_columns-fldname,
        lv_cons    TYPE i.

  DATA: ls_alias LIKE LINE OF gt_alias.
  FIELD-SYMBOLS: <fs_alias> LIKE LINE OF gt_alias,
                 <fs_ind>   LIKE LINE OF gt_ind.

  lv_cons = 0.

  CHECK ls_dfies_tab-datatype NE c_node.

  APPEND INITIAL LINE TO gt_alias ASSIGNING <fs_alias>.
  <fs_alias>-mandt   = sy-mandt.
  <fs_alias>-tabname = ls_dfies_tab-tabname.
  <fs_alias>-fldname = ls_dfies_tab-fieldname.
  IF p_short = abap_true AND  ls_dfies_tab-scrtext_s IS NOT INITIAL.
    lv_fldname = ls_dfies_tab-scrtext_s.
  ELSEIF p_medium = abap_true AND ls_dfies_tab-scrtext_m IS NOT INITIAL.
    lv_fldname = ls_dfies_tab-scrtext_m.
  ELSE.
    lv_fldname = ls_dfies_tab-fieldname.
  ENDIF.


  REPLACE ALL OCCURRENCES OF c_dots   IN lv_fldname WITH space.
  REPLACE ALL OCCURRENCES OF c_perc   IN lv_fldname WITH c_percentage .
  REPLACE ALL OCCURRENCES OF c_aa     IN lv_fldname WITH c_a.
  REPLACE ALL OCCURRENCES OF c_ee     IN lv_fldname WITH c_e.
  REPLACE ALL OCCURRENCES OF c_ii     IN lv_fldname WITH c_i.
  REPLACE ALL OCCURRENCES OF c_oo     IN lv_fldname WITH c_o.
  REPLACE ALL OCCURRENCES OF c_uu     IN lv_fldname WITH c_u.
  REPLACE ALL OCCURRENCES OF c_as     IN lv_fldname WITH c_ass.
  REPLACE ALL OCCURRENCES OF c_es     IN lv_fldname WITH c_ess.
  REPLACE ALL OCCURRENCES OF c_is     IN lv_fldname WITH c_iss.
  REPLACE ALL OCCURRENCES OF c_os     IN lv_fldname WITH c_oss.
  REPLACE ALL OCCURRENCES OF c_us     IN lv_fldname WITH c_uss.
  REPLACE ALL OCCURRENCES OF c_n      IN lv_fldname WITH c_nn.
  TRANSLATE lv_fldname TO LOWER CASE.
  SPLIT lv_fldname AT space INTO lv_fld1 lv_fld2 lv_fld3.

  REPLACE ALL OCCURRENCES OF REGEX '[^[:alnum:]]' IN lv_fld1 WITH space .
  REPLACE ALL OCCURRENCES OF REGEX '[^[:alnum:]]' IN lv_fld2 WITH space .
  REPLACE ALL OCCURRENCES OF REGEX '[^[:alnum:]]' IN lv_fld3 WITH space .

  IF lv_fld1 IS INITIAL OR lv_fld1+0(1)  CA '0123456789'.
    lv_fldname = ls_dfies_tab-scrtext_m.


    REPLACE ALL OCCURRENCES OF c_aa     IN lv_fldname WITH c_a.
    REPLACE ALL OCCURRENCES OF c_ee     IN lv_fldname WITH c_e.
    REPLACE ALL OCCURRENCES OF c_ii     IN lv_fldname WITH c_i.
    REPLACE ALL OCCURRENCES OF c_oo     IN lv_fldname WITH c_o.
    REPLACE ALL OCCURRENCES OF c_uu     IN lv_fldname WITH c_u.
    REPLACE ALL OCCURRENCES OF c_as     IN lv_fldname WITH c_ass.
    REPLACE ALL OCCURRENCES OF c_es     IN lv_fldname WITH c_ess.
    REPLACE ALL OCCURRENCES OF c_is     IN lv_fldname WITH c_iss.
    REPLACE ALL OCCURRENCES OF c_os     IN lv_fldname WITH c_oss.
    REPLACE ALL OCCURRENCES OF c_us     IN lv_fldname WITH c_uss.
    REPLACE ALL OCCURRENCES OF c_n      IN lv_fldname WITH c_nn.

    REPLACE ALL OCCURRENCES OF c_dots   IN lv_fldname WITH space.
    REPLACE ALL OCCURRENCES OF c_perc   IN lv_fldname WITH c_percentage .
    TRANSLATE lv_fldname TO LOWER CASE.
    SPLIT lv_fldname AT space INTO lv_fld1 lv_fld2 lv_fld3.

    REPLACE ALL OCCURRENCES OF REGEX '[^[:alnum:]]' IN lv_fld1 WITH space .
    REPLACE ALL OCCURRENCES OF REGEX '[^[:alnum:]]' IN lv_fld2 WITH space .
    REPLACE ALL OCCURRENCES OF REGEX '[^[:alnum:]]' IN lv_fld3 WITH space .
  ENDIF.

  IF lv_fld3 IS NOT INITIAL.
    lv_fldname = |{ lv_fld1 }| & |{ c_undersc }| & |{ lv_fld2 }| & |{ c_undersc }| & |{ lv_fld3 }|.
  ELSEIF lv_fld2 IS NOT INITIAL.
    lv_fldname = |{ lv_fld1 }| & |{ c_undersc }| & |{ lv_fld2 }|.
  ELSE.
    lv_fldname = lv_fld1.
  ENDIF.
  REPLACE ALL OCCURRENCES OF c_sum    IN lv_fldname WITH c_undersc .
  REPLACE ALL OCCURRENCES OF c_guion  IN lv_fldname WITH c_undersc .

  IF lv_fldname+0(1) CA '0123456789'.
    lv_fldname+0(1) = c_undersc.
  ENDIF.

  SORT gt_alias BY tabname alias_fldname.
  READ TABLE gt_alias INTO ls_alias WITH KEY tabname = ls_dfies_tab-tabname
                                       alias_fldname = lv_fldname BINARY SEARCH.
  IF sy-subrc = 0 AND ls_alias-fldname NE <fs_alias>-fldname.
    SORT gt_ind BY tabname alias.
    READ TABLE gt_ind ASSIGNING <fs_ind> WITH KEY tabname = ls_dfies_tab-tabname
                                                  alias   = lv_fldname BINARY SEARCH.
    IF sy-subrc = 0.
      <fs_ind>-cons = <fs_ind>-cons + 1.
      lv_cons = <fs_ind>-cons.
    ELSE.
      APPEND INITIAL LINE TO gt_ind ASSIGNING <fs_ind>.
      MOVE-CORRESPONDING ls_alias TO <fs_ind>.
      <fs_ind>-alias = ls_alias-alias_fldname.
      <fs_ind>-cons = 1.
      lv_cons = <fs_ind>-cons.
    ENDIF.
  ENDIF.


  IF lv_cons = 0.
    <fs_alias>-alias_fldname = lv_fldname.
  ELSE.
    lv_fldname = |{ lv_fldname }| & |{ <fs_ind>-cons }|.
    <fs_alias>-alias_fldname = lv_fldname.
  ENDIF.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form display
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM display .
  DATA: ob_table        TYPE REF TO cl_salv_table,
        ob_column       TYPE REF TO cl_salv_column,
        lo_cols         TYPE REF TO cl_salv_columns,
        lr_functions    TYPE REF TO cl_salv_functions,
        lr_aggregations TYPE REF TO cl_salv_aggregations,
        lr_groups       TYPE REF TO cl_salv_sorts,
        lo_columns      TYPE REF TO cl_salv_columns_table.

  TRY.
      cl_salv_table=>factory( IMPORTING r_salv_table = ob_table
                               CHANGING t_table      = gt_alias ).
    CATCH cx_salv_msg.
  ENDTRY.

  IF ob_table IS BOUND.
    ob_table->set_screen_status( EXPORTING report        = 'SAPLKKBL'
                                           pfstatus      = 'STD_LIGHT_FULLSCREEN'
                                           set_functions = ob_table->c_functions_all ).
*   Optimize columns
    ob_table->get_columns( )->set_optimize( ).

    lo_columns = ob_table->get_columns( ).
    lo_columns->set_optimize( ).

    lr_aggregations = ob_table->get_aggregations( ).
    lr_functions = ob_table->get_functions( ).
    lr_functions->set_all( if_salv_c_bool_sap=>true ).

    lr_aggregations->clear( ).
    lr_groups = ob_table->get_sorts( ) .
    lr_groups->clear( ).

*   Display
    ob_table->display( ).
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form update_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM update_data .

  MODIFY zonta_dl_columns FROM TABLE gt_alias.
  COMMIT WORK.
  IF sy-subrc = 0.
    MESSAGE s015(zon_cl_dl) DISPLAY LIKE 'S'.
  ELSE.
    MESSAGE e015(zon_cl_dl) DISPLAY LIKE 'E'.
  ENDIF.
ENDFORM.
