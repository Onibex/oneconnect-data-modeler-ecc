* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONIN_ONEC_FILLT_F01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form fill_main_customizing
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM fill_main_customizing .
  DATA: lt_obj_dl TYPE STANDARD TABLE OF zonta_obj_dl.
  FIELD-SYMBOLS <fs_obj_dl> type zonta_obj_dl.

* fill Main table

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'BUS1001006'.
  <fs_obj_dl>-text = 'MATERIAL'.
  <fs_obj_dl>-type = 'D'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'BUS2012'.
  <fs_obj_dl>-text = 'COMPRAS'.
  <fs_obj_dl>-type = 'T'.


  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'BUS2096'.
  <fs_obj_dl>-text = 'SALES ORDER'.
  <fs_obj_dl>-type = 'T'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'BUS2105'.
  <fs_obj_dl>-text = 'PREQUISITION'.
  <fs_obj_dl>-type = 'T'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'BUS2144002'.
  <fs_obj_dl>-text = 'CLIENTE'.
  <fs_obj_dl>-type = 'D'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'INVOIC'.
  <fs_obj_dl>-text = 'SALES ORDER'.
  <fs_obj_dl>-type = 'T'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'LFA1'.
  <fs_obj_dl>-text = 'VENDOR'.
  <fs_obj_dl>-type = 'D'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'LIKP'.
  <fs_obj_dl>-text = 'SALES ORDER'.
  <fs_obj_dl>-type = 'T'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'LOIPRO'.
  <fs_obj_dl>-text = 'PROD ORDER'.
  <fs_obj_dl>-type = 'T'.

  APPEND INITIAL LINE TO lt_obj_dl ASSIGNING <fs_obj_dl>.
  <fs_obj_dl>-mandt = sy-mandt.
  <fs_obj_dl>-cdobjcl = 'WMIVID01'.
  <fs_obj_dl>-text = 'INVENTORY MGMT'.
  <fs_obj_dl>-type = 'T'.


  MODIFY zonta_obj_dl FROM TABLE lt_obj_dl.
  IF sy-subrc = 0.
    COMMIT WORK.
    write: / 'ZONTA_OBJ_DL successfully filled'(s01).
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form fill_business_proc_customizing
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM fill_business_proc_customizing .

  DATA: lt_data TYPE STANDARD TABLE OF zonta_data_lake.
  FIELD-SYMBOLS <fs_data> type zonta_data_lake.

* Materials
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MAKT'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MARA'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MARC'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MARD'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MARM'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MEAN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MKAL'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MLGN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MLGT'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MSTA'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MVER'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS1001006'.
  <fs_data>-tabname  = 'MVKE'.
  <fs_data>-priority = '02'.

* Customer
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNA1'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNB1'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNB5'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNVA'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNVD'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNVI'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNVK'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNVL'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNVP'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2144002'.
  <fs_data>-tabname  = 'KNVV'.
  <fs_data>-priority = '02'.

* Vendor
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'LFA1'.
  <fs_data>-tabname  = 'ADRC'.
  <fs_data>-priority = '05'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'LFA1'.
  <fs_data>-tabname  = 'LFA1'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'LFA1'.
  <fs_data>-tabname  = 'LFB1'.
  <fs_data>-priority = '02'.

*Inventory management
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'WMIVID01'.
  <fs_data>-tabname  = 'MKPF'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'WMIVID01'.
  <fs_data>-tabname  = 'MSEG'.
  <fs_data>-priority = '02'.

*Purchase requisition
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt     = sy-mandt.
  <fs_data>-cdobjcl   = 'BUS2105'.
  <fs_data>-tabname   = 'EBAN'.
  <fs_data>-fldname   = 'BANFN'.
  <fs_data>-priority  = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt     = sy-mandt.
  <fs_data>-cdobjcl   = 'BUS2105'.
  <fs_data>-tabname   = 'EBKN'.
  <fs_data>-fldname   = 'BANFN'.
  <fs_data>-priority  = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt     = sy-mandt.
  <fs_data>-cdobjcl   = 'BUS2105'.
  <fs_data>-tabname   = 'ADR2'.
  <fs_data>-fldname   = 'ADRNR'.
  <fs_data>-priority  = '05'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt     = sy-mandt.
  <fs_data>-cdobjcl   = 'BUS2105'.
  <fs_data>-tabname   = 'ADR6'.
  <fs_data>-fldname   = 'ADRNR'.
  <fs_data>-priority  = '05'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt     = sy-mandt.
  <fs_data>-cdobjcl   = 'BUS2105'.
  <fs_data>-tabname   = 'ADRC'.
  <fs_data>-fldname   = 'ADRNR'.
  <fs_data>-priority  = '05'.

* Purchase order
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2012'.
  <fs_data>-mestyp   = 'ZODL'.
  <fs_data>-tabname  = 'EKBE'.
  <fs_data>-fldname  = 'EBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2012'.
  <fs_data>-mestyp   = 'ZODL'.
  <fs_data>-tabname  = 'EKET'.
  <fs_data>-fldname  = 'EBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2012'.
  <fs_data>-mestyp   = 'ZODL'.
  <fs_data>-tabname  = 'EKKN'.
  <fs_data>-fldname  = 'EBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2012'.
  <fs_data>-mestyp   = 'ZODL'.
  <fs_data>-tabname  = 'EKKO'.
  <fs_data>-fldname  = 'EBELN'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2012'.
  <fs_data>-mestyp   = 'ZODL'.
  <fs_data>-tabname  = 'EKPO'.
  <fs_data>-fldname  = 'EBELN'.
  <fs_data>-priority = '02'.

* Sales order
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'ADR2'.
  <fs_data>-fldname  = 'ADRNR'.
  <fs_data>-priority = '05'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'ADR6'.
  <fs_data>-fldname  = 'ADRNR'.
  <fs_data>-priority = '05'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'ADRC'.
  <fs_data>-fldname  = 'ADRNR'.
  <fs_data>-priority = '05'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'KONV'.
  <fs_data>-fldname  = 'KNUMV'.
  <fs_data>-priority = '03'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'PRCD_ELEMENTS'.
  <fs_data>-fldname  = 'KNUMV'.
  <fs_data>-priority = '03'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'VBAK'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'VBAP'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'VBKD'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'VBPA'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'VBPA3'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'VBUK'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'VBUP'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'BUS2096'.
  <fs_data>-mestyp   = 'ZPDL'.
  <fs_data>-tabname  = 'ZVBAK'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '12'.

* Billing sales
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'INVOIC'.
  <fs_data>-mestyp   = 'ZFDL'.
  <fs_data>-tabname  = 'VBRK'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'INVOIC'.
  <fs_data>-mestyp   = 'ZFDL'.
  <fs_data>-tabname  = 'VBRP'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'INVOIC'.
  <fs_data>-mestyp   = 'ZFDL'.
  <fs_data>-tabname  = 'VBPA'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

* Delivery
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'LIKP'.
  <fs_data>-mestyp   = 'ZDDL'.
  <fs_data>-tabname  = 'LIKP'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'LIKP'.
  <fs_data>-mestyp   = 'ZDDL'.
  <fs_data>-tabname  = 'LIPS'.
  <fs_data>-fldname  = 'VBELN'.
  <fs_data>-priority = '02'.

* Production order
  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'LOIPRO'.
  <fs_data>-mestyp   = 'ZADL'.
  <fs_data>-tabname  = 'AFKO'.
  <fs_data>-fldname  = 'AUFNR'.
  <fs_data>-priority = '01'.

  APPEND INITIAL LINE TO lt_data ASSIGNING <fs_data>.
  <fs_data>-mandt    = sy-mandt.
  <fs_data>-cdobjcl  = 'LOIPRO'.
  <fs_data>-mestyp   = 'ZADL'.
  <fs_data>-tabname  = 'AFPO'.
  <fs_data>-fldname  = 'AUFNR'.
  <fs_data>-priority = '02'.

  MODIFY zonta_data_lake FROM TABLE lt_data.
  IF sy-subrc = 0.
    COMMIT WORK.
    write: / 'ZONTA_DATA_LAKE successfully filled'(s02).
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form fill_cust
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM fill_cust .

  DATA: lt_cust TYPE STANDARD TABLE OF zonta_cust_dl.
  FIELD-SYMBOLS <fs_cust> TYPE zonta_cust_dl.
  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'ANY'.
  <fs_cust>-cdobjcl        = ''.
  <fs_cust>-mestyp         = ''.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'CLIENTE'.
  <fs_cust>-cdobjcl        = 'BUS2144002'.
  <fs_cust>-mestyp         = ''.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'COMPRAS'.
  <fs_cust>-cdobjcl        = 'BUS2012'.
  <fs_cust>-mestyp         = 'ZODL'.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'COMPRAS'.
  <fs_cust>-cdobjcl        = 'BUS2012'.
  <fs_cust>-mestyp         = 'ZODL'.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'COMPRAS'.
  <fs_cust>-cdobjcl        = 'BUS2012'.
  <fs_cust>-mestyp         = 'ZODL'.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'INVENTORY'.
  <fs_cust>-cdobjcl        = 'WMIVID01'.
  <fs_cust>-mestyp         = ''.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'MATERIAL'.
  <fs_cust>-cdobjcl        = 'BUS1001006'.
  <fs_cust>-mestyp         = ''.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'PREQUISITION'.
  <fs_cust>-cdobjcl        = 'BUS2105'.
  <fs_cust>-mestyp         = ''.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'PROD ORDER'.
  <fs_cust>-cdobjcl        = 'LOIPRO'.
  <fs_cust>-mestyp         = 'ZADL'.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'SALES'.
  <fs_cust>-cdobjcl        = 'BUS2096'.
  <fs_cust>-mestyp         = 'ZPDL'.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'SALES'.
  <fs_cust>-cdobjcl        = 'INVOIC'.
  <fs_cust>-mestyp         = 'ZFDL'.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'SALES'.
  <fs_cust>-cdobjcl        = 'LIKP'.
  <fs_cust>-mestyp         = 'ZDDL'.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  APPEND INITIAL LINE TO lt_cust ASSIGNING <fs_cust>.
  <fs_cust>-mandt          = sy-mandt.
  <fs_cust>-proceso        = 'VENDOR'.
  <fs_cust>-cdobjcl        = 'LFA1'.
  <fs_cust>-mestyp         = ''.
  <fs_cust>-no_registros   = '100'.
  <fs_cust>-check_times    = '10'.
  <fs_cust>-wait_sec       = '1'.
  <fs_cust>-expiration_log = ''.

  MODIFY zonta_cust_dl FROM TABLE lt_cust.
  IF sy-subrc = 0.
    COMMIT WORK.
    write: / 'ZONTA_CUST_DL successfully filled'(s03).
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form fill_alias
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM fill_alias .

  DATA: lt_alias TYPE STANDARD TABLE OF zonta_dl_alias.
  FIELD-SYMBOLS <fs_alias> TYPE zonta_dl_alias.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'ADR2'.
  <fs_alias>-alias_name = 'TEL_NUMBERS'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'ADR6'.
  <fs_alias>-alias_name = 'EMAIL_ADDRESSES'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'ADRC'.
  <fs_alias>-alias_name = 'ADDRESSES'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'AFKO'.
  <fs_alias>-alias_name = 'PP_ORDER_HEADER'.


  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'EBAN'.
  <fs_alias>-alias_name = 'PURCHREQ'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'EBKN'.
  <fs_alias>-alias_name = 'PURCHREQ_ACCASS'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'EKBE'.
  <fs_alias>-alias_name = 'HIST_PURCH_DOC'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'EKET'.
  <fs_alias>-alias_name = 'SCHED_AGRMT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'EKKN'.
  <fs_alias>-alias_name = 'PURCHDOC_ACCASS'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'EKKO'.
  <fs_alias>-alias_name = 'PURCHDOC_HEADER'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'EKPO'.
  <fs_alias>-alias_name = 'PURCHDOC_ITEM'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNA1'.
  <fs_alias>-alias_name = 'CUSTOMER_DATA'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNB1'.
  <fs_alias>-alias_name = 'CUST_CC'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNB5'.
  <fs_alias>-alias_name = 'CUST_DUNNING'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNVA'.
  <fs_alias>-alias_name = 'CUST_UNLPOINT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNVD'.
  <fs_alias>-alias_name = 'CUST_REC_SALES'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNVI'.
  <fs_alias>-alias_name = 'CUST_TAX'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNVK'.
  <fs_alias>-alias_name = 'CUST_PARTNER'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNVL'.
  <fs_alias>-alias_name = 'CUST_LICENSES'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNVP'.
  <fs_alias>-alias_name = 'CUST_PARFUNC'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KNVV'.
  <fs_alias>-alias_name = 'CUST_SALES'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'KONV'.
  <fs_alias>-alias_name = 'PRICE_COND'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'LFA1'.
  <fs_alias>-alias_name = 'SUPPLIER_MASTER'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'LFB1'.
  <fs_alias>-alias_name = 'VENDOR_CC'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'LIKP'.
  <fs_alias>-alias_name = 'DELIVERY_HEADER'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'LIPS'.
  <fs_alias>-alias_name = 'DELIVERY_ITEM'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MAKT'.
  <fs_alias>-alias_name = 'MATERIAL_DESC'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MARA'.
  <fs_alias>-alias_name = 'MATERIAL_DATA'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MARC'.
  <fs_alias>-alias_name = 'PLANT_DATA_MAT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MARD'.
  <fs_alias>-alias_name = 'STORAGE_LOC_MAT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MARM'.
  <fs_alias>-alias_name = 'UNITS_MEAS_MAT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MEAN'.
  <fs_alias>-alias_name = 'EANS_MAT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MKAL'.
  <fs_alias>-alias_name = 'PROD_VERS_MAT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MKPF'.
  <fs_alias>-alias_name = 'MAT_DOC_HEADER'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MLGN'.
  <fs_alias>-alias_name = 'MAT_WAREHOUSE'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MLGT'.
  <fs_alias>-alias_name = 'MAT_STORAGE_TYP'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MSEG'.
  <fs_alias>-alias_name = 'MAT_DOC_ITEM'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MSTA'.
  <fs_alias>-alias_name = 'MAT_STATUS'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MVER'.
  <fs_alias>-alias_name = 'MAT_CONSUMPTION'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'MVKE'.
  <fs_alias>-alias_name = 'SALES_DATA_MAT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'PRCD_ELEMENTS'.
  <fs_alias>-alias_name = 'PRICING_ELEMENT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'T001W'.
  <fs_alias>-alias_name = 'PLANTS'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'T023T'.
  <fs_alias>-alias_name = 'MAT_GROUP_DESC'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'T171T'.
  <fs_alias>-alias_name = 'SALES_DIST_TXT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'TSPAT'.
  <fs_alias>-alias_name = 'SALES_DIV_TXT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'TVKBT'.
  <fs_alias>-alias_name = 'SALES_OFF_TXT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'TVKOT'.
  <fs_alias>-alias_name = 'SALES_ORG'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'TVTWT'.
  <fs_alias>-alias_name = 'DISTR_CHANN_TXT'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBAK'.
  <fs_alias>-alias_name = 'SALESDOC_HEADER'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBAP'.
  <fs_alias>-alias_name = 'SALESDOC_ITEM'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBKD'.
  <fs_alias>-alias_name = 'SALESDOC_BUSN'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBPA'.
  <fs_alias>-alias_name = 'SALESDOC_PART'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBPA3'.
  <fs_alias>-alias_name = 'TAX_NO_ONE_TCUS'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBRK'.
  <fs_alias>-alias_name = 'BILLING_HEADER'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBRP'.
  <fs_alias>-alias_name = 'BILLING_ITEM'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBUK'.
  <fs_alias>-alias_name = 'SALESDOC_HEADST'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'VBUP'.
  <fs_alias>-alias_name = 'SALESDOC_ITEMST'.

  APPEND INITIAL LINE TO lt_alias ASSIGNING <fs_alias>.
  <fs_alias>-tabname    = 'ZVBAK'.
  <fs_alias>-alias_name = 'ZVBAK_SPECIAL'.

  MODIFY zonta_dl_alias FROM TABLE lt_alias.
  IF sy-subrc = 0.
    COMMIT WORK.
    write: / 'ZONTA_DL_ALIAS successfully filled'(s04).
  ENDIF.
ENDFORM.
