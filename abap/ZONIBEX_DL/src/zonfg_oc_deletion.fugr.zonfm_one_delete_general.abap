FUNCTION zonfm_one_delete_general.
*"----------------------------------------------------------------------
*"*"Interfase local
*"  IMPORTING
*"     VALUE(CHANGE_DOC_OBJECT) TYPE  SWECDOBJ-CDOBJECTCL OPTIONAL
*"     VALUE(OBJTYPE) TYPE  SWECDOBJ-OBJTYPE OPTIONAL
*"     VALUE(OBJKEY) TYPE  SWEINSTCOU-OBJKEY OPTIONAL
*"  TABLES
*"      DELETION_TABLE TYPE  CDPOS_TAB
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.

  CONSTANTS: lc_d TYPE c LENGTH 1   VALUE 'D',
             lc_x TYPE c LENGTH 1   VALUE 'X',
             lc_a TYPE c LENGTH 1   VALUE 'A',
             lc_t TYPE c LENGTH 1   VALUE 'T'.

  DATA: lt_keys       TYPE zontt_deletion,
        ls_key        TYPE zonst_deletion,
        lv_size       TYPE zonde_num30,
        lv_records    TYPE zonde_num30,
        lv_sizet      TYPE zonde_num30,
        lv_recordst   TYPE zonde_num30,
        ls_parameters TYPE zonst_parameters,
        lo_onec       TYPE REF TO zoncl_oneconnect_process,
        lv_alias      TYPE boolean.

  DATA: ls_cust_dl   TYPE zonta_cust_dl,
        lt_data_lake TYPE STANDARD TABLE OF zonta_data_lake.
  DATA: lv_aliast    TYPE zonta_dl_param-low.

  DATA: ls_data_lake      TYPE zonta_data_lake,
        ls_deletion_table TYPE cdpos.

  DELETE deletion_table WHERE chngind NE lc_d.
  IF lines( deletion_table ) > 0.

    SELECT SINGLE *
      INTO ls_cust_dl
      FROM zonta_cust_dl
      WHERE cdobjectcl = change_doc_object.

    IF sy-subrc = 0.
      SELECT *
        INTO TABLE lt_data_lake
        FROM zonta_data_lake
        WHERE cdobjcl = ls_cust_dl-cdobjcl
          AND mestyp  = ls_cust_dl-mestyp.
      DELETE lt_data_lake WHERE priority > 2.
      SORT lt_data_lake BY priority.
    ENDIF.

    IF lo_onec IS INITIAL.
      CREATE OBJECT lo_onec.
    ENDIF.

    lv_alias = abap_false.

    SELECT SINGLE low
      INTO lv_aliast
      FROM zonta_dl_param
      WHERE name = zoncl_oneconnect_values=>use_alias.
    IF sy-subrc = 0 AND lv_aliast = lc_x.
      lv_alias = abap_true.
    ENDIF.

    ls_parameters-p_out   = lc_t.
    ls_parameters-p_log   = lc_a.
    ls_parameters-p_alias = lv_alias.
    ls_parameters-proceso = ls_cust_dl-proceso.
    ls_parameters-cdobjcl = ls_cust_dl-cdobjcl.
    ls_parameters-p_objeto = ls_cust_dl-mestyp.




    SORT deletion_table BY tabname.
    LOOP AT lt_data_lake INTO ls_data_lake.
      LOOP AT deletion_table INTO ls_deletion_table WHERE tabname = ls_data_lake-tabname.
        CLEAR ls_key.
        CLEAR lt_keys[].
        ls_key-mestyp = ls_data_lake-mestyp.
        ls_key-tabname = ls_data_lake-tabname.
        ls_key-tabkey = ls_deletion_table-tabkey.
        APPEND ls_key TO lt_keys.

        ls_parameters-p_table = ls_data_lake-tabname.

        CALL METHOD lo_onec->send_deleted_data
          EXPORTING
            i_parameters = ls_parameters
            i_conf       = ls_cust_dl
            i_deletion   = lt_keys[]
          IMPORTING
            e_size       = lv_size
            e_records    = lv_records.

        lv_sizet    = lv_sizet + lv_size.
        lv_recordst = lv_recordst + lv_records.
      ENDLOOP.
    ENDLOOP.
  ENDIF.

ENDFUNCTION.
