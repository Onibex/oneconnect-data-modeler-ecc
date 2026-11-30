* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZONIN_ONECSOL_CLASS
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
*       CLASS lcl_event_handler DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_event_handler_var DEFINITION.


  PUBLIC SECTION.
    METHODS: on_user_command FOR EVENT user_command OF cl_gui_alv_grid
      IMPORTING e_ucomm.
    METHODS: on_data_changed FOR EVENT data_changed OF cl_gui_alv_grid
      IMPORTING er_data_changed,
      on_data_changed_finished FOR EVENT data_changed_finished OF cl_gui_alv_grid.
    METHODS: on_f4 FOR EVENT onf4 OF cl_gui_alv_grid
      IMPORTING sender
                e_fieldname
                e_fieldvalue
                es_row_no
                er_event_data
                et_bad_cells
                e_display.

ENDCLASS.                    "lcl_event_handler DEFINITION

*----------------------------------------------------------------------*
*       CLASS lcl_event_handler DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_event_handler_varatt DEFINITION.


  PUBLIC SECTION.
    METHODS: on_user_command FOR EVENT user_command OF cl_gui_alv_grid
      IMPORTING e_ucomm.
    METHODS: on_data_changed FOR EVENT data_changed OF cl_gui_alv_grid
      IMPORTING er_data_changed,
      on_data_changed_finished FOR EVENT data_changed_finished OF cl_gui_alv_grid.
    METHODS: on_f4 FOR EVENT onf4 OF cl_gui_alv_grid
      IMPORTING sender
                e_fieldname
                e_fieldvalue
                es_row_no
                er_event_data
                et_bad_cells
                e_display.

ENDCLASS.                    "lcl_event_handler DEFINITION



*----------------------------------------------------------------------*
*       CLASS lcl_event_handler_var IMPLEMENTATION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_event_handler_var IMPLEMENTATION.
  METHOD on_user_command.
    CASE e_ucomm.
      WHEN '&IC1'. " Standard function code for a row double-click
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.                    "on_user_command

  METHOD on_data_changed.
    " Process changes made by user
    DATA: ls_good_cells LIKE LINE OF er_data_changed->mt_good_cells,
          ls_del_cells  LIKE LINE OF er_data_changed->mt_deleted_rows,
          ls_row_t      LIKE LINE OF gt_variant_alv.

    DATA: lv_fieldname TYPE string,
          lv_fldname   TYPE zonta_oc_columns-fldname,
          ls_row_c     LIKE LINE OF gt_columns_alv,
          lv_alias     TYPE zonta_oc_columns-alias_fldname,
          lv_tabname   TYPE tabname,
          lv_value     TYPE string,
          lv_index     TYPE i,
*          lv_error     TYPE zabap_boolean,
*          lv_exist     TYPE zabap_boolean.
          lv_error     TYPE boolean,
          lv_exist     TYPE boolean.

    FIELD-SYMBOLS: <fs_var> LIKE LINE OF gt_variant_alv.

    IF er_data_changed IS NOT INITIAL.
*      IF line_exists( er_data_changed->mt_fieldcatalog[ tabname    = c_tables ] ).
*      READ TABLE er_data_changed->mt_fieldcatalog TRANSPORTING NO FIELDS WITH KEY tabname = c_tables.
*      IF sy-subrc = 0.
      LOOP AT er_data_changed->mt_good_cells INTO ls_good_cells.
        lv_fieldname = ls_good_cells-fieldname.
        lv_value = ls_good_cells-value.
        lv_index = ls_good_cells-row_id.
        gv_index_v = lv_index.

        READ TABLE gt_variant_alv INDEX lv_index ASSIGNING <fs_var>.
        IF sy-subrc = 0.
          IF lv_fieldname = 'VTYPE'.
            <fs_var>-vtype = lv_value.
          ELSEIF lv_fieldname = 'VTEXT'.
            IF lv_value IS NOT INITIAL.
              PERFORM validate_tvarvc USING lv_value CHANGING lv_exist.
              IF lv_exist = abap_true.
                <fs_var>-vtext = lv_value.
              ELSE.
                MESSAGE i041(zon_cl_oc) DISPLAY LIKE 'I'.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDLOOP.
*      ENDIF.
    ENDIF.

    PERFORM update_grid USING lo_alv_variant.
  ENDMETHOD.                    "on_data_changed

  METHOD on_data_changed_finished.
    gv_option = co_change.
    PERFORM update_grid_fin USING lo_alv_variant.
  ENDMETHOD.                    "on_data_changed_finished

  METHOD on_f4.

    CONSTANTS: c_date TYPE c VALUE 'D'.
    DATA: ls_f4 TYPE ddshretval,
          lt_f4 TYPE TABLE OF ddshretval.

    DATA: lt_fcat      TYPE lvc_t_fcat,
          ls_fieldcat  TYPE lvc_s_fcat,
          lv_tabname   TYPE dd03v-tabname,
          lv_fieldname TYPE dd03v-fieldname,
          lv_help_valu TYPE help_info-fldvalue,
          lt_bad_cell  TYPE lvc_t_modi,
          lv_structure TYPE ddobjname,
          lv_dat       TYPE REF TO data.

    DATA: lt_fieldinfo TYPE STANDARD TABLE OF dfies,
          ls_fieldinfo TYPE dfies.

    FIELD-SYMBOLS: <fs_field_value> TYPE any,
                   <fs_dat>         TYPE any.

    FIELD-SYMBOLS: <itab> TYPE lvc_t_modi.
    DATA: ls_modi TYPE lvc_s_modi.

    CALL METHOD sender->get_frontend_fieldcatalog
      IMPORTING
        et_fieldcatalog = lt_fcat.

    READ TABLE gt_variant_alv INDEX es_row_no-row_id INTO DATA(ls_variant_alv).
    CREATE DATA lv_dat LIKE LINE OF gt_variant_alv.
    ASSIGN lv_dat->* TO <fs_dat>.
    <fs_dat> = ls_variant_alv.

    READ TABLE lt_fcat
       WITH KEY fieldname = e_fieldname INTO ls_fieldcat.
    MOVE ls_fieldcat-ref_table TO lv_tabname.
    MOVE ls_fieldcat-fieldname TO lv_fieldname.
    ASSIGN COMPONENT ls_fieldcat-fieldname
                   OF STRUCTURE ls_variant_alv
                   TO <fs_field_value>.
    IF <fs_field_value> IS ASSIGNED.
      WRITE <fs_field_value> TO lv_help_valu.
    ENDIF.

    gv_index_v = es_row_no-row_id.
    PERFORM f4_set IN PROGRAM bcalv_f4
                 USING sender
                       lt_fcat
                       lt_bad_cell
                       es_row_no-row_id
                       <fs_dat>.

    IF lv_fieldname = 'VTEXT'.
      lv_fieldname = 'VTYPE'.

      READ TABLE gt_fieldtab INTO DATA(ls_fieldtab) INDEX es_row_no-row_id.

      READ TABLE gt_variants ASSIGNING <fs_variants> WITH KEY tablename = ls_fieldtab-tablename
                                                              fieldname = ls_fieldtab-fieldname.
      IF sy-subrc NE 0.
        APPEND INITIAL LINE TO gt_variants ASSIGNING <fs_variants>.
        <fs_variants>-tablename = ls_fieldtab-tablename.
        <fs_variants>-fieldname = ls_fieldtab-fieldname.
        <fs_variants>-type = ls_variant_alv-vtype.
      ENDIF.

*      gv_type_variant = ls_variant_alv-vtype.
      IF ls_variant_alv-vtype IS NOT INITIAL
      AND ls_variant_alv-vtype NE 'T'.
        CALL SCREEN 284 STARTING AT 20 5
                    ENDING AT 60 50.
        er_event_data->m_event_handled = abap_true.
        PERFORM update_grid USING lo_alv_variant.
      ENDIF.
*      er_event_data->m_value         = ls_return-fieldval.

* VTYPE
    ELSE.

      READ TABLE gt_fieldtab INTO ls_fieldtab INDEX es_row_no-row_id.
      IF sy-subrc = 0.
        SELECT SINGLE exstruct
          INTO lv_structure
          FROM roosource
          WHERE oltpsource = rsiodynp4-oltpsource
            AND objvers    = 'A'. "active version


        CALL FUNCTION 'DDIF_FIELDINFO_GET'
          EXPORTING
            tabname        = lv_structure "ls_fieldtab-tablename
            fieldname      = ls_fieldtab-fieldname
            all_types      = 'X'
          TABLES
            dfies_tab      = lt_fieldinfo
          EXCEPTIONS
            not_found      = 1
            internal_error = 2
            OTHERS         = 3.
        READ TABLE lt_fieldinfo INTO ls_fieldinfo INDEX 1.

        zoncl_variants=>get_types( EXPORTING iv_type   = ls_fieldinfo-inttype iv_alv = 'X'
                                   IMPORTING es_value  = ls_f4 ).

        IF ls_f4 IS NOT INITIAL.
          APPEND ls_f4 TO lt_f4.
        ENDIF.

*        IF sy-subrc = 0 AND ls_fieldinfo-inttype = c_date.
*          CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
*            EXPORTING
*              tabname          = 'ZONST_OC_VAR'
*              fieldname        = 'SVAR'
*              display          = e_display
*              callback_program = 'BCALV_F4'
*              value            = lv_help_valu
*              callback_form    = 'F4'
*            TABLES
*              return_tab       = lt_f4.
*        ELSE.
*          CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
*            EXPORTING
*              tabname          = 'ZONST_OC_VAR'
*              fieldname        = 'SVARS'
*              display          = e_display
*              callback_program = 'BCALV_F4'
*              value            = lv_help_valu
*              callback_form    = 'F4'
*            TABLES
*              return_tab       = lt_f4.
*        ENDIF.

        ASSIGN er_event_data->m_data->* TO <itab>.

        READ TABLE lt_f4 INTO ls_f4 INDEX 1.
        IF NOT ls_f4 IS INITIAL.
          ls_modi-row_id    = es_row_no-row_id.
          ls_modi-fieldname = 'VTYPE'.
          ls_modi-value     = ls_f4-fieldval.
          APPEND ls_modi TO <itab>.
          er_event_data->m_event_handled = abap_true.
*          er_event_data->m_value         = ls_f4-fieldval.
          lv_fieldname = 'VTYPE'.

          er_event_data->m_event_handled = abap_true.
*          er_event_data->m_value         = ls_f4-fieldval.

          READ TABLE gt_variant_alv INDEX es_row_no-row_id ASSIGNING FIELD-SYMBOL(<fs_variant>).
          IF sy-subrc = 0.
            <fs_variant>-vtype = ls_f4-fieldval.
          ENDIF.

        ENDIF.
      ENDIF.
    ENDIF.

  ENDMETHOD.
ENDCLASS.                    "lcl_event_handler_Var IMPLEMENTATION


*----------------------------------------------------------------------*
*       CLASS lcl_event_handler_varatt IMPLEMENTATION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_event_handler_varatt IMPLEMENTATION.
  METHOD on_user_command.
    CASE e_ucomm.
      WHEN '&IC1'. " Standard function code for a row double-click
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.                    "on_user_command

  METHOD on_data_changed.
    " Process changes made by user
    DATA: ls_good_cells LIKE LINE OF er_data_changed->mt_good_cells,
          ls_del_cells  LIKE LINE OF er_data_changed->mt_deleted_rows,
          ls_row_t      LIKE LINE OF gt_varatt.

    DATA: lv_fieldname TYPE string,
          lv_fldname   TYPE zonta_oc_columns-fldname,
          ls_row_c     LIKE LINE OF gt_varatt,
          lv_tabname   TYPE tabname,
          lv_value     TYPE string,
          lv_index     TYPE i,
*          lv_error     TYPE zabap_boolean.
          lv_error     TYPE boolean.

    FIELD-SYMBOLS: <fs_var>     LIKE LINE OF gt_varatt,
                   <fs_variant> LIKE LINE OF gt_variant_alv.

    IF er_data_changed IS NOT INITIAL.
      LOOP AT er_data_changed->mt_good_cells INTO ls_good_cells.
        lv_fieldname = ls_good_cells-fieldname.
        lv_value = ls_good_cells-value.
        lv_index = ls_good_cells-row_id.

        IF lv_fieldname = 'SIGN'.
          LOOP AT gt_varatt ASSIGNING FIELD-SYMBOL(<fs_varatt>).
            CLEAR: <fs_varatt>-sign,
                   <fs_varatt>-option.
          ENDLOOP.
        ENDIF.

        READ TABLE gt_varatt INDEX lv_index ASSIGNING <fs_var>.
        IF sy-subrc = 0.
          IF lv_fieldname = 'SIGN'.
            <fs_var>-sign = lv_value.
          ELSEIF lv_fieldname = 'OPTION'.
            <fs_var>-option = lv_value.
          ENDIF.
        ENDIF.

      ENDLOOP.


      IF <fs_var> IS ASSIGNED.
*        IF lv_fieldname = 'SIGN'.
*          LOOP AT gt_variant_alv ASSIGNING <fs_variant>.
*            CLEAR: <fs_variant>-option,
*                   <fs_variant>-sign.
*          ENDLOOP.
*        ENDIF.
        READ TABLE gt_variant_alv INDEX gv_index_v ASSIGNING <fs_variant>.
        IF sy-subrc = 0.
          <fs_variant>-option = <fs_var>-option.
          <fs_variant>-sign   = <fs_var>-sign.
        ENDIF.
      ENDIF.
    ENDIF.

    PERFORM update_grid USING lo_alv_varatt.
    PERFORM update_grid USING lo_alv_variant.
  ENDMETHOD.                    "on_data_changed

  METHOD on_data_changed_finished.
    gv_option = co_change.
    PERFORM update_grid_fin USING lo_alv_varatt.
  ENDMETHOD.                    "on_data_changed_finished

  METHOD on_f4.

    CONSTANTS: c_date TYPE c VALUE 'D'.
    DATA: ls_f4 TYPE ddshretval,
          lt_f4 TYPE TABLE OF ddshretval.

    DATA: lt_fcat      TYPE lvc_t_fcat,
          ls_fieldcat  TYPE lvc_s_fcat,
          lv_tabname   TYPE dd03v-tabname,
          lv_fieldname TYPE dd03v-fieldname,
          lv_help_valu TYPE help_info-fldvalue,
          lt_bad_cell  TYPE lvc_t_modi,
          lv_dat       TYPE REF TO data.

    DATA: lt_fieldinfo TYPE STANDARD TABLE OF dfies,
          ls_fieldinfo TYPE dfies.

    FIELD-SYMBOLS: <fs_field_value> TYPE any,
                   <fs_dat>         TYPE any,
                   <fs_var>         LIKE LINE OF gt_variant_alv.

    FIELD-SYMBOLS: <itab> TYPE lvc_t_modi.
    DATA: ls_modi TYPE lvc_s_modi.

    CALL METHOD sender->get_frontend_fieldcatalog
      IMPORTING
        et_fieldcatalog = lt_fcat.

*    READ TABLE gt_variant_alv INDEX es_row_no-row_id INTO gs_variant_alv.
    READ TABLE gt_varatt INDEX es_row_no-row_id INTO gs_varatt.
    CREATE DATA lv_dat LIKE LINE OF gt_varatt.
    ASSIGN lv_dat->* TO <fs_dat>.
    <fs_dat> = gs_varatt..

    READ TABLE lt_fcat
       WITH KEY fieldname = e_fieldname INTO ls_fieldcat.
    MOVE ls_fieldcat-ref_table TO lv_tabname.
    MOVE ls_fieldcat-fieldname TO lv_fieldname.
    ASSIGN COMPONENT ls_fieldcat-fieldname
                   OF STRUCTURE gs_varatt
                   TO <fs_field_value>.
    IF <fs_field_value> IS ASSIGNED.
      WRITE <fs_field_value> TO lv_help_valu.
    ENDIF.

    PERFORM f4_set IN PROGRAM bcalv_f4
                 USING sender
                       lt_fcat
                       lt_bad_cell
                       es_row_no-row_id
                       <fs_dat>.

    IF lv_fieldname = 'SIGN'.

      CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
        EXPORTING
          tabname          = 'ZONST_OC_VAR'
          fieldname        = 'SIGN'
          display          = e_display
          callback_program = 'BCALV_F4'
          value            = lv_help_valu
          callback_form    = 'F4'
        TABLES
          return_tab       = lt_f4.

      ASSIGN er_event_data->m_data->* TO <itab>.

      READ TABLE lt_f4 INTO ls_f4 INDEX 1.
      IF NOT ls_f4 IS INITIAL.
*        PERFORM clear_varatt.

        ls_modi-row_id    = es_row_no-row_id.
        ls_modi-fieldname = 'SIGN'.
        ls_modi-value     = ls_f4-fieldval.
        APPEND ls_modi TO <itab>.
        gs_variant_alv-sign = ls_f4-fieldval.
        gs_variant_alv-vtext = gs_varatt-attribute.

        READ TABLE gt_variant_alv ASSIGNING <fs_var> INDEX gv_index_v.
        IF sy-subrc = 0.
*          <fs_var>-option = gs_variant_alv-option.
          <fs_var>-sign = gs_variant_alv-sign.
          <fs_var>-vtext = gs_variant_alv-vtext.
          READ TABLE gt_vardyn INTO DATA(ls_vardyn) WITH KEY description = <fs_var>-vtext.
          IF sy-subrc = 0.
            <fs_var>-sapvar = ls_vardyn-sapvar.
          ENDIF.
        ENDIF.

        er_event_data->m_event_handled = abap_true.
*        er_event_data->m_value         = ls_f4-fieldval.

      ENDIF.
*OPTI
    ELSE.


      CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
        EXPORTING
          tabname          = 'ZONST_OC_VAR'
          fieldname        = 'OPTI'
          display          = e_display
          callback_program = 'BCALV_F4'
          value            = lv_help_valu
          callback_form    = 'F4'
        TABLES
          return_tab       = lt_f4.

      ASSIGN er_event_data->m_data->* TO <itab>.

      READ TABLE lt_f4 INTO ls_f4 INDEX 1.
      IF NOT ls_f4 IS INITIAL.
*        PERFORM clear_varatt.

        ls_modi-row_id    = es_row_no-row_id.
        ls_modi-fieldname = 'OPTION'.
        ls_modi-value     = ls_f4-fieldval.
        APPEND ls_modi TO <itab>.
        gs_variant_alv-option = ls_f4-fieldval.
        gs_variant_alv-vtext = gs_varatt-attribute.

        READ TABLE gt_variant_alv ASSIGNING <fs_var> INDEX gv_index_v.
        IF sy-subrc = 0.
          <fs_var>-option = gs_variant_alv-option.
*          <fs_var>-sign = gs_variant_alv-sign.
          <fs_var>-vtext = gs_variant_alv-vtext.
          READ TABLE gt_vardyn INTO ls_vardyn WITH KEY description = <fs_var>-vtext.
          IF sy-subrc = 0.
            <fs_var>-sapvar = ls_vardyn-sapvar.
          ENDIF.
        ENDIF.

        er_event_data->m_event_handled = abap_true.
*        er_event_data->m_value         = ls_return-fieldval.
      ENDIF.

    ENDIF.
    er_event_data->m_event_handled = 'X'.
*    perform update_grid using lo_alv_variant.
  ENDMETHOD.
ENDCLASS.                    "lcl_event_handler_Varatt IMPLEMENTATION


*----------------------------------------------------------------------*
**
***----------------------------------------------------------------------*
***       CLASS lcl_event_handler_var IMPLEMENTATION
***----------------------------------------------------------------------*
***
***----------------------------------------------------------------------*
**CLASS lcl_event_handler_var IMPLEMENTATION.
**  METHOD on_user_command.
**    CASE e_ucomm.
**      WHEN '&IC1'. " Standard function code for a row double-click
**      WHEN OTHERS.
**    ENDCASE.
**  ENDMETHOD.                    "on_user_command
**
**  METHOD on_data_changed.
**    " Process changes made by user
**    DATA: ls_good_cells LIKE LINE OF er_data_changed->mt_good_cells,
**          ls_del_cells  LIKE LINE OF er_data_changed->mt_deleted_rows,
**          ls_row_t      LIKE LINE OF gt_variant_alv.
**
**    DATA: lv_fieldname TYPE string,
**          lv_fldname   TYPE zonta_oc_columns-fldname,
**          ls_row_c     LIKE LINE OF gt_columns_alv,
**          lv_alias     TYPE zonta_oc_columns-alias_fldname,
**          lv_tabname   TYPE tabname,
**          lv_value     TYPE string,
**          lv_index     TYPE i,
**          lv_error     TYPE zabap_boolean,
**          lv_exist     TYPE zabap_boolean.
**
**    FIELD-SYMBOLS: <fs_var> LIKE LINE OF gt_variant_alv.
**
**    IF er_data_changed IS NOT INITIAL.
***      IF line_exists( er_data_changed->mt_fieldcatalog[ tabname    = c_tables ] ).
***      READ TABLE er_data_changed->mt_fieldcatalog TRANSPORTING NO FIELDS WITH KEY tabname = c_tables.
***      IF sy-subrc = 0.
**      LOOP AT er_data_changed->mt_good_cells INTO ls_good_cells.
**        lv_fieldname = ls_good_cells-fieldname.
**        lv_value = ls_good_cells-value.
**        lv_index = ls_good_cells-row_id.
**        gv_index_v = lv_index.
**
**        READ TABLE gt_variant_alv INDEX lv_index ASSIGNING <fs_var>.
**        IF sy-subrc = 0.
**          IF lv_fieldname = 'VTYPE'.
**            <fs_var>-vtype = lv_value.
**          ELSEIF lv_fieldname = 'VTEXT'.
**            IF lv_value IS NOT INITIAL.
**              PERFORM validate_tvarvc USING lv_value CHANGING lv_exist.
**              IF lv_exist = abap_true.
**                <fs_var>-vtext = lv_value.
**              ELSE.
**                MESSAGE i041(zon_cl_oc) DISPLAY LIKE 'I'.
**              ENDIF.
**            ENDIF.
**          ENDIF.
**        ENDIF.
**      ENDLOOP.
***      ENDIF.
**    ENDIF.
**
**    PERFORM update_grid USING lo_alv_variant.
**  ENDMETHOD.                    "on_data_changed
**
**  METHOD on_data_changed_finished.
**    gv_option = co_change.
**    PERFORM update_grid_fin USING lo_alv_variant.
**  ENDMETHOD.                    "on_data_changed_finished
**
**  METHOD on_f4.
**
**    CONSTANTS: c_date TYPE c VALUE 'D'.
**    DATA: ls_f4 TYPE ddshretval,
**          lt_f4 TYPE TABLE OF ddshretval.
**
**    DATA: lt_fcat      TYPE lvc_t_fcat,
**          ls_fieldcat  TYPE lvc_s_fcat,
**          lv_tabname   TYPE dd03v-tabname,
**          lv_fieldname TYPE dd03v-fieldname,
**          lv_help_valu TYPE help_info-fldvalue,
**          lt_bad_cell  TYPE lvc_t_modi,
**          lv_dat       TYPE REF TO data,
**          lv_structure TYPE ddobjname.
**
**    DATA: lt_fieldinfo TYPE STANDARD TABLE OF dfies,
**          ls_fieldinfo TYPE dfies.
**
**    FIELD-SYMBOLS: <fs_field_value> TYPE any,
**                   <fs_dat>         TYPE any.
**
**    FIELD-SYMBOLS: <itab> TYPE lvc_t_modi.
**    DATA: ls_modi TYPE lvc_s_modi.
**
**
**    CALL METHOD sender->get_frontend_fieldcatalog
**      IMPORTING
**        et_fieldcatalog = lt_fcat.
**
**    READ TABLE gt_variant_alv INDEX es_row_no-row_id INTO DATA(ls_variant_alv).
**    CREATE DATA lv_dat LIKE LINE OF gt_variant_alv.
**    ASSIGN lv_dat->* TO <fs_dat>.
**    <fs_dat> = ls_variant_alv.
**
**    READ TABLE lt_fcat
**       WITH KEY fieldname = e_fieldname INTO ls_fieldcat.
**    MOVE ls_fieldcat-ref_table TO lv_tabname.
**    MOVE ls_fieldcat-fieldname TO lv_fieldname.
**    ASSIGN COMPONENT ls_fieldcat-fieldname
**                   OF STRUCTURE ls_variant_alv
**                   TO <fs_field_value>.
**    IF <fs_field_value> IS ASSIGNED.
**      WRITE <fs_field_value> TO lv_help_valu.
**    ENDIF.
**
**    gv_index_v = es_row_no-row_id.
**    PERFORM f4_set IN PROGRAM bcalv_f4
**                 USING sender
**                       lt_fcat
**                       lt_bad_cell
**                       es_row_no-row_id
**                       <fs_dat>.
**
**    IF lv_fieldname = 'VTEXT'.
**      lv_fieldname = 'VTYPE'.
**      IF ls_variant_alv-vtype IS NOT INITIAL
**      AND ls_variant_alv-vtype NE 'T'.
**        CALL SCREEN 284 STARTING AT 20 5
**                    ENDING AT 60 50.
**        er_event_data->m_event_handled = abap_true.
**        PERFORM update_grid USING lo_alv_variant.
**      ENDIF.
***      er_event_data->m_value         = ls_return-fieldval.
**
*** VTYPE
**    ELSE.
**
**      READ TABLE gt_fieldtab INTO DATA(ls_fieldtab) INDEX es_row_no-row_id.
**      IF sy-subrc = 0.
**        SELECT SINGLE exstruct
**          INTO lv_structure
**          FROM roosource
**          WHERE oltpsource = rsiodynp4-oltpsource
**            AND objvers    = 'A'. "active version
**
**
**        CALL FUNCTION 'DDIF_FIELDINFO_GET'
**          EXPORTING
**            tabname        = lv_structure "ls_fieldtab-tablename
**            fieldname      = ls_fieldtab-fieldname
**            all_types      = 'X'
**          TABLES
**            dfies_tab      = lt_fieldinfo
**          EXCEPTIONS
**            not_found      = 1
**            internal_error = 2
**            OTHERS         = 3.
**
**        READ TABLE lt_fieldinfo INTO ls_fieldinfo INDEX 1.
**        IF sy-subrc = 0 AND ls_fieldinfo-inttype = c_date.
**          CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
**            EXPORTING
**              tabname          = 'ZONST_OC_VAR'
**              fieldname        = 'SVAR'
**              display          = e_display
**              callback_program = 'BCALV_F4'
**              value            = lv_help_valu
**              callback_form    = 'F4'
**            TABLES
**              return_tab       = lt_f4.
**        ELSE.
**          CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
**            EXPORTING
**              tabname          = 'ZONST_OC_VAR'
**              fieldname        = 'SVARS'
**              display          = e_display
**              callback_program = 'BCALV_F4'
**              value            = lv_help_valu
**              callback_form    = 'F4'
**            TABLES
**              return_tab       = lt_f4.
**        ENDIF.
**
**        ASSIGN er_event_data->m_data->* TO <itab>.
**
**        READ TABLE lt_f4 INTO ls_f4 INDEX 1.
**        IF NOT ls_f4 IS INITIAL.
**          ls_modi-row_id    = es_row_no-row_id.
**          ls_modi-fieldname = 'VTYPE'.
**          ls_modi-value     = ls_f4-fieldval.
**          APPEND ls_modi TO <itab>.
**          er_event_data->m_event_handled = abap_true.
***          er_event_data->m_value         = ls_f4-fieldval.
**          lv_fieldname = 'VTYPE'.
**
**          er_event_data->m_event_handled = abap_true.
***          er_event_data->m_value         = ls_f4-fieldval.
**
**          READ TABLE gt_variant_alv INDEX es_row_no-row_id ASSIGNING FIELD-SYMBOL(<fs_variant>).
**          IF sy-subrc = 0.
**            <fs_variant>-vtype = ls_f4-fieldval.
**          ENDIF.
**
**        ENDIF.
**      ENDIF.
**    ENDIF.
**
**
**  ENDMETHOD.
**ENDCLASS.                    "lcl_event_handler_Var IMPLEMENTATION
**
**
***----------------------------------------------------------------------*
***       CLASS lcl_event_handler_varatt IMPLEMENTATION
***----------------------------------------------------------------------*
***
***----------------------------------------------------------------------*
**CLASS lcl_event_handler_varatt IMPLEMENTATION.
**  METHOD on_user_command.
**    CASE e_ucomm.
**      WHEN '&IC1'. " Standard function code for a row double-click
**      WHEN OTHERS.
**    ENDCASE.
**  ENDMETHOD.                    "on_user_command
**
**  METHOD on_data_changed.
**    " Process changes made by user
**    DATA: ls_good_cells LIKE LINE OF er_data_changed->mt_good_cells,
**          ls_del_cells  LIKE LINE OF er_data_changed->mt_deleted_rows,
**          ls_row_t      LIKE LINE OF gt_varatt.
**
**    DATA: lv_fieldname TYPE string,
**          lv_fldname   TYPE zonta_oc_columns-fldname,
**          ls_row_c     LIKE LINE OF gt_varatt,
**          lv_tabname   TYPE tabname,
**          lv_value     TYPE string,
**          lv_index     TYPE i,
**          lv_error     TYPE zabap_boolean.
**
**    FIELD-SYMBOLS: <fs_var>     LIKE LINE OF gt_varatt,
**                   <fs_variant> LIKE LINE OF gt_variant_alv.
**
**    IF er_data_changed IS NOT INITIAL.
**      LOOP AT er_data_changed->mt_good_cells INTO ls_good_cells.
**        lv_fieldname = ls_good_cells-fieldname.
**        lv_value = ls_good_cells-value.
**        lv_index = ls_good_cells-row_id.
**
**        IF lv_fieldname = 'SIGN'.
**          LOOP AT gt_varatt ASSIGNING <fs_varatt>.
**            CLEAR: <fs_varatt>-sign,
**                   <fs_varatt>-option.
**          ENDLOOP.
**        ENDIF.
**
**        READ TABLE gt_varatt INDEX lv_index ASSIGNING <fs_var>.
**        IF sy-subrc = 0.
**          IF lv_fieldname = 'SIGN'.
**            <fs_var>-sign = lv_value.
**          ELSEIF lv_fieldname = 'OPTION'.
**            <fs_var>-option = lv_value.
**          ENDIF.
**        ENDIF.
**
**      ENDLOOP.
**
**
**      IF <fs_var> IS ASSIGNED.
***        IF lv_fieldname = 'SIGN'.
***          LOOP AT gt_variant_alv ASSIGNING <fs_variant>.
***            CLEAR: <fs_variant>-option,
***                   <fs_variant>-sign.
***          ENDLOOP.
***        ENDIF.
**        READ TABLE gt_variant_alv INDEX gv_index_v ASSIGNING <fs_variant>.
**        IF sy-subrc = 0.
**          <fs_variant>-option = <fs_var>-option.
**          <fs_variant>-sign   = <fs_var>-sign.
**        ENDIF.
**      ENDIF.
**    ENDIF.
**
**    PERFORM update_grid USING lo_alv_varatt.
**    PERFORM update_grid USING lo_alv_variant.
**  ENDMETHOD.                    "on_data_changed
**
**  METHOD on_data_changed_finished.
**    gv_option = co_change.
**    PERFORM update_grid_fin USING lo_alv_varatt.
**  ENDMETHOD.                    "on_data_changed_finished
**
**  METHOD on_f4.
**
**    CONSTANTS: c_date TYPE c VALUE 'D'.
**    DATA: ls_f4 TYPE ddshretval,
**          lt_f4 TYPE TABLE OF ddshretval.
**
**    DATA: lt_fcat      TYPE lvc_t_fcat,
**          ls_fieldcat  TYPE lvc_s_fcat,
**          lv_tabname   TYPE dd03v-tabname,
**          lv_fieldname TYPE dd03v-fieldname,
**          lv_help_valu TYPE help_info-fldvalue,
**          lt_bad_cell  TYPE lvc_t_modi,
**          lv_dat       TYPE REF TO data.
**
**    DATA: lt_fieldinfo TYPE STANDARD TABLE OF dfies,
**          ls_fieldinfo TYPE dfies.
**
**    FIELD-SYMBOLS: <fs_field_value> TYPE any,
**                   <fs_dat>         TYPE any,
**                   <fs_var>         LIKE LINE OF gt_variant_alv.
**
**    FIELD-SYMBOLS: <itab> TYPE lvc_t_modi.
**    DATA: ls_modi TYPE lvc_s_modi.
**
**    CALL METHOD sender->get_frontend_fieldcatalog
**      IMPORTING
**        et_fieldcatalog = lt_fcat.
**
***    READ TABLE gt_variant_alv INDEX es_row_no-row_id INTO gs_variant_alv.
**    READ TABLE gt_varatt INDEX es_row_no-row_id INTO gs_varatt.
**    CREATE DATA lv_dat LIKE LINE OF gt_varatt.
**    ASSIGN lv_dat->* TO <fs_dat>.
**    <fs_dat> = gs_varatt..
**
**    READ TABLE lt_fcat
**       WITH KEY fieldname = e_fieldname INTO ls_fieldcat.
**    MOVE ls_fieldcat-ref_table TO lv_tabname.
**    MOVE ls_fieldcat-fieldname TO lv_fieldname.
**    ASSIGN COMPONENT ls_fieldcat-fieldname
**                   OF STRUCTURE gs_varatt
**                   TO <fs_field_value>.
**    IF <fs_field_value> IS ASSIGNED.
**      WRITE <fs_field_value> TO lv_help_valu.
**    ENDIF.
**
**    PERFORM f4_set IN PROGRAM bcalv_f4
**                 USING sender
**                       lt_fcat
**                       lt_bad_cell
**                       es_row_no-row_id
**                       <fs_dat>.
**
**    IF lv_fieldname = 'SIGN'.
**
**      CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
**        EXPORTING
**          tabname          = 'ZONST_OC_VAR'
**          fieldname        = 'SIGN'
**          display          = e_display
**          callback_program = 'BCALV_F4'
**          value            = lv_help_valu
**          callback_form    = 'F4'
**        TABLES
**          return_tab       = lt_f4.
**
**      ASSIGN er_event_data->m_data->* TO <itab>.
**
**      READ TABLE lt_f4 INTO ls_f4 INDEX 1.
**      IF NOT ls_f4 IS INITIAL.
***        PERFORM clear_varatt.
**
**        ls_modi-row_id    = es_row_no-row_id.
**        ls_modi-fieldname = 'SIGN'.
**        ls_modi-value     = ls_f4-fieldval.
**        APPEND ls_modi TO <itab>.
**        gs_variant_alv-sign = ls_f4-fieldval.
**        gs_variant_alv-vtext = gs_varatt-attribute.
**
**        READ TABLE gt_variant_alv ASSIGNING <fs_var> INDEX gv_index_v.
**        IF sy-subrc = 0.
***          <fs_var>-option = gs_variant_alv-option.
**          <fs_var>-sign = gs_variant_alv-sign.
**          <fs_var>-vtext = gs_variant_alv-vtext.
**          READ TABLE gt_vardyn INTO ls_vardyn WITH KEY description = <fs_var>-vtext.
**          IF sy-subrc = 0.
**            <fs_var>-sapvar = ls_vardyn-sapvar.
**          ENDIF.
**        ENDIF.
**
**        er_event_data->m_event_handled = abap_true.
***        er_event_data->m_value         = ls_f4-fieldval.
**
**      ENDIF.
***OPTI
**    ELSE.
**
**
**      CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
**        EXPORTING
**          tabname          = 'ZONST_OC_VAR'
**          fieldname        = 'OPTI'
**          display          = e_display
**          callback_program = 'BCALV_F4'
**          value            = lv_help_valu
**          callback_form    = 'F4'
**        TABLES
**          return_tab       = lt_f4.
**
**      ASSIGN er_event_data->m_data->* TO <itab>.
**
**      READ TABLE lt_f4 INTO ls_f4 INDEX 1.
**      IF NOT ls_f4 IS INITIAL.
***        PERFORM clear_varatt.
**
**        ls_modi-row_id    = es_row_no-row_id.
**        ls_modi-fieldname = 'OPTION'.
**        ls_modi-value     = ls_f4-fieldval.
**        APPEND ls_modi TO <itab>.
**        gs_variant_alv-option = ls_f4-fieldval.
**        gs_variant_alv-vtext = gs_varatt-attribute.
**
**        READ TABLE gt_variant_alv ASSIGNING <fs_var> INDEX gv_index_v.
**        IF sy-subrc = 0.
**          <fs_var>-option = gs_variant_alv-option.
***          <fs_var>-sign = gs_variant_alv-sign.
**          <fs_var>-vtext = gs_variant_alv-vtext.
**          READ TABLE gt_vardyn INTO ls_vardyn WITH KEY description = <fs_var>-vtext.
**          IF sy-subrc = 0.
**            <fs_var>-sapvar = ls_vardyn-sapvar.
**          ENDIF.
**        ENDIF.
**
**        er_event_data->m_event_handled = abap_true.
***        er_event_data->m_value         = ls_return-fieldval.
**      ENDIF.
**
**    ENDIF.
**    er_event_data->m_event_handled = 'X'.
***    perform update_grid using lo_alv_variant.
**  ENDMETHOD.
**ENDCLASS.                    "lcl_event_handler_Varatt IMPLEMENTATION
