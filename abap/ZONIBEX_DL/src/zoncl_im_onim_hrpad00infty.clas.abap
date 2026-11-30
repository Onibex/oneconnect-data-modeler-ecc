* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_IM_ONIM_HRPAD00INFTY definition
  public
  final
  create public .

public section.

  interfaces IF_EX_HRPAD00INFTY .
protected section.
private section.
ENDCLASS.



CLASS ZONCL_IM_ONIM_HRPAD00INFTY IMPLEMENTATION.


  method IF_EX_HRPAD00INFTY~AFTER_INPUT.
  endmethod.


  method IF_EX_HRPAD00INFTY~BEFORE_OUTPUT.
  endmethod.


  METHOD if_ex_hrpad00infty~in_update.

    TYPE-POOLS: zonec.
    DATA: ls_param      TYPE zonst_parameters,
          lt_opt        TYPE zon_ttrsdsselopt,
          ls_opt        TYPE zon_strsdsselopt,
          lt_opt1       TYPE zon_trsdsselopt,
          ls_opt1       TYPE rsdsselopt,
          lv_alias      TYPE boolean,
          lv_queue_name TYPE trfcqin-qname,
          lo_values     TYPE REF TO zoncl_oneconnect_values.

    FIELD-SYMBOLS: <fs>       TYPE any,
                   <lv_value> TYPE any.

    CREATE OBJECT lo_values.

    lv_alias = abap_false.

    DATA: lv_aliast type zonta_dl_param-low.
    SELECT SINGLE low
      INTO lv_aliast
      FROM zonta_dl_param
      WHERE name = zoncl_oneconnect_values=>use_alias.
    IF sy-subrc = 0 AND lv_aliast = abap_true.
      lv_alias = abap_true.
    ENDIF.

    ls_param-p_table  = 'PA'.
    ls_param-p_alias  = lv_alias.
    ls_param-p_out    = 'T'.
    ls_param-p_log    = 'A'.
    ls_param-proceso = lo_values->process_hcm_tables.


    ls_opt-fieldnm = lo_values->so_infty.
    ls_opt1-sign    = zonec_signi.
    ls_opt1-option  = zonec_optioneq.
    ls_opt1-low     = ipspar-infty.
    APPEND ls_opt1 TO lt_opt1.
    ls_opt-options  = lt_opt1.
    APPEND ls_opt TO lt_opt.

    CLEAR lt_opt1.
    ls_opt-fieldnm = lo_values->so_pernr.
    ls_opt1-sign    = zonec_signi.
    ls_opt1-option  = zonec_optioneq.
    ls_opt1-low     = ipspar-pernr.
    APPEND ls_opt1 TO lt_opt1.
    ls_opt-options  = lt_opt1.
    APPEND ls_opt TO lt_opt.

    CALL FUNCTION 'ZONFM_ONE_CONNECT_COMMIT'
      IN UPDATE TASK
      EXPORTING
        i_parameters = ls_param
        i_options    = lt_opt[].


  ENDMETHOD.
ENDCLASS.
