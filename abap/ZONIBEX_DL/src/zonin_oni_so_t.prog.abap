* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
****&---------------------------------------------------------------------*
****&  Include           ZONIN_ONI_SO_EXPORT_TOP
****&---------------------------------------------------------------------*
****&---------------------------------------------------------------------*
****&  Include           ZONIN_ONI_SO_EXPORT_TOP
****&---------------------------------------------------------------------*
***CONSTANTS:c_kschl_p   TYPE  kschl VALUE 'ZPDL',
***          c_kschl_d   TYPE  kschl VALUE 'ZDDL',
***          c_kschl_f   TYPE  kschl VALUE 'ZFDL',
***          c_url_kafka TYPE rvari_vnam  VALUE 'ZON_URL_KAFKA'.
***TABLES vbak.
***TYPES: BEGIN OF lty_input,
***         document TYPE vbeln,
***       END   OF lty_input,
***       BEGIN OF lty_doc,
***         document TYPE vbeln,
***         kunnr    TYPE kunnr,
***       END   OF lty_doc.
***
***DATA: i_input  TYPE STANDARD TABLE OF lty_input WITH HEADER LINE,
***      i_input2 TYPE STANDARD TABLE OF lty_input WITH HEADER LINE,
***      w_input  TYPE lty_input,
***      w_input1 TYPE lty_input,
***      w_input2 TYPE lty_input,
***      i_doc    TYPE TABLE OF lty_doc,
***      w_doc    TYPE lty_doc.
***
***DATA: smalllog       TYPE char1,
***      session        TYPE char1,  "create session
***      e_group(12),
***      e_group_opened,
***      e_user(12),
***      nodata         TYPE char1 VALUE '/',
***      e_keep         TYPE char1,
***      e_hdate        LIKE sy-datum,
***      ctumode        TYPE char1 VALUE 'N',
***      cupdate        TYPE ctu_update VALUE 'L'.
***
***DATA: fid       TYPE thead-tdid,
***      flang     TYPE thead-tdspras,
***      ffname    TYPE thead-tdname,
***      fobj      TYPE thead-tdobject,
***      it_flines TYPE STANDARD TABLE OF tline,
***      wa_flines TYPE tline,
***      text      TYPE tline-tdline.
***
***DATA: it_file   TYPE filetable,
***      wa_file   TYPE filetable WITH HEADER LINE,
***      f_name    TYPE rlgrap-filename,
***      rc        TYPE sy-subrc,
***      it_intern TYPE STANDARD TABLE OF zalsmex_tabline,
***      wa_intern TYPE zalsmex_tabline.
***
****       Batchinputdata of single transaction
***DATA:   bdcdata LIKE bdcdata    OCCURS 0 WITH HEADER LINE.
****       messages of call transaction
***DATA:   messtab LIKE bdcmsgcoll OCCURS 0 WITH HEADER LINE.
***
***DATA: lv_out          LIKE  rlgrap-filename.
***DATA: gv_objeto      TYPE  cdobjectcl,
***      gv_mestyp      TYPE kschl,
***      gt_data_lake   TYPE TABLE OF zonta_data_lake,
***      gs_data_lake   TYPE  zonta_data_lake,
***      gt_metadata    TYPE  zontt_metadata,
***      lo_http_client TYPE REF TO if_http_client,
***      gr_dl          TYPE  REF TO zoncl_data_lake_meta,
***      gv_json        TYPE string,
***      lv_response    TYPE string,
***      lv_string      TYPE string.
***
***CREATE OBJECT gr_dl .
