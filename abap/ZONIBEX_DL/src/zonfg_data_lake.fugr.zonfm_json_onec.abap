FUNCTION zonfm_json_onec.
*"----------------------------------------------------------------------
*"*"Interfase local
*"  IMPORTING
*"     REFERENCE(OBJECT) LIKE  NAST STRUCTURE  NAST
*"     REFERENCE(I_DELETION) TYPE  BOOLEAN OPTIONAL
*"  EXCEPTIONS
*"      ERROR_MESSAGE_RECEIVED
*"      DATA_NOT_RELEVANT_FOR_SENDING
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.

  CONSTANTS: lc_i  TYPE sign   VALUE 'I',
             lc_eq TYPE option VALUE 'EQ',
             lc_x  TYPE c      VALUE 'X',
             lc_t  TYPE c      VALUE 'T'.

  DATA: lv_doc         TYPE  cdobjectv,
        lv_key         TYPE  char30,
        lt_opt         TYPE  zon_ttrsdsselopt,
        ls_opt         TYPE  zon_strsdsselopt,
        lt_opt1        TYPE  zon_trsdsselopt,
        ls_opt1        TYPE  rsdsselopt,
        lo_val         TYPE  REF TO zoncl_oneconnect_values,
        v_out          TYPE  c,
        ls_param       TYPE  zonst_parameters,
        lv_alias       TYPE  boolean,
        lv_queue_name  TYPE trfcqin-qname,
        lv_proceso     TYPE zonde_proceso,
        lv_objeto_cust TYPE cdobjectcl,
        lv_vbeln       TYPE vbeln,
        lv_ebeln       TYPE ebeln,
        lv_tknum       TYPE tknum.

  CLEAR:  lv_doc, ls_param.
  CLEAR: ls_opt1, lt_opt1[], ls_opt.
  CREATE OBJECT lo_val.

  v_out = lc_t.
  CHECK object-objky IS NOT INITIAL.

  lv_alias = abap_false.
  lv_doc = object-objky.

  DATA: lv_aliast TYPE zonta_dl_param-low.
  SELECT SINGLE low
    INTO lv_aliast
    FROM zonta_dl_param
    WHERE name = zoncl_oneconnect_values=>use_alias.
  IF sy-subrc = 0 AND lv_aliast = lc_x.
    lv_alias = abap_true.
  ENDIF.

  ls_param-p_objeto = object-kschl.
  ls_param-p_alias  = lv_alias.
  ls_param-p_out    = v_out.

  CASE object-kschl.
    WHEN lo_val->c_kschl_p.  "sales order
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = lv_doc
        IMPORTING
          output = lv_vbeln.

      ls_opt-fieldnm  = lo_val->so_vbeln.
      ls_opt1-sign    = lc_i.
      ls_opt1-option  = lc_eq.
      ls_opt1-low     = lv_doc.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.

      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales.


    WHEN lo_val->c_kschl_d.  "delivery

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = lv_doc
        IMPORTING
          output = lv_ebeln.

      ls_opt-fieldnm  = lo_val->so_vbelnd.
      ls_opt1-sign    = lc_i.
      ls_opt1-option  = lc_eq.
      ls_opt1-low     = lv_doc.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.

      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales_delivery.


    WHEN lo_val->c_kschl_f.  "sales billing
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = lv_doc
        IMPORTING
          output = lv_ebeln.

      ls_opt-fieldnm  = lo_val->so_vbelnf.
      ls_opt1-sign    = lc_i.
      ls_opt1-option  = lc_eq.
      ls_opt1-low     = lv_doc.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales_invoice.


    WHEN lo_val->c_kschl_s.  "Shipment
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = lv_doc
        IMPORTING
          output = lv_tknum.

      ls_opt-fieldnm  = lo_val->so_tknum.
      ls_opt1-sign    = lc_i.
      ls_opt1-option  = lc_eq.
      ls_opt1-low     = lv_tknum.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.
      lv_proceso     = lo_val->process_shipment.
      lv_objeto_cust = lo_val->object_shipment.

    WHEN lo_val->c_kschl_c.  "purchase order
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = lv_doc
        IMPORTING
          output = lv_ebeln.

      ls_opt-fieldnm  = lo_val->so_ebeln.
      ls_opt1-sign    = lc_i.
      ls_opt1-option  = lc_eq.
      ls_opt1-low     = lv_doc.
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.

      lv_proceso     = lo_val->process_purchase.
      CLEAR lv_objeto_cust.

    WHEN lo_val->c_kschl_m. "inventory

      ls_opt-fieldnm  = lo_val->so_mblnr.
      ls_opt1-sign    = lc_i.
      ls_opt1-option  = lc_eq.
      ls_opt1-low     = object-objky+0(10).
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.
      lv_doc = object-objky+0(10).
      CLEAR: ls_opt1, lt_opt1[], ls_opt.

      ls_opt-fieldnm  = lo_val->so_mjahr.
      ls_opt1-sign    = lc_i.
      ls_opt1-option  = lc_eq.
      ls_opt1-low     = object-objky+10(4).
      APPEND ls_opt1 TO lt_opt1.
      ls_opt-options  = lt_opt1.
      APPEND ls_opt TO lt_opt.
      CLEAR: ls_opt1, lt_opt1[], ls_opt.

      lv_proceso     = lo_val->process_invmgmt.
      CLEAR lv_objeto_cust.

    WHEN OTHERS.
  ENDCASE.

  ls_param-proceso = lv_proceso.
  ls_param-cdobjcl = lv_objeto_cust.
  ls_param-p_deletion = i_deletion.

  IF lines( lt_opt ) > 0.
    CONCATENATE 'ZONDL_' lv_doc INTO lv_queue_name.
    CALL FUNCTION 'TRFC_SET_QIN_PROPERTIES'
      EXPORTING
        qin_name           = lv_queue_name
      EXCEPTIONS
        invalid_queue_name = 1
        OTHERS             = 2.

    CALL FUNCTION 'ZONFM_ONE_CONNECT'
      IN BACKGROUND TASK DESTINATION 'NONE'
      EXPORTING
        i_query      = ''
        i_parameters = ls_param
        i_options    = lt_opt[].
  ENDIF.
ENDFUNCTION.
