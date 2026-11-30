* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include ZONIN_ONEC_CUSTOMIZING_TOP                        Module Pool      ZONPG_ONEC_CUSTOMIZING
*&
*&---------------------------------------------------------------------*
PROGRAM zonpg_onec_customizing.
type-pools zonec.

DATA: gv_code TYPE sy-ucomm.

DATA: gs_cust_dl TYPE zonta_cust_dl,
      gs_obj_dl  TYPE zonta_obj_dl.

CLASS cl_gui_cfw DEFINITION LOAD.

* global object references
*class lcl_grid_event_receiver definition deferred.

DATA: o_gener TYPE REF TO cl_query_datasource_generator,
      o_grid  TYPE REF TO cl_gui_alv_grid.
*      o_events type ref to lcl_grid_event_receiver.


DATA: g_custom_container TYPE REF TO cl_gui_custom_container,
      g_tree             TYPE REF TO cl_gui_list_tree.

DATA:
  gt_clogsg TYPE STANDARD TABLE OF aqclsg,
  gt_dbsa   TYPE STANDARD TABLE OF aqdbsa,
  gt_dbob  	TYPE STANDARD TABLE OF aqdbob,
  gt_dbos   TYPE STANDARD TABLE OF aqdbos,
  gt_dbif   TYPE STANDARD TABLE OF aqdbif,
  gt_dbsf   TYPE STANDARD TABLE OF aqdbsf,
  gt_dbsg   TYPE STANDARD TABLE OF aqdbsg,
  gt_dban   TYPE STANDARD TABLE OF aqdban,
  gt_dbjt   TYPE STANDARD TABLE OF aqdbjt,
  gt_dbjc   TYPE STANDARD TABLE OF aqdbjc,
  gt_dbzt   TYPE STANDARD TABLE OF aqdbzt,
  gt_dbzc   TYPE STANDARD TABLE OF aqdbzc,
  gt_dbzl   TYPE STANDARD TABLE OF aqdbzl,
  gt_dbdp   TYPE STANDARD TABLE OF aqdbdp,
  gt_dbpa   TYPE STANDARD TABLE OF aqdbpa,
  gt_dbwr   TYPE STANDARD TABLE OF aqdbwr,
  gt_dbar   TYPE STANDARD TABLE OF aqdbar,
  gt_dbft   TYPE STANDARD TABLE OF aqdbft,
  gt_sgtext TYPE STANDARD TABLE OF aqtxsg,
  gt_exdbfi TYPE aqq_t_exdbfi,
  gt_ttab   TYPE aqq_t_ttab.

DATA:
  gv_headsg LIKE  aqhdsg,
  gv_mode   TYPE  i,
  gv_maxsg  TYPE  aqs_tindx.


DATA picture TYPE REF TO cl_gui_picture.

CONSTANTS: cntl_true  TYPE i VALUE 1,
           cntl_false TYPE i VALUE 0.
DATA:h_picture       TYPE REF TO cl_gui_picture,
     h_pic_container TYPE REF TO cl_gui_custom_container.

DATA: graphic_url(255),
      graphic_refresh(1),
      g_result LIKE cntl_true.

DATA: BEGIN OF graphic_table OCCURS 0,
        line(255) TYPE x,
      END OF graphic_table.

DATA: graphic_size TYPE i.


DATA: g_stxbmaps TYPE stxbitmaps,
      l_bytecnt  TYPE i,
      l_content  TYPE  STANDARD TABLE OF bapiconten INITIAL SIZE 0.


DATA: l_graphic_xstr TYPE xstring,
      l_graphic_conv TYPE i,
      l_graphic_offs TYPE i.

CLASS           cl_gui_cfw DEFINITION LOAD.
tables: ZONTA_OBJ_DL.

DATA: gt_data_lake TYPE STANDARD TABLE OF zonta_data_lake.
