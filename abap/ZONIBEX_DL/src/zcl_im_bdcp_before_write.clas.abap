* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZCL_IM_BDCP_BEFORE_WRITE definition
  public
  final
  create public .

public section.

  interfaces IF_EX_BDCP_BEFORE_WRITE .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IM_BDCP_BEFORE_WRITE IMPLEMENTATION.


  METHOD if_ex_bdcp_before_write~filter_bdcpv_before_write.
    TYPE-POOLS: zonec.
    DATA: w_chg    TYPE  bdcpv,
          w_param  TYPE  zonst_parameters,
          i_opt    TYPE  zon_ttrsdsselopt,
          w_opt    TYPE  zon_strsdsselopt,
          i_opt1   TYPE  zon_trsdsselopt,
          w_opt1   TYPE  rsdsselopt,
          v_qry    TYPE  string,
          lo_val   TYPE  REF TO zoncl_oneconnect_values,
          lv_alias TYPE  boolean,
          lv_bp    TYPE  string,
          lv_cust  TYPE  string,
          lv_kunnr TYPE  kunnr,
          lv_addr  TYPE  adrnr.

    CREATE OBJECT lo_val.

    lv_alias = abap_false.

    DATA: lv_aliast type zonta_dl_param-low.
    SELECT SINGLE low
      INTO lv_aliast
      FROM zonta_dl_param
      WHERE name = zoncl_oneconnect_values=>use_alias.
    IF sy-subrc = 0 AND lv_aliast = 'X'.
      lv_alias = abap_true.
    ENDIF.

    READ TABLE change_pointers INTO w_chg INDEX 1.
    CASE w_chg-mestype.
      WHEN 'MATMAS'.
        w_opt-fieldnm  = lo_val->so_matnr.
        w_opt1-sign    = zonec_signi.
        w_opt1-option  = zonec_optioneq.
        w_opt1-low     = w_chg-cdobjid.
        APPEND w_opt1 TO i_opt1.
        w_opt-options  = i_opt1.
        APPEND w_opt TO i_opt.

        w_param-p_objeto = lo_val->object_material.
        w_param-p_alias  = lv_alias.
        CLEAR w_param-proceso .
        w_param-cdobjcl  = lo_val->object_material.

        CALL FUNCTION 'ZONFM_ONE_CONNECT'
          IN BACKGROUND TASK DESTINATION 'NONE'
          EXPORTING
            i_query      = v_qry
            i_parameters = w_param
            i_options    = i_opt[].

      WHEN 'DEBMAS' OR 'DEBMAS2'.
        lv_cust  = w_chg-cdobjid+4(10).
        lv_kunnr = lv_cust.

        data: lv_tmp type kunnr.
        SELECT SINGLE kunnr INTO lv_tmp FROM kna1 WHERE kunnr = lv_kunnr.
        IF sy-subrc NE 0.
          SELECT SINGLE partner INTO lv_tmp FROM but000 WHERE partner = lv_kunnr.
        ENDIF.

        IF lv_tmp IS NOT INITIAL.
          w_opt-fieldnm  = lo_val->so_kunnr.
          w_opt1-sign    = zonec_signi.
          w_opt1-option  = zonec_optioneq.
          w_opt1-low     = lv_kunnr.
          APPEND w_opt1 TO i_opt1.
          w_opt-options  = i_opt1.
          APPEND w_opt TO i_opt.

          w_param-p_objeto = lo_val->object_customer.
          w_param-p_alias  = lv_alias.
          CLEAR w_param-proceso .
          w_param-cdobjcl  = lo_val->object_customer.

          CALL FUNCTION 'ZONFM_ONE_CONNECT'
            IN BACKGROUND TASK DESTINATION 'NONE'
            EXPORTING
              i_query      = v_qry
              i_parameters = w_param
              i_options    = i_opt[].
        ENDIF.

      WHEN 'ADR3MAS' OR 'ADRMAS'.

        lv_addr = w_chg-cdobjid+4(10).

        SELECT SINGLE kunnr INTO lv_kunnr FROM kna1 WHERE adrnr = lv_addr.
        IF sy-subrc NE 0.
          SELECT SINGLE partner INTO lv_kunnr FROM but020 WHERE addrnumber = lv_addr.
        ENDIF.

        IF lv_kunnr IS NOT INITIAL.
          w_opt-fieldnm  = lo_val->so_kunnr.
          w_opt1-sign    = zonec_signi.
          w_opt1-option  = zonec_optioneq.
          w_opt1-low     = lv_kunnr.
          APPEND w_opt1 TO i_opt1.
          w_opt-options  = i_opt1.
          APPEND w_opt TO i_opt.

          w_param-p_objeto = lo_val->object_customer.
          w_param-p_alias  = lv_alias.
          CLEAR w_param-proceso .
          w_param-cdobjcl = lo_val->object_customer.

          CALL FUNCTION 'ZONFM_ONE_CONNECT'
            IN BACKGROUND TASK DESTINATION 'NONE'
            EXPORTING
              i_query      = v_qry
              i_parameters = w_param
              i_options    = i_opt[].
        ENDIF.
      WHEN OTHERS.
    ENDCASE.


  ENDMETHOD.
ENDCLASS.
