* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*----------------------------------------------------------------------*
*       CLASS ZONCL_IM_ONIM_SD_COND_SAVE_A DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS zoncl_im_onim_sd_cond_save_a DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_ex_sd_cond_save_a .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZONCL_IM_ONIM_SD_COND_SAVE_A IMPLEMENTATION.


  METHOD if_ex_sd_cond_save_a~condition_save_exit.
*******
*******    TYPE-POOLS: zonec.
*******
*******    TYPES: BEGIN OF st_knumh,
*******             knumh TYPE knumh,
*******           END OF st_knumh.
*******
*******
*******    DATA: ls_param      TYPE zonst_parameters,
*******          lt_opt        TYPE zon_ttrsdsselopt,
*******          ls_opt        TYPE zon_strsdsselopt,
*******          lt_opt1       TYPE zon_trsdsselopt,
*******          ls_opt1       TYPE rsdsselopt,
*******          lv_alias      TYPE boolean,
*******          lv_queue_name TYPE trfcqin-qname,
*******          lo_values     TYPE REF TO zoncl_oneconnect_values,
*******          ls_time         LIKE LINE OF ct_time,
*******          ls_plog_tab   TYPE aft_image,
*******          ls_konh       TYPE konhdb,
*******          ls_konp       TYPE konpdb,
*******          lt_knumh      TYPE STANDARD TABLE OF st_knumh,
*******          ls_knumh      TYPE st_knumh.
*******
*******    DATA: lv_tabla TYPE char4.
*******
*******    FIELD-SYMBOLS: <fs>       TYPE any,
*******                   <lv_value> TYPE any,
*******                   <fs_knumh> TYPE st_knumh.
*******
*******    CREATE OBJECT lo_values.
*******
*******    lv_alias = abap_false.
*******
*******    DATA: lv_aliast TYPE zonta_dl_param-low,
*******          i_tabla TYPE TABLE OF zonta_data_lake,
*******          w_tabla TYPE zonta_data_lake,
*******          w_colum TYPE zonta_dl_columns.
*******    SELECT *
*******      FROM zonta_data_lake
*******      INTO TABLE i_tabla
*******      WHERE cdobjcl = 'BUS1171'.
*******
*******    SELECT SINGLE low
*******      INTO lv_aliast
*******      FROM zonta_dl_param
*******      WHERE name = zoncl_oneconnect_values=>use_alias.
*******    IF sy-subrc = 0 AND lv_aliast = abap_true.
*******      lv_alias = abap_true.
*******    ENDIF.
*******
*******    ls_param-p_alias  = lv_alias.
*******    ls_param-p_out    = 'T'.
*******    ls_param-p_log    = 'A'.
*******    ls_param-proceso  = lo_values->process_pricing.
*******    ls_param-cdobjcl  = lo_values->object_pricing.
*******
*******    LOOP AT ct_time INTO ls_time.
*******      CONCATENATE ls_time-kvewe ls_time-kotabnr INTO lv_tabla.
*******      CONDENSE lv_tabla.
*******      READ TABLE i_tabla INTO w_tabla WITH KEY tabname = lv_tabla.
*******      IF sy-subrc NE 0.
*******        CONTINUE.
*******      ENDIF.
*******
*******      APPEND INITIAL LINE TO lt_knumh ASSIGNING <fs_knumh>.
*******      <fs_knumh>-knumh = ls_time-knumh.
*******    ENDLOOP.
*******
*******
*******
*******    SORT lt_knumh BY knumh.
*******    DELETE ADJACENT DUPLICATES FROM lt_knumh.
*******    IF lt_knumh[] IS NOT INITIAL.
*******      LOOP AT lt_knumh INTO ls_knumh.
*******        CLEAR lt_opt1.
*******        ls_opt-fieldnm = lo_values->so_knumh.
*******        ls_opt1-sign    = zonec_signi.
*******        ls_opt1-option  = zonec_optioneq.
*******        ls_opt1-low     = ls_knumh-knumh.
*******        APPEND ls_opt1 TO lt_opt1.
*******        ls_opt-options  = lt_opt1.
*******        APPEND ls_opt TO lt_opt.
*******
*******        CALL FUNCTION 'ZONFM_ONE_CONNECT_COMMIT'
*******          IN UPDATE TASK
*******          EXPORTING
*******            i_parameters = ls_param
*******            i_options    = lt_opt[].
*******      ENDLOOP.
*******    ENDIF.
  ENDMETHOD.                    "if_ex_sd_cond_save_a~condition_save_exit
ENDCLASS.
