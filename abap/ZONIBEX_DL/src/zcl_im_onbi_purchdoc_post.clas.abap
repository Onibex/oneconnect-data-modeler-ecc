* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZCL_IM_ONBI_PURCHDOC_POST definition
  public
  final
  create public .

public section.

  interfaces IF_EX_ME_PURCHDOC_POSTED .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IM_ONBI_PURCHDOC_POST IMPLEMENTATION.


method IF_EX_ME_PURCHDOC_POSTED~POSTED.
** AUTOMATIC DOCUMENT SENDING FOR ONECONNECT.
  DATA: ls_paramo     TYPE zonst_parameters,
        lt_opt        TYPE zon_ttrsdsselopt,
        ls_opt        TYPE zon_strsdsselopt,
        lt_opt1       TYPE zon_trsdsselopt,
        ls_opt1       TYPE rsdsselopt,
        lv_alias      TYPE boolean,
        lv_queue_name TYPE trfcqin-qname,
        lo_values     TYPE REF TO zoncl_oneconnect_values,
        w_tvar        TYPE tvarvc,
        r_bsart       TYPE RANGE OF bsart,
        w_rbsart      LIKE LINE OF r_bsart.

  CREATE OBJECT lo_values.

  lv_alias = abap_true.

  ls_paramo-p_objeto  = lo_values->object_purchase.
  ls_paramo-p_alias  = lv_alias.
  ls_paramo-p_out    = 'T'.
  ls_paramo-p_log    = 'A'.
  CASE im_ekko-bstyp.
    WHEN 'A'.
      ls_paramo-proceso  = lo_values->process_purchase_rqf.
    WHEN OTHERS.
      ls_paramo-proceso  = lo_values->process_purchase.
  ENDCASE.

  ls_opt-fieldnm  = lo_values->so_ebeln.
  ls_opt1-sign    = 'I'.
  ls_opt1-option  = 'EQ'.
  ls_opt1-low     = im_ekko-ebeln.
  APPEND ls_opt1 TO lt_opt1.
  ls_opt-options  = lt_opt1.
  APPEND ls_opt TO lt_opt.
*  CLEAR r_bsart.
*  w_rbsart-sign   = 'I'.
*  w_rbsart-option = 'EQ'.

*  SELECT * FROM tvarvc INTO w_tvar
*    WHERE name = 'ZONDL_PO_TYPE'.
*    w_rbsart-low = w_tvar-low.
*    APPEND w_rbsart TO r_bsart.
*  ENDSELECT.

*  IF im_ekko-bsart IN r_bsart AND r_bsart IS NOT INITIAL.

    CALL FUNCTION 'ZONFM_ONE_CONNECT'
      IN BACKGROUND TASK DESTINATION 'NONE'
      EXPORTING
        i_query      = space
        i_parameters = ls_paramo
        i_options    = lt_opt[].
*  ENDIF.


endmethod.
ENDCLASS.
