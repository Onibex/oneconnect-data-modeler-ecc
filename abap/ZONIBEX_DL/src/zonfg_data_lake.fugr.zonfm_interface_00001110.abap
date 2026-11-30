FUNCTION ZONFM_INTERFACE_00001110.
*"--------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_XBKPF) LIKE  BKPF STRUCTURE  BKPF
*"     VALUE(I_YBKPF) LIKE  BKPF STRUCTURE  BKPF
*"  TABLES
*"      XBSED STRUCTURE  FBSED
*"      YBSED STRUCTURE  FBSED
*"      XBSEG STRUCTURE  FBSEG
*"      YBSEG STRUCTURE  FBSEG
*"--------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.

*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_XBKPF) LIKE  BKPF STRUCTURE  BKPF
*"     VALUE(I_YBKPF) LIKE  BKPF STRUCTURE  BKPF
*"  TABLES
*"      XBSED STRUCTURE  FBSED
*"      YBSED STRUCTURE  FBSED
*"      XBSEG STRUCTURE  FBSEG
*"      YBSEG STRUCTURE  FBSEG
*"----------------------------------------------------------------------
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

  data lv_aliast type zonta_dl_param-low.
  SELECT SINGLE low
    INTO lv_aliast
    FROM zonta_dl_param
    WHERE name = zoncl_oneconnect_values=>use_alias.
  IF sy-subrc = 0 AND lv_aliast = abap_true.
    lv_alias = abap_true.
  ENDIF.

  ls_param-p_objeto	= lo_values->object_acct_doc_automatic.
  ls_param-p_alias  = lv_alias.
  ls_param-p_out    = 'T'.
  ls_param-p_log    = 'A'.
  ls_param-proceso = lo_values->process_acct_doc_automatic.

  ls_opt-fieldnm = lo_values->so_belnr.
  ls_opt1-sign    = zonec_signi.
  ls_opt1-option  = zonec_optioneq.
  ls_opt1-low     = i_xbkpf-belnr.
  APPEND ls_opt1 TO lt_opt1.
  ls_opt-options  = lt_opt1.
  APPEND ls_opt TO lt_opt.

  ls_opt-fieldnm = lo_values->so_bukrs.
  ls_opt1-sign    = zonec_signi.
  ls_opt1-option  = zonec_optioneq.
  ls_opt1-low     = i_xbkpf-bukrs.
  APPEND ls_opt1 TO lt_opt1.
  ls_opt-options  = lt_opt1.
  APPEND ls_opt TO lt_opt.

  ls_opt-fieldnm = lo_values->so_gjahr.
  ls_opt1-sign    = zonec_signi.
  ls_opt1-option  = zonec_optioneq.
  ls_opt1-low     = i_xbkpf-gjahr.
  APPEND ls_opt1 TO lt_opt1.
  ls_opt-options  = lt_opt1.
  APPEND ls_opt TO lt_opt.

  CALL FUNCTION 'ZONFM_ONE_CONNECT'
    IN BACKGROUND TASK DESTINATION 'NONE'
    EXPORTING
      i_query      = space
      i_parameters = ls_param
      i_options    = lt_opt[].




ENDFUNCTION.
