FUNCTION   zonfm_one_connect .
*"----------------------------------------------------------------------
*"*"Interfase local
*"  IMPORTING
*"     VALUE(I_OUT) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_QUERY) TYPE  STRING OPTIONAL
*"     VALUE(I_TABLE) TYPE  TABNAME OPTIONAL
*"     VALUE(I_PARAMETERS) TYPE  ZONST_PARAMETERS OPTIONAL
*"     VALUE(I_WAIT) TYPE  NUM OPTIONAL
*"     VALUE(I_LOG) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_DEST) TYPE  RFCDEST OPTIONAL
*"     VALUE(I_OPTIONS) TYPE  ZON_TTRSDSSELOPT OPTIONAL
*"     VALUE(I_NOWAIT) TYPE  BOOLEAN OPTIONAL
*"  TABLES
*"      T_SO TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_VBELN TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_AUART TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_VBELNF TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_FKART TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_VBELND TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_LFART TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_MATNR TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_SAKNR TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_KUNNR TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_EBELN TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_BSART TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_BANFN TYPE  ZON_TRSDSSELOPT OPTIONAL
*"      T_DELE TYPE  ZONTT_DELETION OPTIONAL
*"      T_AUFNR TYPE  ZON_TRSDSSELOPT OPTIONAL
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
  DATA: gs_data_lake     TYPE zonta_data_lake,
        lo_onec          TYPE REF TO zoncl_oneconnect_process,
        lo_const         TYPE REF TO zoncl_oneconnect_values,
        lv_value         TYPE rsdsselop_,
        lo_json          TYPE REF TO zoncl_json_document,
        lv_return        TYPE string,
        lv_message       TYPE string,
        business_process TYPE zonde_proceso,
        lv_objeto_cust   TYPE cdobjectcl,
        lv_deletion      TYPE boolean,
        lv_noreturn      TYPE c.

  DATA: lr_proceso TYPE RANGE OF zonde_proceso,
        lr_cdobjcl TYPE RANGE OF cdobjectcl,
        ls_proceso LIKE LINE OF lr_proceso,
        ls_cdobjcl LIKE LINE OF lr_cdobjcl.

  TYPES: BEGIN OF st_cust,
           proceso TYPE zonta_cust_dl-proceso,
           cdobjcl TYPE zonta_cust_dl-cdobjcl,
           mestyp  TYPE zonta_cust_dl-mestyp,
         END OF st_cust.

  TYPES: BEGIN OF st_obj_dl,
           object_class     TYPE cdobjectcl,
           business_process TYPE zonde_proceso,
           description      TYPE zonde_descrip,
         END OF st_obj_dl.
  DATA: sent_objects TYPE STANDARD TABLE OF st_obj_dl,
        ls_sent      TYPE st_obj_dl.

  DATA: lt_cust TYPE STANDARD TABLE OF st_cust.
  DATA: total_size_sent          TYPE string,
        total_number_of_requests TYPE string.

  DATA: lt_cust_dl TYPE STANDARD TABLE OF zonta_cust_dl,
        ls_cust_dl TYPE zonta_cust_dl.

  CLEAR: gv_size, gv_sizet.
  CLEAR: gv_records, gv_recordst.
  CLEAR: total_size_sent.
  CLEAR: total_number_of_requests.

  IF lo_onec IS INITIAL.
    CREATE OBJECT lo_onec.
  ENDIF.

  IF lo_const IS INITIAL.
    CREATE OBJECT lo_const.
  ENDIF.

  IF i_query = 'NO-DISPLAY'.
    CLEAR i_query.
    lv_noreturn = 'X'.
    IF i_nowait IS INITIAL.
      WAIT UP TO 10 SECONDS.
    ENDIF.
  ENDIF.

  business_process = i_parameters-proceso.
  lv_objeto_cust = i_parameters-cdobjcl.
  IF NOT business_process IS INITIAL.
    ls_proceso-sign   = c_i.
    ls_proceso-option = c_eq.
    ls_proceso-low    = business_process.
    APPEND ls_proceso TO lr_proceso.
  ENDIF.

  IF NOT lv_objeto_cust IS INITIAL.
    ls_cdobjcl-sign   = c_i.
    ls_cdobjcl-option = c_eq.
    ls_cdobjcl-low    = lv_objeto_cust.
    APPEND ls_cdobjcl TO lr_cdobjcl.
  ENDIF.


  SELECT *                                              "#EC CI_NOORDER
    INTO TABLE lt_cust_dl
    FROM zonta_cust_dl
    WHERE proceso IN lr_proceso[]
      AND cdobjcl IN lr_cdobjcl[].

  SORT lt_cust_dl BY cdobjcl.

  WRITE: 'ONE CONNECT EXECUTION LOG'.
  SKIP.
  LOOP AT lt_cust_dl INTO ls_cust_dl.
    CALL METHOD lo_onec->execute_oneconnect_process
      EXPORTING
        i_par     = i_parameters
        i_conf    = ls_cust_dl
        i_query   = i_query
        i_options = i_options[]
      IMPORTING
        e_size    = gv_size
        e_records = gv_records.

    gv_sizet    = gv_sizet + gv_size.
    gv_recordst = gv_recordst + gv_records.
  ENDLOOP.


  IF lines( lt_cust_dl ) > 0.
    SELECT cdobjcl AS object_class text AS business_process description
    INTO TABLE sent_objects
    FROM zonta_obj_dl
      FOR ALL ENTRIES IN lt_cust_dl
    WHERE  cdobjcl = lt_cust_dl-cdobjcl
      AND  text    = lt_cust_dl-proceso.
  ENDIF.

  IF business_process IS INITIAL.
    READ TABLE sent_objects INTO ls_sent INDEX 1.
    IF sy-subrc = 0.
      business_process = ls_sent-business_process.
    ENDIF.
  ENDIF.
  IF lv_noreturn IS INITIAL.
    SHIFT gv_sizet    LEFT DELETING LEADING '0'.
    SHIFT gv_recordst LEFT DELETING LEADING '0'.
    total_size_sent = gv_sizet.
    total_number_of_requests = gv_recordst.
    SKIP.
    WRITE: / 'Business Process', business_process.
    SKIP.

    IF lines( sent_objects ) > 0.
      WRITE: /5 'Class',
             30 'Business_process',
             70 'Description'.
      LOOP AT sent_objects INTO ls_sent.
        WRITE: /5  ls_sent-object_class,
                 30 ls_sent-business_process,
                 70 ls_sent-description.
      ENDLOOP.
    ENDIF.

    SKIP 2.
    WRITE : / 'Total Size Sent',          30 total_size_sent.
    WRITE : / 'Total Number of requests', 30 total_number_of_requests.
    SKIP.
    SKIP.
    WRITE /: '**********Please validate complete log in ZONT_HIST_DL transaction code**********'.
  ENDIF.
ENDFUNCTION.
