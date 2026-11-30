* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_WORKORDER_UPDATE definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces IF_EX_WORKORDER_UPDATE .
protected section.
private section.
ENDCLASS.



CLASS ZONCL_WORKORDER_UPDATE IMPLEMENTATION.


  method IF_EX_WORKORDER_UPDATE~ARCHIVE_OBJECTS.
    data: i type i.
  endmethod.


  method IF_EX_WORKORDER_UPDATE~AT_DELETION_FROM_DATABASE.
    data: i type i.
  endmethod.


  method IF_EX_WORKORDER_UPDATE~AT_RELEASE.

  endmethod.


  METHOD if_ex_workorder_update~at_save.
  ENDMETHOD.


  METHOD if_ex_workorder_update~before_update.
    TYPE-POOLS: zonec.
    DATA: ls_param      TYPE zonst_parameters,
          lv_aufnr      TYPE aufnr,
          lt_opt        TYPE zon_ttrsdsselopt,
          ls_opt        TYPE zon_strsdsselopt,
          lt_opt1       TYPE zon_trsdsselopt,
          ls_opt1       TYPE rsdsselopt,
          lv_alias      TYPE boolean,
          lv_queue_name TYPE trfcqin-qname,
          lo_values     TYPE REF TO zoncl_oneconnect_values,
          ls_header     LIKE LINE OF it_header.

    FIELD-SYMBOLS: <fs>       TYPE any,
                   <lv_value> TYPE any.

    READ TABLE it_header INTO ls_header INDEX 1.
    lv_aufnr = ls_header-aufnr.
    CREATE OBJECT lo_values.

    lv_alias = abap_false.

    DATA lv_aliast type zonta_dl_param-low.
    SELECT SINGLE low
      INTO lv_aliast
      FROM zonta_dl_param
      WHERE name = zoncl_oneconnect_values=>use_alias.
    IF sy-subrc = 0 AND lv_aliast = abap_true.
      lv_alias = abap_true.
    ENDIF.

    ls_param-p_objeto	= lo_values->object_prodorder.
    ls_param-p_alias  = lv_alias.
    ls_param-p_out    = 'T'.
    ls_param-p_log    = 'A'.
    ls_param-proceso = lo_values->process_prod_order.

    ls_opt-fieldnm  = lo_values->so_aufnr.
    ls_opt1-sign    = zonec_signi.
    ls_opt1-option  = zonec_optioneq.
    ls_opt1-low     = lv_aufnr.
    APPEND ls_opt1 TO lt_opt1.
    ls_opt-options  = lt_opt1.
    APPEND ls_opt TO lt_opt.



    CONCATENATE 'ZONDL_' lv_aufnr INTO lv_queue_name.
    CALL FUNCTION 'TRFC_SET_QIN_PROPERTIES'
      EXPORTING
        qin_name           = lv_queue_name
      EXCEPTIONS
        invalid_queue_name = 1
        OTHERS             = 2.

    CALL FUNCTION 'ZONFM_ONE_CONNECT'
      IN BACKGROUND TASK DESTINATION 'NONE'
      EXPORTING
        i_query      = space
        i_parameters = ls_param
        i_options    = lt_opt[].

  ENDMETHOD.


  method IF_EX_WORKORDER_UPDATE~CMTS_CHECK.
  endmethod.


  method IF_EX_WORKORDER_UPDATE~INITIALIZE.

  endmethod.


  method IF_EX_WORKORDER_UPDATE~IN_UPDATE.
  endmethod.


  method IF_EX_WORKORDER_UPDATE~NUMBER_SWITCH.
  endmethod.


  method IF_EX_WORKORDER_UPDATE~REORG_STATUS_ACTIVATE.
  endmethod.


  method IF_EX_WORKORDER_UPDATE~REORG_STATUS_ACT_CHECK.
  endmethod.


  method IF_EX_WORKORDER_UPDATE~REORG_STATUS_REVOKE.
  endmethod.
ENDCLASS.
