* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_CUSTOMER_ADD_DATA definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces IF_EX_CUSTOMER_ADD_DATA .
protected section.
private section.
ENDCLASS.



CLASS ZONCL_CUSTOMER_ADD_DATA IMPLEMENTATION.


method IF_EX_CUSTOMER_ADD_DATA~BUILD_TEXT_FOR_CHANGE_DETAIL.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~CHECK_ACCOUNT_NUMBER.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~CHECK_ADD_ON_ACTIVE.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~CHECK_ALL_DATA.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~CHECK_DATA_CHANGED.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~GET_CHANGEDOCS_FOR_OWN_TABLES.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~INITIALIZE_ADD_ON_DATA.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~MODIFY_ACCOUNT_NUMBER.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~PRESET_VALUES_CCODE.

endmethod.


method IF_EX_CUSTOMER_ADD_DATA~PRESET_VALUES_SAREA.
endmethod.


method IF_EX_CUSTOMER_ADD_DATA~READ_ADD_ON_DATA.
endmethod.


METHOD if_ex_customer_add_data~save_data.


** AUTOMATIC DOCUMENT SENDING FOR ONECONNECT.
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

  IF  i_kunnr IS NOT INITIAL.
    CREATE OBJECT lo_values.
    lv_alias = abap_false.
    SELECT SINGLE low
      INTO lv_aliast
      FROM zonta_dl_param
      WHERE name = zoncl_oneconnect_values=>use_alias.
    IF sy-subrc = 0 AND lv_aliast = abap_true.
      lv_alias = abap_true.
    ENDIF.

*    ls_paramo-p_objeto  = lo_values->object_sales_invoice.
*      ls_paramo-p_objeto  = 'ZDEL'.
    ls_paramo-p_alias  = lv_alias.
    ls_paramo-p_out    = 'T'.
    ls_paramo-p_log    = 'A'.
    ls_paramo-proceso  = lo_values->process_customer.
    ls_paramo-cdobjcl  = lo_values->object_customer.

    ls_opt-fieldnm  = 'KUNNR'.
    ls_opt1-sign    = 'I'.
    ls_opt1-option  = 'EQ'.

    ls_opt1-low     = i_kunnr.
    APPEND ls_opt1 TO lt_opt1.
    ls_opt-options  = lt_opt1.
    APPEND ls_opt TO lt_opt.
    CLEAR lt_opt1.
    WAIT UP TO 5 SECONDS.

    CONCATENATE 'ZONDL_' i_kunnr INTO lv_queue_name.
    CALL FUNCTION 'TRFC_SET_QIN_PROPERTIES'
      EXPORTING
        qin_name           = lv_queue_name
      EXCEPTIONS
        invalid_queue_name = 1
        OTHERS             = 2.

    CALL FUNCTION 'ZONFM_ONE_CONNECT'
      IN BACKGROUND TASK DESTINATION 'NONE'
      EXPORTING
        i_query      = 'NO-DISPLAY'
*       i_query      = v_query
        i_parameters = ls_paramo
        i_options    = lt_opt[].
  ENDIF.
  DATA: w_obj TYPE zonta_obj_oc,
        v_event TYPE swetypecou-event,
        v_kunnr TYPE kunnr.
  SELECT SINGLE *
    FROM zonta_obj_oc
    INTO w_obj
    WHERE cdobjectcl =  'DEBI'
      AND objtype    = 'BUS1006'.
  IF sy-subrc = 0.
    DATA v_key TYPE sweinstcou-objkey.
    v_key = i_kunnr.

    SELECT SINGLE kunnr INTO v_kunnr
      FROM kna1 WHERE kunnr = i_kunnr.
    IF sy-subrc = '0'.
      v_event = 'CHANGED'.
    ELSE.
      v_event = 'CREATED'.
    ENDIF.
    CALL FUNCTION 'SWE_EVENT_CREATE'
      EXPORTING
        objtype           = 'BUS1006'
        objkey            = v_key   " object key
        event             = v_event "'CREATED'      " event name
*       creator           = ''
        start_with_delay  = 'X'
*       commit_work       = 'X'
      EXCEPTIONS
        objtype_not_found = 1
        OTHERS            = 2.

    IF sy-subrc <> 0.
      MESSAGE 'Error al lanzar el evento' TYPE 'E'.
    ENDIF.

  ENDIF.


ENDMETHOD.


method IF_EX_CUSTOMER_ADD_DATA~SET_USER_INPUTS.
endmethod.
ENDCLASS.
