FUNCTION zonfm_one_connect_material.
*"----------------------------------------------------------------------
*"*"Update Function Module:
*"
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_WMARA) TYPE  MARA
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.

  DATA: field(50),
        lv_queue_name     TYPE trfcqin-qname,
        lw_edidd          TYPE edidd,
        lw_t20            TYPE e1edt20,
        lv_tknum          TYPE tknum,
        it_abap_callstack TYPE abap_callstack,
        ws_abap_callstack TYPE abap_callstack_line,
        it_syst_callstack TYPE sys_callst,
        ls_paramo         TYPE zonst_parameters,
        lt_opt            TYPE zon_ttrsdsselopt,
        ls_opt            TYPE zon_strsdsselopt,
        lt_opt1           TYPE zon_trsdsselopt,
        ls_opt1           TYPE rsdsselopt,
        lv_alias          TYPE boolean,
        lo_values         TYPE REF TO zoncl_oneconnect_values,
        w_tvar            TYPE tvarvc,
        v_query           TYPE string,
        r_bsart           TYPE RANGE OF bsart,
        w_rbsart          LIKE LINE OF r_bsart,
        v_delivery        TYPE vbeln_vl,
        lv_aliast         TYPE rvari_val_255.

  IF  i_wmara-matnr IS NOT INITIAL.
    CREATE OBJECT lo_values.
    lv_alias = abap_false.
    SELECT SINGLE low
      INTO lv_aliast
      FROM zonta_dl_param
      WHERE name = zoncl_oneconnect_values=>use_alias.
    IF sy-subrc = 0 AND lv_aliast = abap_true.
      lv_alias = abap_true.
    ENDIF.

    ls_paramo-p_alias  = lv_alias.
    ls_paramo-p_out    = 'T'.
    ls_paramo-p_log    = 'A'.
    ls_paramo-proceso  = lo_values->process_material.
    ls_paramo-cdobjcl  = lo_values->object_material.

    ls_opt-fieldnm  = 'MATNR'.
    ls_opt1-sign    = 'I'.
    ls_opt1-option  = 'EQ'.

    ls_opt1-low     = i_wmara-matnr.
    APPEND ls_opt1 TO lt_opt1.
    ls_opt-options  = lt_opt1.
    APPEND ls_opt TO lt_opt.
    CLEAR lt_opt1.

    CONCATENATE 'ZONDL_' i_wmara-matnr INTO lv_queue_name.

    CALL FUNCTION 'ZONFM_ONE_CONNECT'
      EXPORTING
        i_query      = 'NO-DISPLAY'
*       i_query      = v_query
        i_parameters = ls_paramo
        i_options    = lt_opt[]
        i_nowait     = abap_true.
  ENDIF.

ENDFUNCTION.
