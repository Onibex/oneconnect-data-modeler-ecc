* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
FUNCTION-POOL ZONFG_DATA_LAKE            MESSAGE-ID SV.



* INCLUDE LZONFG_DATA_LAKED...               " Local class definition
  INCLUDE LSVIMDAT                                . "general data decl.
  INCLUDE LZONFG_DATA_LAKET00                     . "view rel. data dcl.

  TABLES:icon.
*  TABLES:icon.
*PROGRAM SHOWICON
CONSTANTS: c_lt(2)        TYPE c VALUE 'LT',
           c_gb           TYPE c VALUE '_',
           c_bv           TYPE c VALUE '|',
           c_cs           TYPE c VALUE '"',
           c_kschl_p      TYPE  kschl VALUE 'ZPDL',
           c_kschl_d      TYPE  kschl VALUE 'ZDDL',
           c_kschl_f      TYPE  kschl VALUE 'ZFDL',
           c_kschl_c      TYPE  kschl VALUE 'ZODL',
           c_kschl_pp     TYPE  kschl VALUE 'ZADL',  "Production
           c_kschl_r      TYPE  kschl VALUE 'ZRDL',
           c_material     TYPE  zonde_desc_object VALUE 'MATERIAL',
           c_cliente      TYPE  zonde_desc_object VALUE 'CLIENTE',
           c_cuentas      TYPE  zonde_desc_object VALUE 'CUENTAS',
           c_vendorr      TYPE  zonde_desc_object VALUE 'VENDOR',
           c_tkonv        TYPE  dd02l-tabname VALUE 'KONV',
           c_knumv(5)     TYPE  c VALUE 'KNUMV',
           c_tvbak        TYPE  dd02l-tabname VALUE 'VBAK',
           c_tvbap        TYPE  dd02l-tabname VALUE 'VBAP',
           c_url_kafka    TYPE  rvari_vnam  VALUE 'ZON_URL_KAFKA',
           c_msg_id       TYPE  t100-arbgb VALUE 'ZON_CL_DL',
           c_main(2)      TYPE  c VALUE '01',
           c_secondary(2) TYPE  c VALUE '02',
           c_pricing(2)   TYPE  c VALUE '03', "pricing
           c_customer(2)  TYPE  c VALUE '04', "customer
           c_address(2)   TYPE  c VALUE '05', "Address
           c_vendor(2)    TYPE  c VALUE '06', "Vendor
           c_flow(2)      TYPE  c VALUE '07', "Document flow
           c_special(2)   TYPE  c VALUE '12', "ZVBAK
           c_201(3)       TYPE  c VALUE '201',
           c_error        TYPE  string VALUE 'E',
           c_succ         TYPE  string VALUE 'S',
           c_warning      TYPE  string VALUE 'W',
           c_zon_cl_dl    TYPE  string VALUE 'ZON_CL_DL',
           c_a            TYPE  c      VALUE 'A',
           c_e            TYPE  c      VALUE 'E',
           c_n            TYPE  c      VALUE 'N',
           c_x            TYPE  c      VALUE 'X',
           c_i            TYPE  c      VALUE 'I',
           c_eq(2)        TYPE  c      VALUE 'EQ'.


TYPES:BEGIN OF ty_ifc,
        tabname TYPE tabname,
        table   TYPE lvc_t_fcat,
      END OF ty_ifc.

TYPES: BEGIN OF ty_components,
         tabname TYPE tabname,
         table   TYPE abap_component_tab,
       END OF ty_components.

TYPES: BEGIN OF ty_key,
         key TYPE zonde_key,
       END OF ty_key.

DATA:gt_data_lake      TYPE TABLE OF zonta_data_lake,
     gs_data_lake      TYPE  zonta_data_lake,
     gt_columns        TYPE TABLE OF zonta_dl_columns,
     gt_metadata       TYPE TABLE OF zonst_metadata,
     gt_metadata_alias TYPE TABLE OF zonst_metadata,
     gt_metadata_all   TYPE TABLE OF zonst_metadata,
     gt_metadata_alias_all   TYPE TABLE OF zonst_metadata,
     gt_data           TYPE TABLE OF zonst_metadata,
     gs_metadata       TYPE  zonst_metadata,
     gs_metadata_alias TYPE  zonst_metadata,
     gs_data           TYPE  zonst_metadata,
     gv_lines          TYPE  sy-tabix,
     gv_tabix          TYPE  sy-tabix,
     gt_vbak           TYPE TABLE OF vbak,
     gt_vbpa           TYPE TABLE OF vbpa,
     gt_likp           TYPE TABLE OF likp,
     gt_vbrk           TYPE TABLE OF vbrk,
     gt_mara           TYPE TABLE OF mara,
     gt_mkpf           TYPE TABLE OF mkpf,
*     gt_matdoc         TYPE TABLE OF matdoc,
     gt_vttk           TYPE TABLE OF vttk,
     gt_kna1           TYPE TABLE OF kna1,
     gt_ska1           TYPE TABLE OF ska1,
     gt_lfa1           TYPE TABLE OF lfa1,
     gt_ekko           TYPE TABLE OF ekko,
     gt_afko           TYPE TABLE OF afko,
     gt_eban           TYPE TABLE OF eban,
     gt_key            TYPE STANDARD TABLE OF ty_key,
     gs_key            TYPE ty_key,
     lo_http_client    TYPE REF TO if_http_client,
     gv_knumv          TYPE knumv,
     gv_error          TYPE boolean,
     gv_error_no_data  TYPE boolean,
     gv_change         TYPE boolean,
     gs_xfc            TYPE lvc_s_fcat,
     gt_ifc            TYPE lvc_t_fcat,
     gt_ifc_all        TYPE STANDARD TABLE OF ty_ifc,
     gt_return         TYPE bapiret2_t,
     gt_components_all TYPE STANDARD TABLE OF ty_components,
     gt_comp_alias_all TYPE STANDARD TABLE OF ty_components,
     gs_comp_alias_all TYPE ty_components,
     gs_components_all TYPE ty_components,
     gt_log_ext        TYPE zontt_log_ext.



DATA: gw_param    TYPE zonta_dl_param,
      gr_parvwf   TYPE RANGE OF parvw,
      gr_parvws   TYPE RANGE OF parvw,
      gw_parvw_r  LIKE LINE OF gr_parvwf,
      go_tdescr   TYPE REF TO cl_abap_tabledescr,
      gv_size     TYPE zonde_num30,
      gv_records  TYPE zonde_num30,
      gv_sizet    TYPE zonde_num30,
      gv_recordst TYPE zonde_num30.

TYPES:BEGIN OF ty_clause,
        line(72) TYPE c,
      END OF ty_clause.

*DATA: lo_log TYPE REF TO zoncl_data_lake_meta.
INCLUDE lzonfg_data_lakef01.

**FUNCTION-POOL zonfg_data_lake            MESSAGE-ID sv.
**
*** INCLUDE LZONFG_DATA_LAKED...               " Local class definition
**INCLUDE lsvimdat                                . "general data decl.
**INCLUDE lzonfg_data_laket00                     . "view rel. data dcl.
**
**
**
**TABLES:icon.
***  TABLES:icon.
***PROGRAM SHOWICON
**CONSTANTS: c_lt(2)        TYPE c VALUE 'LT',
**           c_gb           TYPE c VALUE '_',
**           c_bv           TYPE c VALUE '|',
**           c_cs           TYPE c VALUE '"',
**           c_kschl_p      TYPE  kschl VALUE 'ZPDL',
**           c_kschl_d      TYPE  kschl VALUE 'ZDDL',
**           c_kschl_f      TYPE  kschl VALUE 'ZFDL',
**           c_kschl_c      TYPE  kschl VALUE 'ZODL',
**           c_kschl_pp     TYPE  kschl VALUE 'ZADL',  "Production
**           c_kschl_r      TYPE  kschl VALUE 'ZRDL',
**           c_material     TYPE  zonde_desc_object VALUE 'MATERIAL',
**           c_cliente      TYPE  zonde_desc_object VALUE 'CLIENTE',
**           c_cuentas      TYPE  zonde_desc_object VALUE 'CUENTAS',
**           c_tkonv        TYPE dd02l-tabname VALUE 'KONV',
**           c_knumv(5)     TYPE c VALUE 'KNUMV',
**           c_tvbak        TYPE dd02l-tabname VALUE 'VBAK',
**           c_tvbap        TYPE dd02l-tabname VALUE 'VBAP',
**           c_url_kafka    TYPE rvari_vnam  VALUE 'ZON_URL_KAFKA',
**           c_msg_id       TYPE t100-arbgb VALUE 'ZON_CL_DL',
**           c_main(2)      TYPE c VALUE '01',
**           c_secondary(2) TYPE c VALUE '02',
**           c_pricing(2)   TYPE c VALUE '03', "pricing
**           c_customer(2)  TYPE c VALUE '04', "customer
**           c_address(2)   TYPE c VALUE '05', "Address
**           c_vendor(2)    TYPE c VALUE '06', "Vendor
**           c_flow(2)      TYPE c VALUE '07', "Document flow
**           c_201(3)       TYPE c VALUE '201',
**           c_error        TYPE string VALUE 'E',
**           c_succ         TYPE string VALUE 'S',
**           c_warning      TYPE string VALUE 'W',
**           c_zon_cl_dl    TYPE string VALUE 'ZON_CL_DL',
**           c_a            TYPE c      VALUE 'A',
**           c_e            TYPE c      VALUE 'E',
**           c_n            TYPE c      VALUE 'N',
**           c_x            TYPE c      VALUE 'X'.
**
**TYPES:BEGIN OF ty_ifc,
**        tabname TYPE tabname,
**        table   TYPE lvc_t_fcat,
**      END OF ty_ifc.
**
**TYPES: BEGIN OF ty_components,
**         tabname TYPE tabname,
**         table   TYPE abap_component_tab,
**       END OF ty_components.
**
**TYPES: BEGIN OF ty_key,
**         key TYPE zonde_key,
**       END OF ty_key.
**
**DATA:gt_data_lake      TYPE TABLE OF zonta_data_lake,
**     gs_data_lake      TYPE  zonta_data_lake,
**     gt_columns        TYPE TABLE OF zonta_dl_columns,
**     lt_columns        TYPE TABLE OF zonta_dl_columns,
**     gt_metadata       TYPE TABLE OF zonst_metadata,
**     gt_metadata_all   TYPE TABLE OF zonst_metadata,
**     gt_data           TYPE TABLE OF zonst_metadata,
**     gs_metadata       TYPE  zonst_metadata,
**     gs_data           TYPE  zonst_metadata,
**     gv_lines          TYPE  sy-tabix,
**     gv_tabix          TYPE  sy-tabix,
**     gt_vbak           TYPE TABLE OF vbak,
**     gs_vbak           TYPE vbak,
**     gt_vbpa           TYPE TABLE OF vbpa,
**     gt_likp           TYPE TABLE OF likp,
**     gt_vbrk           TYPE TABLE OF vbrk,
**     gt_mara           TYPE TABLE OF mara,
**     gt_kna1           TYPE TABLE OF kna1,
**     gt_ska1           TYPE TABLE OF ska1,
**     gt_ekko           TYPE TABLE OF ekko,
**     gt_afko           TYPE TABLE OF afko,
**     gt_eban           TYPE TABLE OF eban,
**     gt_key            TYPE STANDARD TABLE OF ty_key,
**     gs_key            TYPE ty_key,
**     lo_http_client    TYPE REF TO if_http_client,
**     gv_knumv          TYPE knumv,
**     gv_error          TYPE boolean,
**     gv_error_no_data  TYPE boolean,
**     gv_change         TYPE boolean,
**     gs_xfc            TYPE lvc_s_fcat,
**     gt_ifc            TYPE lvc_t_fcat,
**     gt_ifc_all        TYPE STANDARD TABLE OF ty_ifc,
**     gt_return         TYPE bapiret2_t,
**     gt_components_all TYPE STANDARD TABLE OF ty_components,
**     gs_components_all TYPE ty_components,
**     gt_log_ext        TYPE zontt_log_ext.
**
**
**
**DATA: gw_param   TYPE zonta_dl_param,
**      gr_parvwf  TYPE RANGE OF parvw,
**      gr_parvws  TYPE RANGE OF parvw,
**      gw_parvw_r LIKE LINE OF gr_parvwf,
**      go_tdescr  TYPE REF TO cl_abap_tabledescr.
**
**TYPES:BEGIN OF ty_clause,
**        line(72) TYPE c,
**      END OF ty_clause,
**      BEGIN OF lty_vbfa,
**        vbelv TYPE vbelv,
**        vbeln TYPE vbeln,
**     END OF lty_vbfa.
**data lt_delivery type TABLE OF lty_vbfa.
**data lt_delivery_tmp type TABLE OF lty_vbfa.
**data lt_delivery_tmp1 type TABLE OF lty_vbfa.
**data ls_delivery_tmp1 type lty_vbfa.
**data lt_invoice type TABLE OF lty_vbfa.
**data lt_inv_tmp type TABLE OF lty_vbfa.
**DATA: lo_log TYPE REF TO zoncl_data_lake_meta.
**INCLUDE lzonfg_data_lakef01.
