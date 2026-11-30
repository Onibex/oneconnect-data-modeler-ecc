* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_SO_EXPORT_F01
*&---------------------------------------------------------------------*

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
        lv_deletion    TYPE  boolean.

  CLEAR v_out.
  IF p_string IS NOT INITIAL.
    v_out = c_s.
  ELSE.
    v_out = c_t.
  ENDIF.
  REFRESH lt_opt[].

  CREATE OBJECT lo_val.
  CLEAR lt_opt[].

  IF s_vbelnf IS INITIAL.
    PERFORM add_parameter USING lo_val->so_vbelnf s_vbeln2[] CHANGING lt_opt[].
  ELSE.
    PERFORM add_parameter USING lo_val->so_vbelnf s_vbelnf[] CHANGING lt_opt[].
  ENDIF.
  PERFORM add_parameter USING lo_val->so_erdat  s_erdat[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_badat  s_badat[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_kunnr  s_kunnrs[] CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_vkorg  s_vkorgs[] CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_bukrs  s_bukrss[] CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_vbeln  s_vbeln[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_auart  s_auart[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_fkart  s_fkart[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_vbelnd s_vbelnd[] CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_lfart  s_lfart[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_ebeln  s_ebeln[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_aedat  s_aedat[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_bsart  s_bsart[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_banfn  s_banfn[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_bsartp s_bsart[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_matnr  s_matnr[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_mtart  s_mtart[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_matkl  s_matkl[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_werks  s_werks[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_spras  s_spras[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_lgort  s_lgort[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_kunnr  s_kunnr[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_vkorg  s_vkorg[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_vtweg  s_vtweg[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_spart  s_spart[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_lifnr  s_lifnr[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_bukrs  s_bukrs[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_ekorg  s_ekorg[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_ktokk  s_ktokk[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_tknum  s_tknum[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_datep  s_datep[]  CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_bukrs  s_bukrsp[] CHANGING lt_opt[].
  PERFORM add_parameter USING lo_val->so_lifnr  s_lifnrp[] CHANGING lt_opt[].


****************************************************************************************************************
*&                                         ORGANIZATIONAL STRUCTURE                                           &*
****************************************************************************************************************

  IF  p_orgst  EQ abap_true.  "Organizational structure
    lv_proceso     = lo_val->process_org_structure.
    CASE abap_true.
      WHEN doc_ofi. "Financial Accounting and Controlling
        CASE abap_true.
          WHEN r_ocomp.  "Company codes
            lv_objeto_cust = lo_val->object_company_code.
            PERFORM add_parameter USING lo_val->so_bukrs  s_bukrs1[] CHANGING lt_opt[].
          WHEN r_occont. "Credit Control Area
            lv_objeto_cust = lo_val->object_control_area.
            PERFORM add_parameter USING lo_val->so_kkber  s_kkber[] CHANGING lt_opt[].
          WHEN r_obusi.  "Business Area
            lv_objeto_cust = lo_val->object_business_area.
            PERFORM add_parameter USING lo_val->so_gsber  s_gsber[] CHANGING lt_opt[].
          WHEN r_ofunc.  "Functional Area
            lv_objeto_cust = lo_val->object_functional_area.
            PERFORM add_parameter USING lo_val->so_fkber  s_fkber[] CHANGING lt_opt[].
          WHEN r_ocont.  "Controlling Area
            lv_objeto_cust = lo_val->object_controlling_area.
            PERFORM add_parameter USING lo_val->so_kokrs  s_kokrs1[] CHANGING lt_opt[].
          WHEN r_ooper.  "Operating Concern
            lv_objeto_cust = lo_val->object_operating_concern.
            PERFORM add_parameter USING lo_val->so_erkrs  s_erkrs[] CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_saprl  s_saprl[] CHANGING lt_opt[].
        ENDCASE.
      WHEN doc_olo. "Logicists - General
        CASE abap_true.
          WHEN r_oplan. "Plant
            lv_objeto_cust = lo_val->object_plant.
            PERFORM add_parameter USING lo_val->so_werks  s_werks1[] CHANGING lt_opt[].
          WHEN r_oloca. "Location
            lv_objeto_cust = lo_val->object_location.
            PERFORM add_parameter USING lo_val->so_werks  s_werks1[] CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_stand  s_stand[] CHANGING lt_opt[].
          WHEN r_odivi. "Division
            lv_objeto_cust = lo_val->object_division.
            PERFORM add_parameter USING lo_val->so_spart  s_spart1[] CHANGING lt_opt[].
        ENDCASE.
      WHEN doc_osd. "Sales and Distribution
        CASE abap_true.
          WHEN r_osalo.  "Sales Organization
            lv_objeto_cust = lo_val->object_sales_org.
            PERFORM add_parameter USING lo_val->so_vkorg  s_vkorg1[] CHANGING lt_opt[].
          WHEN r_odist.  "Distribution Channel
            lv_objeto_cust = lo_val->object_distr_channel.
            PERFORM add_parameter USING lo_val->so_vtweg  s_vtweg1[] CHANGING lt_opt[].
          WHEN r_osale.  "Sales office
            lv_objeto_cust = lo_val->object_sales_office.
            PERFORM add_parameter USING lo_val->so_vkbur  s_vkbur[] CHANGING lt_opt[].
          WHEN r_osalg.  "Sales group
            lv_objeto_cust = lo_val->object_sales_group.
            PERFORM add_parameter USING lo_val->so_vkgrp  s_vkgrp[] CHANGING lt_opt[].
        ENDCASE.
      WHEN doc_omm. "Materials Management
        CASE abap_true.
          WHEN r_ostor. "Storage location
            lv_objeto_cust = lo_val->object_storage_loc.
            PERFORM add_parameter USING lo_val->so_werks  s_werks1[] CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_lgort  s_lgort2[] CHANGING lt_opt[].
          WHEN r_opurc. "Purchasing organization
            lv_objeto_cust = lo_val->object_purch_org.
            PERFORM add_parameter USING lo_val->so_ekorg  s_ekorg2[] CHANGING lt_opt[].
        ENDCASE.
      WHEN doc_ole. "Logistics Execution
        CASE abap_true.
          WHEN r_oware. "Warehouse Number
            lv_objeto_cust = lo_val->object_warehouse.
            PERFORM add_parameter USING lo_val->so_lgnum  s_lgnum[] CHANGING lt_opt[].
          WHEN r_oship. "Shipping point
            lv_objeto_cust = lo_val->object_shipping_point.
            PERFORM add_parameter USING lo_val->so_vstel  s_vstel[] CHANGING lt_opt[].
          WHEN r_oload. "Loading Point
            lv_objeto_cust = lo_val->object_shipping_point.
            PERFORM add_parameter USING lo_val->so_vstel  s_vstel[] CHANGING lt_opt[].
            lv_objeto_cust = lo_val->object_loading_point.
            PERFORM add_parameter USING lo_val->so_lstel  s_lstel[] CHANGING lt_opt[].
          WHEN r_otppt. "Transportation Planning Point
            lv_objeto_cust = lo_val->object_planning_point.
            PERFORM add_parameter USING lo_val->so_tplst  s_tplst[] CHANGING lt_opt[].
        ENDCASE.
      WHEN doc_opm. "Plant Maintenance
        lv_objeto_cust = lo_val->object_planning_plant.
        PERFORM add_parameter USING lo_val->so_iwerk  s_iwerk[] CHANGING lt_opt[].
    ENDCASE.


  ELSE.
****************************************************************************************************************
*&                                             ORDER TO CASH                                                  &*
****************************************************************************************************************
    IF p_tran = abap_true AND p_ordec = abap_true AND doc_sd  EQ abap_true.       "Transactional data - sales flow
      lv_proceso     = lo_val->process_sales.
      CLEAR lv_objeto_cust.
    ELSEIF p_tran = abap_true AND p_ordec = abap_true AND doc_sd1  EQ abap_true.   "Transactional data - just sales
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales.
      PERFORM add_parameter USING lo_val->so_vbtyp gt_vbtyp_sales[]  CHANGING lt_opt[].
    ELSEIF p_tran = abap_true AND p_ordec = abap_true AND  doc_quo = abap_true.    "Transactional data - Quotations
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales.
      PERFORM add_parameter USING lo_val->so_vbtyp gt_vbtyp_quotation[]  CHANGING lt_opt[].
    ELSEIF p_tran = abap_true AND p_ordec = abap_true AND  doc_sco = abap_true.    "Transactional data - contracts
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales.
      PERFORM add_parameter USING lo_val->so_vbtyp gt_vbtyp_scontract[]  CHANGING lt_opt[].
    ELSEIF p_tran = abap_true AND p_ordec = abap_true AND  doc_cre = abap_true.    "Transactional data - Credit memo
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales.
      PERFORM add_parameter USING lo_val->so_vbtyp gt_vbtyp_creditm[]  CHANGING lt_opt[].
    ELSEIF p_tran = abap_true AND p_ordec = abap_true AND  doc_fac  EQ abap_true.  "Transactional data - just invoice
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales_invoice.
      lv_mestyp      = lo_val->c_kschl_f.
    ELSEIF p_tran = abap_true AND p_ordec = abap_true AND doc_del  EQ abap_true.  "Transactional data - just Delivery
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales_delivery.
      lv_mestyp      = lo_val->c_kschl_del.
      PERFORM add_parameter USING lo_val->so_lfart gt_lfart_outbound[]  CHANGING lt_opt[].
    ELSEIF p_tran = abap_true AND p_ordec = abap_true AND doc_tr  EQ abap_true.  "Transactional data - Shipment
      lv_proceso     = lo_val->process_shipment.
      CLEAR lv_objeto_cust.
****************************************************************************************************************
*&                                             PROCURE TO PAY                                                 &*
****************************************************************************************************************
    ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_mm  EQ abap_true.  "Transactional Data - MM purchase order
      lv_proceso     = lo_val->process_purchase.
      CLEAR lv_objeto_cust.
      PERFORM add_parameter USING lo_val->so_bstyp gt_bstyp_purchase[]  CHANGING lt_opt[].
    ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_pr  EQ abap_true.  "Transactional Data - MM purchase requisition
      lv_proceso     = lo_val->process_prequisition.
      CLEAR lv_objeto_cust.
    ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_inb  EQ abap_true . "Transactional Data - MM Inbound delivery
      lv_proceso     = lo_val->process_sales.
      lv_objeto_cust = lo_val->object_sales_delivery.
      lv_mestyp      = lo_val->c_kschl_d.
      PERFORM add_parameter USING lo_val->so_lfart gt_lfart_inbound[]  CHANGING lt_opt[].
      DELETE lt_opt WHERE fieldnm = lo_val->so_erdat.
      PERFORM add_parameter USING lo_val->so_erdat s_datep[]  CHANGING lt_opt[].
    ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_req EQ abap_true.  "Transactional Data - MM request for quotation
*      lv_proceso     = lo_val->process_purchase.
      lv_proceso     = lo_val->process_purchase_rqf.
      CLEAR lv_objeto_cust.
      PERFORM add_parameter USING lo_val->so_bstyp gt_bstyp_reqquot[]  CHANGING lt_opt[].
****************************************************************************************************************
*&                                          PLAN TO PRODUCE                                                   &*
****************************************************************************************************************
    ELSEIF  p_tran = abap_true AND p_pplan = abap_true.
      lv_proceso     = lo_val->process_prod_order.
      CLEAR lv_objeto_cust.
      PERFORM add_parameter USING lo_val->so_aufnr  s_aufnr[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_gltrp  s_gltrp[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_gstrp  s_gstrp[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_ftrms  s_ftrms[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_gltrs  s_gltrs[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_gstrs  s_gstrs[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_gstri  s_gstri[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_getri  s_getri[]  CHANGING lt_opt[].

****************************************************************************************************************
*&                                              FINANCE                                                       &*
****************************************************************************************************************
    ELSEIF  p_tran = abap_true AND p_finan  EQ abap_true.  "Transactional Data  - Finance
      PERFORM add_parameter USING lo_val->so_bukrs  s_bukrsf[] CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_kunnr  s_kunnrf[] CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_augdt  s_augdtf[] CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_gjahr  s_gjahrf[] CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_belnr  s_belnrf[] CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_budat  s_budatf[] CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_lifnr  s_lifnrf[] CHANGING lt_opt[].
      CASE abap_true.
        WHEN doc_cop OR doc_ccl.
          lv_proceso     = lo_val->process_acct_doc_customer.
          lv_objeto_cust = lo_val->object_acct_doc_customer.
        WHEN doc_sop OR doc_scl.
          lv_proceso     = lo_val->process_acct_doc_supplier.
          lv_objeto_cust = lo_val->object_acct_doc_supplier.
      ENDCASE.
      IF doc_cop = abap_true OR doc_sop = abap_true.
        PERFORM add_parameter USING lo_val->so_open  gt_open[] CHANGING lt_opt[].
      ENDIF.
****************************************************************************************************************
*&                                       INVENTORY MANAGEMENT                                                  &*
****************************************************************************************************************
    ELSEIF  p_tran = abap_true AND p_invm  EQ abap_true.  "Transactional Data  - Inventory management
      lv_proceso     = lo_val->process_invmgmt_ini.
      CLEAR lv_objeto_cust.
      PERFORM add_parameter USING lo_val->so_matni  s_matni[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_werki  s_werki[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_lgori  s_lgori[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_mtari  s_mtari[]  CHANGING lt_opt[].
      PERFORM add_parameter USING lo_val->so_matki  s_matki[]  CHANGING lt_opt[].

****************************************************************************************************************
*&                                          DIRECT QUERY                                                      &*
****************************************************************************************************************
    ELSEIF  doc_sp  EQ abap_true.  "Transactional Data  - Special data
      lv_proceso = lo_val->process_any.
      CLEAR lv_objeto_cust.

****************************************************************************************************************
*&                                          MASTER DATA                                                       &*
****************************************************************************************************************
    ELSEIF p_mast = abap_true.
      "Master data
*     Order to cash
      IF p_ordec = abap_true.
        CASE abap_true.
          WHEN r_matnr.    ls_par-p_objeto = lo_val->object_material.
          WHEN r_kunnr.    ls_par-p_objeto = lo_val->object_customer.
          WHEN r_pric.
            ls_par-p_objeto = lo_val->object_pricing.
            PERFORM add_parameter USING lo_val->so_knumh  s_knumh[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_kappl  s_kappl[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_kschl  s_kschl[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_tabn   s_tabn[]  CHANGING lt_opt[].
        ENDCASE.
*     Order to pay
      ELSEIF p_procp = abap_true.
        CASE abap_true.
          WHEN r_matnrv.  ls_par-p_objeto = lo_val->object_material.
          WHEN r_lifnr.   ls_par-p_objeto = lo_val->object_vendor.
        ENDCASE.
*     Plan to produce
      ELSEIF p_pplan   = abap_true.
        CASE abap_true.
          WHEN r_matnrp. ls_par-p_objeto = lo_val->object_material.
          WHEN r_bom.
            ls_par-p_objeto = lo_val->object_bom.
            PERFORM add_parameter USING lo_val->so_matnr  s_matnrb[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_werks  s_werksb[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_stlan  s_stlanb[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_stlnr  s_stlnrb[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_stlal  s_stlalb[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_andat  s_andatb[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_datuv  s_datuvb[]  CHANGING lt_opt[].
          WHEN r_rou.
            ls_par-p_objeto = lo_val->object_routings.
            PERFORM add_parameter USING lo_val->so_aufpl  s_aufpl[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_aplzl  s_aplzl[]  CHANGING lt_opt[].
          WHEN r_work.
            ls_par-p_objeto = lo_val->object_workc.
            PERFORM add_parameter USING lo_val->so_objty  s_objty[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_objid  s_objid[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_begda  s_begda[]  CHANGING lt_opt[].
        ENDCASE.
*     Finance
      ELSEIF p_finan = abap_true.
        CASE abap_true.
          WHEN r_accts.
            ls_par-p_objeto = lo_val->object_account.
            PERFORM add_parameter USING lo_val->so_ktopl  s_ktopla[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_bukrs  s_bukrsa[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_saknr  s_saknra[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_hbkid  s_hbkida[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_hktid  s_hktida[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_erdat  s_erdata[]  CHANGING lt_opt[].
          WHEN r_costc.
            ls_par-p_objeto = lo_val->object_costc.
            PERFORM add_parameter USING lo_val->so_kokrs  s_kokrsa[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_kostl  s_kostla[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_datbi  s_datbia[]  CHANGING lt_opt[].
          WHEN r_profc.
            ls_par-p_objeto = lo_val->object_profitc.
            PERFORM add_parameter USING lo_val->so_prctr  s_prctrc[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_datbi  s_datbic[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_kokrs  s_kokrsc[]  CHANGING lt_opt[].
            PERFORM add_parameter USING lo_val->so_datab  s_databc[]  CHANGING lt_opt[].
        ENDCASE.

*     Inventory Management
      ELSEIF p_invm = abap_true.
        ls_par-p_objeto = lo_val->object_material.
      ENDIF.

      CLEAR lv_proceso.
      lv_objeto_cust = ls_par-p_objeto.
    ENDIF.
  ENDIF.

  ls_par-doc_tr   = doc_tr.
  ls_par-p_alias  = p_alias.
  ls_par-proceso = lv_proceso.
  ls_par-cdobjcl = lv_objeto_cust.
  IF NOT lv_mestyp IS INITIAL.
    ls_par-p_objeto = lv_mestyp.
  ENDIF.

  IF p_loge = abap_true.
    lv_error = c_e.
  ELSEIF p_loga = abap_true.
    lv_error = c_a.
  ELSEIF p_logn = abap_true.
    lv_error = c_n.
  ENDIF.

  ls_par-p_out   = v_out.
  ls_par-p_table = p_table.
  ls_par-p_log   = lv_error.
  ls_par-p_dest  = p_dest.

  ls_par-p_kdoc = p_kdoc.
* Call main function to do the whole procedure
  CALL FUNCTION 'ZONFM_ONE_CONNECT'
    EXPORTING
      i_query      = p_query
      i_parameters = ls_par
      i_options    = lt_opt[].

  CLEAR lt_opt[].
  CLEAR ls_par.

ENDFORM.                    " GET_DATA

*&---------------------------------------------------------------------*
*&      Form  SELECTIONSCREEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM selectionscreen .

*  CONSTANTS: lc_kdoc_active TYPE string VALUE 'ACTIVATE_KDOC'.
  CONSTANTS: lc_kdoc_active TYPE string VALUE 'ACTIVA_KDOC'.
  DATA: lv_kdoc TYPE zonta_dl_param-low.

  if sy-langu = 'E'.
    comment1 = 'Strings'.
    comment2 = 'SAP Data Type'.
    comment3 = 'Field Name'.
    comment4 = 'Field Label'.
    comment5 = 'Table Format'.
    comment6 = 'KDOC Format'.
  elseif sy-langu = 'S'.
    comment1 = 'Texos'.
    comment2 = 'Tipo Dato SAP'.
    comment3 = 'Campo'.
    comment4 = 'Descripcion'.
    comment5 = 'Salida tabla'.
    comment6 = 'Salida KDOC '.
  ENDIF.
  SELECT SINGLE low
    INTO  lv_kdoc
    FROM  zonta_dl_param
    WHERE name = lc_kdoc_active.

  LOOP AT SCREEN.

    IF  screen-group1 = 'COM'  OR
        screen-group1 = 'DEL'  OR
        screen-group1 = 'FAC'  OR
        screen-group1 = 'MAK'  OR
        screen-group1 = 'MAM'  OR
        screen-group1 = 'MAS'  OR
        screen-group1 = 'MAV'  OR
        screen-group1 = 'MIN'  OR
        screen-group1 = 'MSL'  OR
        screen-group1 = 'MVV'  OR
        screen-group1 = 'POR'  OR
        screen-group1 = 'PP'   OR
        screen-group1 = 'PPO'  OR
        screen-group1 = 'PUR'  OR
        screen-group1 = 'SAL'  OR
        screen-group1 = 'SAS'  OR
        screen-group1 = 'TR'   OR
        screen-group1 = 'SPE'  OR
        screen-group1 = 'MPP'  OR
        screen-group1 = 'MAP'  OR
        screen-group1 = 'MAF'  OR
        screen-group1 = 'MBO'  OR
        screen-group1 = 'MRO'  OR
        screen-group1 = 'MWO'  OR
        screen-group1 = 'MPV'  OR
        screen-group1 = 'PSL'  OR
        screen-group1 = 'BKP'  OR
        screen-group1 = 'BKS'  OR
        screen-group1 = 'BKC'  OR
        screen-group1 = 'ACS'  OR
        screen-group1 = 'APC'  OR
        screen-group1 = 'ACT'  OR
        screen-group1 = 'CCS'  OR
        screen-group1 = 'PCS'  OR
        screen-group1 = 'FID'  OR
        screen-group1 = 'ORG'  OR
        screen-group1 = 'OFI'  OR
        screen-group1 = 'OLO'  OR
        screen-group1 = 'OSD'  OR
        screen-group1 = 'OMM'  OR
        screen-group1 = 'OLE'  OR
        screen-group1 = 'OPM'  OR
        screen-group1 = 'OAL'  OR
        screen-group1 = 'OFC'  OR
        screen-group1 = 'OFA'  OR
        screen-group1 = 'OFB'  OR
        screen-group1 = 'OFF'  OR
        screen-group1 = 'OFO'  OR
        screen-group1 = 'OFP'  OR
        screen-group1 = 'OLP'  OR
        screen-group1 = 'OLL'  OR
        screen-group1 = 'OLD'  OR
        screen-group1 = 'OSS'  OR
        screen-group1 = 'OSZ'  OR
        screen-group1 = 'OSO'  OR
        screen-group1 = 'OSG'  OR
        screen-group1 = 'OMS'  OR
        screen-group1 = 'OMP'  OR
        screen-group1 = 'OLW'  OR
        screen-group1 = 'OLS'  OR
        screen-group1 = 'OLT'  OR
        screen-group1 = 'OLR'  OR
        screen-group1 = 'OPM'  OR
        screen-group1 = 'OMW'  OR
        screen-group1 = 'OML'  OR
        screen-group1 = 'OME'  OR
        screen-group1 = 'OLW'  OR
        screen-group1 = 'OLV'  OR
        screen-group1 = 'OLX'  OR
        screen-group1 = 'OLT'  OR
        screen-group1 = 'OPZ'  OR
        screen-group1 = 'MPR'.

      screen-active = '0'.
    ELSEIF screen-group1 = 'ALL' OR screen-group1 = 'AL2'.
      screen-active = '1'.
    ENDIF.

****************************************************************************************************************
*&                                    ORGANIZATIONAL STRUCTURE                                                &*
****************************************************************************************************************
    IF  p_orgst  EQ abap_true.  "Organizational structure
      IF screen-group1 = 'ORG' OR screen-group1 = 'OAL'.
        screen-active = '1'.
      ELSEIF screen-group1 = 'AL2'.
        screen-active = '0'.
      ENDIF.
      CASE abap_true.
        WHEN doc_ofi. "Financial Accounting and Controlling
          IF screen-group1 = 'OFI'.
            screen-active = '1'.
          ENDIF.
          CASE abap_true.
            WHEN r_ocomp.    "Company Code
              IF screen-group1 = 'OFC'.
                screen-active = '1'.
              ENDIF.
            WHEN r_occont.   "Credit Control Area
              IF screen-group1 = 'OFA'.
                screen-active = '1'.
              ENDIF.
            WHEN r_obusi.    "Business Area
              IF screen-group1 = 'OFB'.
                screen-active = '1'.
              ENDIF.
            WHEN r_ofunc.    "Functional Area
              IF screen-group1 = 'OFF'.
                screen-active = '1'.
              ENDIF.
            WHEN r_ocont.    "Controlling Area
              IF screen-group1 = 'OFO'.
                screen-active = '1'.
              ENDIF.
            WHEN r_ooper.    "Operating Concern
              IF screen-group1 = 'OFP'.
                screen-active = '1'.
              ENDIF.
          ENDCASE.
        WHEN doc_olo. "Logicists - General
          IF screen-group1 = 'OLO'.
            screen-active = '1'.
          ENDIF.
          CASE abap_true.
            WHEN r_oplan.
              IF screen-group1 = 'OLP'.
                screen-active = '1'.
              ENDIF.
            WHEN r_oloca.
              IF screen-group1 = 'OLL'
              OR screen-group1 = 'OLP'.
                screen-active = '1'.
              ENDIF.
            WHEN r_odivi.
              IF screen-group1 = 'OLD'.
                screen-active = '1'.
              ENDIF.
          ENDCASE.

        WHEN doc_osd. "Sales and Distribution
          IF screen-group1 = 'OSD'.
            screen-active = '1'.
          ENDIF.
          CASE abap_true.
            WHEN r_osalo.  "Sales Organization
              IF screen-group1 = 'OSS'.
                screen-active = '1'.
              ENDIF.
            WHEN r_odist.  "Distribution Channel
              IF screen-group1 = 'OSZ'.
                screen-active = '1'.
              ENDIF.
            WHEN r_osale.  "Sales office
              IF screen-group1 = 'OSO'.
                screen-active = '1'.
              ENDIF.
            WHEN r_osalg.  "Sales group
              IF screen-group1 = 'OSG'.
                screen-active = '1'.
              ENDIF.
          ENDCASE.
        WHEN doc_omm. "Materials Management
          IF screen-group1 = 'OMM'.
            screen-active = '1'.
          ENDIF.
          CASE abap_true.
            WHEN r_ostor. "Storage location
              IF screen-group1 = 'OMW'
              OR screen-group1 = 'OLP'.
                screen-active = '1'.
              ENDIF.
            WHEN r_opurc. "Purchasing organization
              IF screen-group1 = 'OME'.
                screen-active = '1'.
              ENDIF.
          ENDCASE.
        WHEN doc_ole. "Logistics Execution
          IF screen-group1 = 'OLE'.
            screen-active = '1'.
          ENDIF.
          CASE abap_true.
            WHEN r_oware. "Warehouse Number
              IF screen-group1 = 'OLW'.
                screen-active = '1'.
              ENDIF.
            WHEN r_oship. "Shipping point
              IF screen-group1 = 'OLV'.
                screen-active = '1'.
              ENDIF.
            WHEN r_oload. "Loading Point
              IF screen-group1 = 'OLX'
              OR screen-group1 = 'OLV'.
                screen-active = '1'.
              ENDIF.
            WHEN r_otppt. "Transportation Planning Point
              IF screen-group1 = 'OLT'.
                screen-active = '1'.
              ENDIF.
          ENDCASE.

        WHEN doc_opm. "Plant Maintenance
          IF screen-group1 = 'OPM'.
            screen-active = '1'.
          ENDIF.
          IF r_oplan EQ abap_true.
            IF screen-group1 = 'OPZ'.
              screen-active = '1'.
            ENDIF.
          ENDIF.
      ENDCASE.

    ELSE.

****************************************************************************************************************
*&                                             ORDER TO CASH                                                  &*
****************************************************************************************************************
      IF p_tran = abap_true AND p_ordec = abap_true AND doc_sd  EQ abap_true.  "Transactional data - sales flow
        IF screen-group1 = 'FAC' OR screen-group1 = 'MSL' OR screen-group1 = 'SAL'.
          screen-active = '1'.
        ENDIF.
      ELSEIF p_tran = abap_true AND p_ordec = abap_true AND ( doc_sd1  EQ abap_true     OR  "Transactional data - just sales
             doc_quo = abap_true                                                        OR  "Transactional data - Quotations
             doc_cre = abap_true                                                        OR  "Transactional data - Credit memo
             doc_sco = abap_true                                                        ).  "Transactional data - Contracts
        IF screen-group1 = 'MSL' OR screen-group1 =  'SAL'.
          screen-active = '1'.
        ENDIF.
      ELSEIF p_tran = abap_true AND p_ordec = abap_true AND  doc_fac  EQ abap_true.  "Transactional data - just invoice
        IF screen-group1 = 'MSL' OR screen-group1 =  'FAC'.
          screen-active = '1'.
        ENDIF.
      ELSEIF p_tran = abap_true AND p_ordec = abap_true AND doc_del  EQ abap_true.  "Transactional data - just Delivery
        IF screen-group1 = 'MSL' OR screen-group1 =  'DEL'.
          screen-active = '1'.
        ENDIF.
      ELSEIF p_tran = abap_true AND p_ordec = abap_true AND doc_tr  EQ abap_true.  "Transactional data - Shipment
        IF screen-group1 = 'MSL' OR screen-group1 =  'TR'.
          screen-active = '1'.
        ENDIF.
****************************************************************************************************************
*&                                             PROCURE TO PAY                                                 &*
****************************************************************************************************************
      ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_mm  EQ abap_true.  "Transactional Data - MM purchase order
        IF screen-group1 = 'COM' OR screen-group1 = 'POR'.
          screen-active = '1'.
        ENDIF.
      ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_pr  EQ abap_true.  "Transactional Data - MM purchase requisition
        IF screen-group1 = 'COM' OR screen-group1 = 'PUR'.
          screen-active = '1'.
        ENDIF.
      ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_inb  EQ abap_true . "Transactional Data - MM Inbound delivery
        IF screen-group1 = 'COM' OR screen-group1 = 'DEL' OR screen-group1 = 'PSL'.
          screen-active = '1'.
        ENDIF.
      ELSEIF  p_tran = abap_true AND p_procp = abap_true AND doc_req EQ abap_true.  "Transactional Data - MM request for quotation
        IF screen-group1 = 'COM' OR screen-group1 = 'POR'.
          screen-active = '1'.
        ENDIF.
****************************************************************************************************************
*&                                          PLAN TO PRODUCE                                                   &*
****************************************************************************************************************
      ELSEIF  p_tran = abap_true AND p_pplan = abap_true.
        IF screen-group1 = 'PPO' OR screen-group1 = 'PP'.
          screen-active = '1'.
        ENDIF.

****************************************************************************************************************
*&                                              FINANCE                                                       &*
****************************************************************************************************************
      ELSEIF  p_tran = abap_true AND p_finan  EQ abap_true.  "Transactional Data  - Finance
        IF screen-group1 = 'BKP' OR screen-group1 = 'FID'.
          screen-active = '1'.
        ENDIF.
        IF doc_cop = abap_true OR doc_ccl = abap_true.
          IF screen-group1 = 'BKC'.
            screen-active = '1'.
          ENDIF.
        ELSEIF doc_sop = abap_true OR doc_scl = abap_true.
          IF screen-group1 = 'BKS'.
            screen-active = '1'.
          ENDIF.
        ENDIF.

****************************************************************************************************************
*&                                       INVENTORY MANAGEMENT                                                  &*
****************************************************************************************************************
      ELSEIF  p_tran = abap_true AND p_invm  EQ abap_true.  "Transactional Data  - Inventory management
        IF screen-group1 = 'MIN'.
          screen-active = '1'.
        ENDIF.


****************************************************************************************************************
*&                                          DIRECT QUERY                                                      &*
****************************************************************************************************************
      ELSEIF  doc_sp  EQ abap_true.  "Transactional Data  - Special data
        IF screen-group1 = 'SPE'.
          screen-active = '1'.
        ELSEIF screen-group1 = 'AL2'.
          screen-active = '0'.
        ENDIF.

****************************************************************************************************************
*&                                          MASTER DATA                                                       &*
****************************************************************************************************************
      ELSEIF p_mast = abap_true.                                         "Master data
*     Order to cash
        IF p_ordec = abap_true.
          IF screen-group1 = 'ALL' OR screen-group1 = 'MAS'.
            screen-active = '1'.
          ELSE.
            CASE abap_true.
              WHEN r_matnr.
                IF screen-group1 = 'MAM'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_kunnr.
                IF screen-group1 = 'MAK'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_pric.
                IF screen-group1 = 'MPR'.
                  screen-active = '1'.
                ENDIF.
            ENDCASE.
          ENDIF.
*     Order to pay
        ELSEIF p_procp = abap_true.
          IF screen-group1 = 'ALL' OR screen-group1 = 'MPV'.
            screen-active = '1'.
          ELSE.
            CASE abap_true.
              WHEN r_matnrv.
                IF screen-group1 = 'MAM'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_lifnr.
                IF screen-group1 = 'MAK'.
                  screen-active = '1'.
                ENDIF.
            ENDCASE.
          ENDIF.
*     Plan to produce
        ELSEIF p_pplan   = abap_true.
          IF screen-group1 = 'ALL' OR screen-group1 = 'MAP'.
            screen-active = '1'.
          ELSE.
            CASE abap_true.
              WHEN r_matnrp.
                IF screen-group1 = 'MAM'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_bom.
                IF screen-group1 = 'MBO'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_rou.
                IF screen-group1 = 'MRO'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_work.
                IF screen-group1 = 'MWO'.
                  screen-active = '1'.
                ENDIF.
            ENDCASE.
          ENDIF.
*     Finance
        ELSEIF p_finan = abap_true.
          IF screen-group1 = 'ALL' OR screen-group1 = 'MAF'.
            screen-active = '1'.
          ELSE.
            CASE abap_true.
              WHEN r_accts.
                IF screen-group1 = 'ACT'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_costc.
                IF screen-group1 = 'ACS'.
                  screen-active = '1'.
                ENDIF.
              WHEN r_profc.
                IF screen-group1 = 'APC'.
                  screen-active = '1'.
                ENDIF.
            ENDCASE.
          ENDIF.

*     Inventory Management
        ELSEIF p_invm = abap_true.
          IF screen-group1 = 'MAM'.
            screen-active = '1'.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.

    IF lv_kdoc = abap_false.
      IF screen-name = 'P_NTAB' OR screen-name = 'P_KDOC'.
        screen-active = '0'.
        comment5 = ''.
        comment6 = ''.
      ENDIF.
    ENDIF.

    IF screen-active = '0'.
      screen-invisible = '1'.
    ENDIF.

    MODIFY SCREEN.
  ENDLOOP.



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

  DATA: ls_tmp TYPE  zon_trsdsselopt,
        ls_opt TYPE  zon_strsdsselopt.

  FIELD-SYMBOLS: <fs_data> type any.
  IF NOT p_sopt IS INITIAL.
    ls_opt-fieldnm = p_parameter.
    data w_tmp like LINE OF ls_tmp.
    LOOP AT p_sopt assigning <fs_data>.
      MOVE-CORRESPONDING <fs_data> TO w_tmp.
      APPEND w_tmp TO ls_tmp.
    ENDLOOP.
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO p_topt[].
  ENDIF.


ENDFORM.

*&---------------------------------------------------------------------*
*& Form fill_globals
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM fill_globals .
  CONSTANTS: lc_i       TYPE c LENGTH 1 VALUE 'I',
             lc_e       TYPE c LENGTH 1 VALUE 'E',
             lc_x       TYPE c LENGTH 1 VALUE 'X',
             lc_eq      TYPE c LENGTH 2 VALUE 'EQ',
             lc_vbtypg  TYPE vbtyp      VALUE 'G',
             lc_vbtypb  TYPE vbtyp      VALUE 'B',
             lc_vbtypa  TYPE vbtyp      VALUE 'A',
             lc_bstypa  TYPE bstyp      VALUE 'A',
             lc_lfartel TYPE lfart      VALUE 'EL'.

  DATA: ls_temp TYPE rsdsselopt.

  CLEAR:  gt_vbtyp_scontract[],
          gt_vbtyp_quotation[],
          gt_vbtyp_sales[],
          gt_vbtyp_creditm[],
          gt_bstyp_reqquot[],
          gt_bstyp_purchase[],
          gt_lfart_inbound[],
          gt_lfart_outbound[],
          gt_open[].

* Sales Contract
  CLEAR ls_temp.
  ls_temp-sign    = lc_i.
  ls_temp-option  = lc_eq.
  ls_temp-low     = lc_vbtypg.
  APPEND ls_temp TO gt_vbtyp_scontract.
  ls_temp-sign    = lc_e.
  APPEND ls_temp TO gt_vbtyp_sales.

* Quotation
  CLEAR ls_temp.
  ls_temp-sign    = lc_i.
  ls_temp-option  = lc_eq.
  ls_temp-low     = lc_vbtypb.
  APPEND ls_temp TO gt_vbtyp_quotation.
  ls_temp-sign    = lc_e.
  APPEND ls_temp TO gt_vbtyp_sales.

* Credit memo
  CLEAR ls_temp.
  ls_temp-sign    = lc_i.
  ls_temp-option  = lc_eq.
  ls_temp-low     = lc_vbtypa.
  APPEND ls_temp TO gt_vbtyp_creditm.
  ls_temp-sign    = lc_e.
  APPEND ls_temp TO gt_vbtyp_sales.

* Credit memo
  CLEAR ls_temp.
  ls_temp-sign    = lc_i.
  ls_temp-option  = lc_eq.
  ls_temp-low     = lc_bstypa.
  APPEND ls_temp TO gt_bstyp_reqquot.
  ls_temp-sign    = lc_e.
  APPEND ls_temp TO gt_bstyp_purchase.

* Inbound/outbound delivery
  CLEAR ls_temp.
  ls_temp-sign    = lc_i.
  ls_temp-option  = lc_eq.
  ls_temp-low     = lc_lfartel.
  APPEND ls_temp TO gt_lfart_inbound.
  ls_temp-sign    = lc_e.
  APPEND ls_temp TO gt_lfart_outbound.

* open items
  CLEAR ls_temp.
  ls_temp-sign    = lc_i.
  ls_temp-option  = lc_eq.
  ls_temp-low     = lc_x.
  APPEND ls_temp TO gt_open.

ENDFORM.
