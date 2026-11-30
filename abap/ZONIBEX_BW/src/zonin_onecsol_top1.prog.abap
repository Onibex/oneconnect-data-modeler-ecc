* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZONIN_ONECSOL_TOP1
*&---------------------------------------------------------------------*

CONSTANTS:
co_change      TYPE string VALUE 'Change'.

TABLES:
  zonta_obj_oc,
  zonta_oc_variant.

DATA: BEGIN OF saveinfo OCCURS 20,
*        name        LIKE rvari-name,
*        numb        LIKE rvari-numb,
*        protected   LIKE rvari-protected,
        tabname    TYPE tabname,
        fieldtext  LIKE rsvar-fieldtext,
*        kind        LIKE rvari-kind,
        type       LIKE rvari-type,
        vtype      TYPE zonde_oc_rsvarsvar, "rvari-vtype,
        vname      LIKE rvari-vname,
        option     TYPE raldb_opti_f4,
        sign       TYPE raldb_sign,
        sapvar     TYPE zonde_oc_sapvar,
        val1       TYPE zonde_offset1,
        sign1      TYPE zonde_sign,
        val2       TYPE zonde_offset2,
        sign2      TYPE zonde_sign,
        created_by TYPE ernam,
        created_on TYPE vari_vdate,
        var_v_uuid TYPE zonta_oc_var_it-var_v_uuid,
      END OF saveinfo.

TYPES: BEGIN OF st_variant_alv .
         INCLUDE STRUCTURE saveinfo.
TYPES:   vopti LIKE rsoptiicon-icon.
TYPES:  vtext LIKE rsvava-vtext.
TYPES:   celltab TYPE lvc_t_styl.
TYPES: END OF st_variant_alv.

TYPES: BEGIN OF st_columns_alv,
         celltab   TYPE lvc_t_styl,
         positionf TYPE tabfdpos.
         INCLUDE STRUCTURE zonst_columns_alv.
TYPES END OF st_columns_alv.

TYPES: BEGIN OF st_varatt,
         celltab   TYPE lvc_t_styl,
         sign      TYPE raldb_sign,
         option    TYPE raldb_opti_f4,
         attribute TYPE zonde_descriptions,
         variable  TYPE zonde_oc_sapvar,
       END OF st_varatt.

*DATA  g_is_variant         TYPE abap_boolean.
DATA  g_is_variant         TYPE boolean.
DATA  gv_variant           TYPE variant.
DATA  gv_variant_old       TYPE variant.

DATA: gv_entity         TYPE zonta_obj_oc-business_proc,
      gv_domainv        TYPE zonta_obj_oc-domainv,
      gv_screenv        TYPE c,
      gv_option         TYPE string,
      gv_index_v        TYPE sy-tabix,
      gv_variantd_exist TYPE boolean,
      gv_variant_exist  TYPE boolean,
      gx_text           TYPE REF TO cx_root.



DATA:
  lo_container_variant TYPE REF TO cl_gui_custom_container,
  lo_alv_variant       TYPE REF TO cl_gui_alv_grid,
  lo_container_varatt  TYPE REF TO cl_gui_custom_container,
  lo_alv_varatt        TYPE REF TO cl_gui_alv_grid,
  gt_fcat_varatt       TYPE lvc_t_fcat,
  gt_variant           TYPE STANDARD TABLE OF zonta_oc_franges,
  gt_variantd          TYPE STANDARD TABLE OF zonta_oc_variant,
  gt_variant_alv       TYPE STANDARD TABLE OF st_variant_alv,
  gt_cond_tab          TYPE rsds_twhere,
  gt_field_ranges      TYPE rsds_trange,
  gt_fieldtab          TYPE STANDARD TABLE OF rsdsfields,
  gt_fcat_tables       TYPE lvc_t_fcat,
  gt_fcat_variant      TYPE lvc_t_fcat,
  gs_variant_alv       LIKE LINE OF gt_variant_alv,
  gs_alv_layout_t      TYPE lvc_s_layo,
  gs_cell_type_t       TYPE lvc_s_styl,
  gs_alv_layout_c      TYPE lvc_s_layo,
  gs_alv_layout_ca     TYPE lvc_s_layo,
  gs_exclude           TYPE ui_func,
  gt_exclude           TYPE ui_functions,
  gt_exclude_col       TYPE ui_functions,
  gt_celltab           TYPE lvc_t_styl,
  gt_celltab_all       TYPE lvc_t_styl,
  gt_columns_alv       TYPE TABLE OF st_columns_alv,
  gt_varatt            TYPE TABLE OF st_varatt,
  gs_varatt            TYPE st_varatt,
  gt_vardyn            TYPE STANDARD TABLE OF zonta_oc_vardyn,
  gt_oc_variants       TYPE STANDARD TABLE OF zonta_oc_variant,
  ls_vardyn            LIKE LINE OF gt_vardyn,
  gv_savev             TYPE boolean,
  gt_ranges_where      TYPE zontt_oc_rsparams_tt,
  gt_filters           TYPE STANDARD TABLE OF zonta_oc_filters WITH DEFAULT KEY,
  gt_where             TYPE rsds_twhere,
  ls_varivar           TYPE rsvarivar.



DATA: lt_vardyn TYPE STANDARD TABLE OF zonta_oc_vardyn.

TYPES: BEGIN OF ty_variants,
         type      TYPE char01,
         tablename TYPE tabname,
         fieldname TYPE fieldname,
         vardyn    LIKE lt_vardyn,
       END OF ty_variants.

TYPES: tt_variants TYPE STANDARD TABLE OF ty_variants.

DATA: gt_varivar TYPE zoncl_variants=>tt_rsvarivar.
DATA: gt_variants    TYPE tt_variants,
      gt_variant_pos TYPE STANDARD TABLE OF zonta_oc_var_it.

FIELD-SYMBOLS: <fs_varatt>   LIKE LINE OF gt_varatt,
               <fs_variants> TYPE ty_variants.
