* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_HIST_SPL_HR_F
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  SELECTIONSCREEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM selectionscreen .

  LOOP AT SCREEN.
    IF screen-group1 EQ 'ORG'
    OR screen-group1 EQ 'PER'.
      screen-active = '0'.
    ENDIF.


    IF  p_orgs  EQ abap_true.  "Organizational structure
      IF screen-group1 = 'ORG'.
        screen-active = '1'.
      ENDIF.
    ELSEIF  p_pers  EQ abap_true.  "Personnel structure
      IF screen-group1 = 'PER'.
        screen-active = '1'.
      ENDIF.
    ENDIF.

    IF screen-active = '0'.
      screen-invisible = '1'.
    ENDIF.

    MODIFY SCREEN.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .


  DATA: lv_error       TYPE  c,
        ls_par         TYPE  zonst_parameters,
        lt_so          TYPE  zon_trsdsselopt,
        lt_opt         TYPE  zon_ttrsdsselopt,
        lo_val         TYPE  REF TO zoncl_oneconnect_values,
        lv_proceso     TYPE  zonde_proceso,
        lv_mestyp      TYPE  edi_mestyp,
        lv_objeto_cust TYPE  cdobjectcl,
        lv_deletion    TYPE  boolean,
        lv_out         TYPE  c.

  CLEAR lv_out.
  IF p_string IS NOT INITIAL.
    lv_out = c_s.
  ELSE.
    lv_out = c_t.
  ENDIF.
  REFRESH lt_opt[].

  CREATE OBJECT lo_val.
  CLEAR lt_opt[].

  IF p_pers EQ abap_true.
    PERFORM add_parameter USING lo_val->so_begda  s_begda[]  CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_endda  s_endda[]  CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_infty  s_infty[]  CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_subty  s_subty[]  CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_pernr  s_pernr[]  CHANGING lt_opt[].
    ls_par-p_table = c_pa.
  ELSE.
    PERFORM add_parameter USING lo_val->so_begda  s_begda[]  CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_endda  s_endda[]  CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_infty  s_inftyp[] CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_subty  s_subtyp[] CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_objid  s_objid[]  CHANGING lt_opt[].
    PERFORM add_parameter USING lo_val->so_plvar  s_plvar[]  CHANGING lt_opt[].
    ls_par-p_table = c_hrp.
  ENDIF.

  lv_proceso = lo_val->process_hcm_tables.
  CLEAR lv_objeto_cust.


  ls_par-p_alias  = p_alias.
  ls_par-proceso = lv_proceso.
  ls_par-cdobjcl = lv_objeto_cust.


  IF p_loge = abap_true.
    lv_error = c_e.
  ELSEIF p_loga = abap_true.
    lv_error = c_a.
  ELSEIF p_logn = abap_true.
    lv_error = c_n.
  ENDIF.

  ls_par-p_out   = lv_out.
*  ls_par-p_table = p_table.
  ls_par-p_log   = lv_error.
  ls_par-p_dest  = p_dest.


* Call main function to do the whole procedure
  CALL FUNCTION 'ZONFM_ONE_CONNECT'
    EXPORTING
      i_query      = space
      i_parameters = ls_par
      i_options    = lt_opt[].

  CLEAR lt_opt[].
  CLEAR ls_par.

ENDFORM.


*&---------------------------------------------------------------------*
*& Form add_parameter
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> LC_VBELN
*&      <-- LT_OPT[]
*&---------------------------------------------------------------------*
FORM add_parameter  USING    p_parameter
                             p_sopt TYPE ANY TABLE
                    CHANGING p_topt TYPE zon_ttrsdsselopt.

  FIELD-SYMBOLS: <fs_data> TYPE any.
  DATA: ls_tmp  TYPE  zon_trsdsselopt,
        ls_tmps TYPE  rsdsselopt,
        ls_opt  TYPE  zon_strsdsselopt.

  IF NOT p_sopt IS INITIAL.
    ls_opt-fieldnm = p_parameter.

    LOOP AT p_sopt ASSIGNING <fs_data>.
      MOVE-CORRESPONDING <fs_data> TO ls_tmps.
      APPEND ls_tmps TO ls_tmp.
    ENDLOOP.

    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO p_topt[].
  ENDIF.

ENDFORM.
