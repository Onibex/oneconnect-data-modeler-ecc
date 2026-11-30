* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_IM_MB_DOCUMENT_BADI definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces IF_EX_MB_DOCUMENT_BADI .
protected section.
private section.
ENDCLASS.



CLASS ZONCL_IM_MB_DOCUMENT_BADI IMPLEMENTATION.


METHOD if_ex_mb_document_badi~mb_document_before_update.
  CONSTANTS: lc_i  TYPE c VALUE 'I',
             lc_eq TYPE c LENGTH 2 VALUE 'EQ',
             lc_t  TYPE c VALUE 'T',
             lc_a  TYPE c VALUE 'A'.

  TYPE-POOLS: zonec.
  DATA: ls_param       TYPE zonst_parameters,
        lt_opt         TYPE zon_ttrsdsselopt,
        ls_opt         TYPE zon_strsdsselopt,
        lt_opt1        TYPE zon_trsdsselopt,
        ls_opt1        TYPE rsdsselopt,
        lv_alias       TYPE boolean,
        lv_proceso     TYPE zonde_proceso,
        lv_objeto_cust TYPE cdobjectcl,
        lv_queue_name  TYPE trfcqin-qname,
        lo_values      TYPE REF TO zoncl_oneconnect_values,
        ls_mkpf        LIKE LINE OF xmkpf.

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

  LOOP AT xmkpf INTO ls_mkpf.

    CLEAR: lt_opt[].
    ls_opt-fieldnm  = lo_values->so_mblnr.
    ls_opt1-sign    = lc_i.
    ls_opt1-option  = lc_eq.
    ls_opt1-low     = ls_mkpf-mblnr.
    APPEND ls_opt1 TO lt_opt1.
    ls_opt-options  = lt_opt1.
    APPEND ls_opt TO lt_opt.
    CLEAR: ls_opt1, lt_opt1[], ls_opt.

    ls_opt-fieldnm  = lo_values->so_mjahr.
    ls_opt1-sign    = lc_i.
    ls_opt1-option  = lc_eq.
    ls_opt1-low     = ls_mkpf-mjahr.
    APPEND ls_opt1 TO lt_opt1.
    ls_opt-options  = lt_opt1.
    APPEND ls_opt TO lt_opt.
    CLEAR: ls_opt1, lt_opt1[], ls_opt.

    lv_proceso     = lo_values->process_invmgmt.
    CLEAR lv_objeto_cust.
    ls_param-cdobjcl  = lv_objeto_cust.
    ls_param-p_alias  = lv_alias.
    ls_param-p_out    = lc_t.
    ls_param-p_log    = lc_a.
    ls_param-proceso = lv_proceso.


    ls_param-proceso = lv_proceso.
    ls_param-cdobjcl = lv_objeto_cust.


    CONCATENATE 'ZONDL_' ls_mkpf-mblnr INTO lv_queue_name.
    CALL FUNCTION 'TRFC_SET_QIN_PROPERTIES'
      EXPORTING
        qin_name           = lv_queue_name
      EXCEPTIONS
        invalid_queue_name = 1
        OTHERS             = 2.


    IF lines( lt_opt ) > 0.
      CALL FUNCTION 'ZONFM_ONE_CONNECT'
        IN BACKGROUND TASK DESTINATION 'NONE'
        EXPORTING
          i_query      = space
          i_parameters = ls_param
          i_options    = lt_opt[].
    ENDIF.

  ENDLOOP.
ENDMETHOD.


  method IF_EX_MB_DOCUMENT_BADI~MB_DOCUMENT_UPDATE.
  endmethod.
ENDCLASS.
