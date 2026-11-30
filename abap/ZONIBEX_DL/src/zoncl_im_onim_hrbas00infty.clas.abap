* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_IM_ONIM_HRBAS00INFTY definition
  public
  final
  create public .

public section.

  interfaces IF_EX_HRBAS00INFTY .
protected section.
private section.
ENDCLASS.



CLASS ZONCL_IM_ONIM_HRBAS00INFTY IMPLEMENTATION.


  method IF_EX_HRBAS00INFTY~AFTER_INPUT.
  endmethod.


  method IF_EX_HRBAS00INFTY~BEFORE_OUTPUT.
  endmethod.


  method IF_EX_HRBAS00INFTY~BEFORE_UPDATE.
  endmethod.


  METHOD if_ex_hrbas00infty~in_update.
    TYPE-POOLS: zonec.
    DATA: ls_param      TYPE zonst_parameters,
          lt_opt        TYPE zon_ttrsdsselopt,
          ls_opt        TYPE zon_strsdsselopt,
          lt_opt1       TYPE zon_trsdsselopt,
          ls_opt1       TYPE rsdsselopt,
          lv_alias      TYPE boolean,
          lv_queue_name TYPE trfcqin-qname,
          lo_values     TYPE REF TO zoncl_oneconnect_values,
          ls_plog_tab   TYPE aft_image.

    FIELD-SYMBOLS: <fs>       TYPE any,
                   <lv_value> TYPE any.

    CREATE OBJECT lo_values.

    lv_alias = abap_false.

    DATA: lv_aliast TYPE zonta_dl_param-low.
    SELECT SINGLE low
      INTO lv_aliast
      FROM zonta_dl_param
      WHERE name = zoncl_oneconnect_values=>use_alias.
    IF sy-subrc = 0 AND lv_aliast = abap_true.
      lv_alias = abap_true.
    ENDIF.

    ls_param-p_table  = zonec_orgst.
    ls_param-p_alias  = lv_alias.
    ls_param-p_out    = 'T'.
    ls_param-p_log    = 'A'.
    ls_param-proceso = lo_values->process_hcm_tables.

    LOOP AT new_image INTO ls_plog_tab.
      CLEAR lt_opt1.
      ls_opt-fieldnm = lo_values->so_plvar.
      ls_opt1-sign    = zonec_signi.
      ls_opt1-option  = zonec_optioneq.
      ls_opt1-low     = ls_plog_tab-plvar.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.

      CLEAR lt_opt1.
      ls_opt-fieldnm  = lo_values->so_otype.
      ls_opt1-sign    = zonec_signi.
      ls_opt1-option  = zonec_optioneq.
      ls_opt1-low     = ls_plog_tab-otype.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.

      CLEAR lt_opt1.
      ls_opt-fieldnm = lo_values->so_objid.
      ls_opt1-sign    = zonec_signi.
      ls_opt1-option  = zonec_optioneq.
      ls_opt1-low     = ls_plog_tab-objid.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.

      CLEAR lt_opt1.
      ls_opt-fieldnm  = lo_values->so_infty.
      ls_opt1-sign    = zonec_signi.
      ls_opt1-option  = zonec_optioneq.
      ls_opt1-low     = ls_plog_tab-infty.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.

      CALL FUNCTION 'ZONFM_ONE_CONNECT_COMMIT'
        IN UPDATE TASK
        EXPORTING
          i_parameters = ls_param
          i_options    = lt_opt[].

    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
