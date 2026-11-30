* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_ONECONNECT_PROCESS definition
  public
  final
  create public .

public section.
  type-pools ZONEC .

  interfaces IF_HTTP_EXTENSION .

  methods SEND_DELETED_DATA
    importing
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
      !I_DELETION type ZONTT_DELETION optional
    exporting
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30 .
  methods EXECUTE_ONECONNECT_PROCESS
    importing
      !I_CONF type ZONTA_CUST_DL optional
      !I_PAR type ZONST_PARAMETERS optional
      value(I_OPTIONS) type ZON_TTRSDSSELOPT optional
      !I_QUERY type STRING optional
    exporting
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30 .
  methods UPDATE_SLG1_LOG
    importing
      !IT_RET type BAPIRET2_T optional
      !IT_LOG_EXT type ZONTT_LOG_EXT optional
      !IS_LOG type BAL_S_LOG optional .
  methods SEND_INTERNAL_TABLE
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
      !I_TABLE type TABLE optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods PREPARE_AND_SEND_JSON
    importing
      !I_PARAMETERS type ZONST_PARAMETERS
      !I_CONF type ZONTA_CUST_DL .
  methods PREPARE_KDOC_JSON
    importing
      !I_PARAMETERS type ZONST_PARAMETERS
      !I_CONF type ZONTA_CUST_DL .
  methods KDOC_METADATA_JSON
    importing
      !I_PARAMETERS type ZONST_PARAMETERS
      !I_CONF type ZONTA_CUST_DL .
  methods SEND_KDOC_JSON_WITH_LOG
    importing
      !I_PARAMETERS type ZONST_PARAMETERS
      !I_CONF type ZONTA_CUST_DL
      !I_DEST type RFCDEST
      !I_ALIAS type BOOLEAN
    changing
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30 .
  methods SAVE_LOG
    importing
      value(I_CONF) type ZONTA_CUST_DL optional
      !I_LOG type CHAR1 optional
    changing
      value(E_RETURN) type BAPIRET2_T .
  methods ADD_EVENTID_DATA .
  methods ADD_DATA
    importing
      !IV_DATA type ZONST_METADATA optional .
  methods ADD_METADATA
    importing
      !IV_METADATA type ZONST_METADATA optional .
  methods ADD_JSON_DATA
    importing
      !IV_JSON_DATA type ref to ZONCL_JSON_DOCUMENT optional .
  methods ADD_EXTRADATA
    importing
      !IV_DATA_LAKE type ZONTA_DATA_LAKE optional
      !I_KEY type ZONEC_TT_KEY optional .
  methods ADD_JSON_DOC
    importing
      !IV_JSON_DOC type ref to ZONCL_JSON_DOCUMENT optional .
  methods SET_DELETION_FLAG
    importing
      !IV_DELETION type BOOLEAN .
  methods GET_SIZE
    exporting
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30 .
  methods GET_RETURN
    returning
      value(E_RETURN) type BAPIRET2_T .
protected section.
private section.

  data GS_DATA_LAKE type ZONTA_DATA_LAKE .
  data GT_DATA_LAKE type ZONTA_TT_DATA_LAKE .
  data GT_COLUMNS type ZONTA_TT_DL_COLUMNS .
  data GT_METADATA type ZONTT_METADATA .
  data GT_METADATA_ALIAS type ZONTT_METADATA .
  data GT_METADATA_ALL type ZONTT_METADATA .
  data GT_METADATA_ALIAS_ALL type ZONTT_METADATA .
  data GT_DATA type ZONTT_METADATA .
  data GS_METADATA type ZONST_METADATA .
  data GS_METADATA_ALIAS type ZONST_METADATA .
  data GT_BKPF type ZONTT_BKPF .
  data GS_DATA type ZONST_METADATA .
  data GV_LINES type SY-TABIX .
  data GV_TABIX type SY-TABIX .
  data GT_FPLA type ZONTT_FPLA .
  data GT_VBAK type ZONTT_VBAK .
  data GT_VBPA type ZONTT_VBPA .
  data GT_LIKP type ZONTT_LIKP .
  data GT_VBRK type ZONTT_VBRK .
  data GT_MARA type ZONTT_MARA .
  data GT_EKKO type ZONTT_EKKO .
  data GT_EKPO type ZONTT_EKPO .
  data GT_AFKO type ZONTT_AFKO .
  data GT_EBAN type ZONTT_EBAN .
  data GT_MKPF type ZONTT_MKPF .
  data GT_VTTK type ZONTT_VTTK .
  data GT_KNA1 type ZONTT_KNA1 .
  data GT_LFA1 type ZONTT_LFA1 .
  data GT_SKA1 type ZONTT_SKA1 .
  data GT_MARD type ZONTT_MARD .
  data GT_MSEG type ZONTT_MSEG .
  data GT_CSKS type ZONTT_CSKS .
  data GT_CEPC type ZONTT_CEPC .
  data GT_STPO type ZONTT_STPO .
  data GT_AFVV type ZONTT_AFVV .
  data GT_CRHD type ZONTT_CRHD .
  data GT_BSID type ZONTT_BSID .
  data GT_BSIK type ZONTT_BSIK .
  data GT_BSAD type ZONTT_BSAD .
  data GT_BSAK type ZONTT_BSAK .
  data GT_KONP type ZONTT_KONP .
  data GT_KONH type ZONTT_KONH .
  data GT_KEY type ZONEC_TT_KEY .
  data GS_KEY type ZONEC_TY_KEY .
  data GV_KNUMV type KNUMV .
  data GV_ERROR type BOOLEAN .
  data GV_ERROR_NO_DATA type BOOLEAN .
  data GV_CHANGE type BOOLEAN .
  data GS_XFC type LVC_S_FCAT .
  data GT_IFC type LVC_T_FCAT .
  data GT_IFC_ALL type ZONEC_TT_IFC .
  data GT_RETURN type BAPIRET2_T .
  data GT_COMPONENTS_ALL type ZONEC_TT_COMPONENTS .
  data GT_COMP_ALIAS_ALL type ZONEC_TT_COMPONENTS .
  data GS_COMP_ALIAS_ALL type ZONEC_TY_COMPONENTS .
  data GS_COMPONENTS_ALL type ZONEC_TY_COMPONENTS .
  data GT_LOG_EXT type ZONTT_LOG_EXT .
  data GW_PARAM type ZONTA_DL_PARAM .
  data GV_SIZE type ZONDE_NUM30 .
  data GV_RECORDS type ZONDE_NUM30 .
  data GV_SIZET type ZONDE_NUM30 .
  data GV_RECORDST type ZONDE_NUM30 .
  data GO_TDESCR type ref to CL_ABAP_TABLEDESCR .
  data GO_VALUES type ref to ZONCL_ONECONNECT_VALUES .
  data GV_QUERY type STRING .
  data GV_QUERY1 type STRING .
  data JSON_DATA type ref to ZONCL_JSON_DOCUMENT .
  data JSON_DOC type ref to ZONCL_JSON_DOCUMENT .
  data GO_DYN_SQL type ref to CX_SY_DYNAMIC_OSQL_SEMANTICS .
  data GV_DELETION type BOOLEAN .
  data GV_EVENTID_ACTIVE type BOOLEAN .
  data GS_EVENTID_DATA type ZONST_EVENTID_DATA .
  data GT_EVENTID_DATA type ZONTT_EVENTID_DATA .
  data GT_EVENTID_DATA_MAIN type ZONTT_EVENTID_DATA .
  data GT_EVENTID_DATA_GLOBAL type ZONTT_EVENTID_DATA .
  data GV_JSON type STRING .
  data GV_JSON_WHOLE type STRING .
  data GV_JSON_METADATA type STRING .
  data GV_JSON_DATA type STRING .
  data GV_JSON_VARIABLE type STRING .

  methods MOVE_CORRESPONDING_OPTIONS
    importing
      !I_OPT type ZON_TRSDSSELOPT
    exporting
      value(E_TARGET) type ZON_TRSDSSELOPT .
  methods GET_FIELDS_CLAUSE
    importing
      !I_TABLE type DD02L-TABNAME
    changing
      !E_FIELDS type STRING .
  methods GET_METADATA_COLUMNS
    importing
      !I_ALIAS type BOOLEAN
    changing
      !I_OUT type CHAR1 .
  methods RFC_READ_TABLE_COLUMNS
    importing
      !I_ALIAS type BOOLEAN
    changing
      !I_OUT type CHAR1 .
  methods SEND_JSON_WITH_LOG
    importing
      !I_CONF type ZONTA_CUST_DL
      !I_DEST type RFCDEST
      !I_ALIAS type BOOLEAN
    changing
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30 .
  methods CLEAR_GLOBAL .
  methods SEND_SALES
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_DELIVERY
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_DELIVERY_SALES
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_ANY
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_INVOICE
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_PURCHASE_RQF
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_PURCHASE
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_CUSTOMER
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_VENDOR
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_MATERIAL
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_PREQUISITION
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_PRODUCTION
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_SHIPMENT
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_INVENTORY_INI
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_INVENTORY
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_ACCT_DOC_AUTOMATIC
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_COST_CENTER
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_PROFIT_CENTER
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_ACCOUNT
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_BILL_OF_MATERIALS
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_ROUTINGS
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_WORK_CENTER
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_ACCT_DOC_CUSTOMER
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_ACCT_DOC_SUPPLIER
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_ORG_STRUCTURE
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_MATERIAL_KDOC
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_CUSTOMER_KDOC
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods COPY_1_OF_SEND_MATERIAL_KDOC
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_HCM_TABLES
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      value(I_CONF) type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
  methods SEND_PRICING
    importing
      !I_OPTIONS type ZON_TTRSDSSELOPT optional
      value(I_PARAMETERS) type ZONST_PARAMETERS optional
      !I_CONF type ZONTA_CUST_DL optional
    exporting
      value(E_SIZE) type ZONDE_NUM30
      value(E_RECORDS) type ZONDE_NUM30 .
ENDCLASS.



CLASS ZONCL_ONECONNECT_PROCESS IMPLEMENTATION.


  METHOD add_data.
    gs_data = iv_data.
  ENDMETHOD.


  METHOD add_eventid_data.
    DATA: ls_eventid LIKE LINE OF gt_eventid_data_main.
    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = gs_eventid_data-main_key_val BINARY SEARCH.
    IF sy-subrc = 0.
      gs_eventid_data-timestamp = ls_eventid-timestamp.
      APPEND gs_eventid_data TO gt_eventid_data.
    ENDIF.
  ENDMETHOD.


  METHOD add_extradata.
    gt_key = i_key[].
    gs_data_lake = iv_data_lake.
  ENDMETHOD.


  METHOD add_json_data.
    CREATE OBJECT json_data.
    json_data = iv_json_data.
  ENDMETHOD.


  method ADD_JSON_DOC.
    create object json_doc.
    json_doc = iv_json_doc.
  endmethod.


  METHOD add_metadata.
    gs_metadata = iv_metadata.
  ENDMETHOD.


  METHOD clear_global.
    CLEAR:
       gs_data_lake,
       gt_data_lake[],
       gt_columns[],
       gt_metadata[],
       gt_metadata_alias[],
       gt_metadata_all[],
       gt_metadata_alias_all[],
       gt_data[],
       gs_metadata,
       gs_metadata_alias,
       gs_data,
       gv_lines,
       gv_tabix,
       gt_vbak[],
       gt_vbpa[],
       gt_likp[],
       gt_vbrk[],
       gt_mara[],
       gt_afko[],
       gt_eban[],
       gt_ekko[],
       gt_ekpo[],
       gt_mkpf[],
       gt_vttk[],
       gt_mseg[],
       gt_kna1[],
       gt_ska1[],
       gt_crhd[],
       gt_key[],
       gt_csks[],
       gt_cepc[],
       gt_stpo[],
       gt_afvv[],
       gt_bsid[],
       gt_bsik[],
       gt_bsad[],
       gt_bsak[],
       gt_konh[],
       gs_key,
       gv_knumv,
       gv_error,
       gv_error_no_data,
       gv_change,
       gs_xfc,
       gt_ifc[],
       gt_ifc_all[],
       gt_return[],
       gt_components_all[],
       gt_comp_alias_all[],
       gs_comp_alias_all,
       gs_components_all,
       gt_eventid_data[],
       gt_eventid_data_main[],
       gt_eventid_data_global[],
       gt_log_ext[],
       gw_param,
       gv_size,
       gv_records,
       gv_sizet,
       gv_recordst,
       go_tdescr,
       go_values,
       gv_query,
       json_data,
       json_doc.
  ENDMETHOD.


  METHOD COPY_1_OF_SEND_MATERIAL_KDOC.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lr_itabt      TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lv_tab2       TYPE dd02l-tabname,
      lv_jsont      TYPE string,
      lt_mara_all   TYPE STANDARD TABLE OF mara,
      lt_alias      TYPE STANDARD TABLE OF zonta_dl_alias,
      ls_mara       TYPE mara,
      ls_alias      TYPE zonta_dl_alias,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string,
      lv_ind        TYPE sy-index.

    DATA: rl_matnr TYPE RANGE OF matnr.
    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA:          lv_exist TYPE boolean.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.



    DATA: lv_len      TYPE i,
          lv_segmentt TYPE string,
          lv_segment  TYPE string.

    FIELD-SYMBOLS:
           <fs_kdoc>  TYPE zonst_kdoc_base.

    DATA: ls_child TYPE zonta_kdoc_cust,
          lt_child TYPE STANDARD TABLE OF zonta_kdoc_cust,
          lt_kdoc  TYPE zontt_kdoc_base,
          lt_metak TYPE zontt_kdoc_base,
          ls_kdoc  TYPE zonst_kdoc_base,
          ls_metak TYPE zonst_kdoc_base.


    FIELD-SYMBOLS: <fs_child> TYPE zonta_kdoc_cust.
    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_matnr TYPE  zon_trsdsselopt,
          lt_werks TYPE  zon_trsdsselopt,
          lt_lgort TYPE  zon_trsdsselopt,
          lt_mtart TYPE  zon_trsdsselopt,
          lt_matkl TYPE  zon_trsdsselopt,
          lt_spras TYPE  zon_trsdsselopt.

*    DATA r_objek   TYPE RANGE OF cuobn.
*    DATA ls_objek  LIKE LINE OF r_objek.
*    DATA lt_inob   TYPE TABLE OF inob.
*    DATA lt_ausp   TYPE TABLE OF ausp.
*    DATA lt_cabn   TYPE TABLE OF cabn.
*    DATA lt_kssk   TYPE TABLE OF kssk.
*    DATA lt_klah   TYPE TABLE OF klah.
*    DATA lv_cuobj  TYPE char90.
*    DATA ls_ausp   TYPE ausp.

    DATA lv_skip   TYPE boolean.
    DATA ls_inob   TYPE inob.
    DATA lv_index  TYPE i.
    DATA lv_total_lines TYPE i.

    DATA: lv_counter TYPE i.
    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lt_tabt>   TYPE table,
      <lt_send>   TYPE table,
      <ls_tab>    TYPE any,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld,
      <fs_struct> TYPE any,
      <lv_value>  TYPE any,
      <ls_send>   TYPE any.


    TYPES: BEGIN OF ty_mard,
             matnr TYPE mard-matnr,
           END OF ty_mard.

    DATA: lt_mard TYPE TABLE OF ty_mard.
    DATA: ls_mard TYPE ty_mard.

    lv_max = i_conf-no_registros.
    lv_where = ' = gt_mara-matnr '.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.


    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.

      SORT gt_columns BY tabname fldname.

      SELECT *
        INTO TABLE lt_alias
        FROM zonta_dl_alias
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
    ENDIF.

    DATA: lv_keep TYPE boolean.

*****************+READ KDOC structure
    DATA: lt_idoc     TYPE STANDARD TABLE OF zonta_kdoc_cust,
          lt_idoc_all TYPE STANDARD TABLE OF zonta_kdoc_cust,
          ls_idoc     TYPE zonta_kdoc_cust.

    SELECT *
      INTO TABLE lt_idoc
      FROM zonta_kdoc_cust
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.
    SORT lt_idoc BY klevel.

    SELECT *
      INTO TABLE gt_data_lake
      FROM zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl.                       "'BUS1001'.
    SORT gt_data_lake BY priority.

    DATA: ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.


    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_matnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matnr[] ).
        WHEN go_values->so_werks.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
        WHEN go_values->so_lgort.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lgort[] ).
        WHEN go_values->so_mtart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_mtart[] ).
        WHEN go_values->so_matkl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matkl[] ).
        WHEN go_values->so_spras.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spras[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.

      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_mara[].
      IF NOT lt_lgort[] IS INITIAL OR NOT lt_werks[] IS INITIAL .

        SELECT matnr
        INTO TABLE lt_mard
        FROM mard
          WHERE matnr IN lt_matnr
          AND lgort IN lt_lgort[]
          AND werks IN lt_werks[]
          .
        IF sy-subrc = 0.
          SELECT *
            INTO TABLE gt_mara
            FROM mara
            FOR ALL ENTRIES IN lt_mard
            WHERE matnr = lt_mard-matnr
            AND mtart IN lt_mtart[]
            AND matkl IN lt_matkl[]
            .                                      "#EC CI_NO_TRANSFORM
        ENDIF.
      ELSE.
        SELECT *  FROM mara
          INTO TABLE gt_mara
          WHERE matnr IN lt_matnr
          AND mtart IN lt_mtart[]
          AND matkl IN lt_matkl[].
      ENDIF.
      IF lines( gt_mara ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.


* Build Metadata for all needed tables.
    SORT lt_alias BY tabname.
    LOOP AT gt_data_lake INTO gs_data_lake.
      lv_tab = gs_data_lake-tabname.
      me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
      me->prepare_kdoc_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
      REPLACE   '{ "itab"' IN  gv_json WITH space.
*      REPLACE  ' : ["table"' IN gv_json WITH '{"table"'.
      REPLACE ': [{"table"' IN gv_json WITH  '{"table"'.
      REPLACE   ',"" : []}] ' IN  gv_json WITH space.
      APPEND INITIAL LINE TO lt_kdoc ASSIGNING <fs_kdoc>.
      READ TABLE lt_alias INTO ls_alias WITH KEY tabname = gs_data_lake-tabname BINARY SEARCH.
      IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
        <fs_kdoc>-alias        = ls_alias-alias_name.
      ENDIF.
      <fs_kdoc>-tabname        = gs_data_lake-tabname.
      <fs_kdoc>-json_metadata  = gv_json.
    ENDLOOP.

* Create JSON with Metatada info
    CLEAR gv_json_metadata.
    gv_json_metadata = '{"MATERIAL_KDOC": [{ "metadata": ['.
    CLEAR lv_index.
    lt_idoc_all[] = lt_idoc[].
    SORT lt_kdoc BY tabname.
    lv_exist = abap_false.
    LOOP AT lt_idoc INTO ls_idoc.
      CLEAR ls_kdoc.
      READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
      IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
        lv_tab = ls_alias-alias_name.
      ELSE.
        lv_tab = ls_idoc-tabname.
      ENDIF.

      IF ls_idoc-klevel = 1.
        READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
        IF sy-subrc = 0.
          gv_json = ls_kdoc-json_metadata.
        ELSE.
          CONCATENATE '{ "table" :"' lv_tab '", "itab" : [] }' INTO gv_json.
        ENDIF.
        CONCATENATE gv_json_metadata '{ "' lv_tab '": [' INTO gv_json_metadata.
        CONCATENATE gv_json_metadata gv_json ',' INTO gv_json_metadata.

      ELSE.
        lv_index = 0.
        LOOP AT lt_idoc INTO ls_child WHERE parent_tabname = ls_idoc-tabname.
          lv_index = lv_index + 1.
          IF lv_index = 1.
            APPEND INITIAL LINE TO lt_child ASSIGNING <fs_child>.
            MOVE-CORRESPONDING ls_idoc TO <fs_child>.
          ENDIF.
          APPEND INITIAL LINE TO lt_child ASSIGNING <fs_child>.
          MOVE-CORRESPONDING ls_child TO <fs_child>.
          lv_exist = abap_true.
        ENDLOOP.
        IF lv_exist = abap_false.  "No child
          READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
          IF sy-subrc = 0.
            gv_json = ls_kdoc-json_metadata.
          ELSE.
            CONCATENATE '{ "table" :"' lv_tab '", "itab" : [] }' INTO gv_json.
          ENDIF.
          CONCATENATE gv_json_metadata gv_json ',' INTO gv_json_metadata.
        ELSE.  "child node
          lv_exist = abap_false.
*          READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
*          IF sy-subrc = 0.
          CONCATENATE gv_json_metadata '{"' lv_tab '": [' INTO gv_json_metadata.
*          ELSE.
*            CONCATENATE gv_json_metadata '{"' ls_idoc-tabname '": [' INTO gv_json_metadata.
*          ENDIF.
          lv_total_lines = lines( lt_child ).
          lv_index = 0.
          LOOP AT lt_child INTO ls_child.
            lv_index = lv_index + 1.
            READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_child-tabname BINARY SEARCH.
            IF sy-subrc = 0.
              gv_json = ls_kdoc-json_metadata.
            ELSE.
*                    gv_json = '{}'.
              READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_child-tabname.
              IF sy-subrc = 0.
                lv_tab2 = ls_alias-alias_name.
              ELSE.
                lv_tab2 = ls_child-tabname.
              ENDIF.
              CONCATENATE '{ "table" :"' lv_tab2 '", "itab" : [] }' INTO gv_json.
            ENDIF.
            IF lv_index < lv_total_lines.
              CONCATENATE gv_json_metadata gv_json ',' INTO gv_json_metadata.
            ELSE.
              CONCATENATE gv_json_metadata gv_json ']},' INTO gv_json_metadata.
            ENDIF.
            DELETE lt_idoc WHERE tabname = ls_child-tabname AND parent_tabname = ls_child-parent_tabname.
          ENDLOOP.
          CLEAR lt_child[].

        ENDIF.
      ENDIF.
      CLEAR lt_child[].
      DELETE lt_idoc WHERE tabname = ls_idoc-tabname AND parent_tabname = ls_idoc-parent_tabname.
    ENDLOOP.
    lv_segmentt = gv_json_metadata.
    lv_len = strlen( lv_segmentt ).
    lv_len = lv_len - 1.
    lv_segment = lv_segmentt+lv_len(1).
    IF lv_segment = ','.
      REPLACE REGEX ',$' IN gv_json_metadata WITH space.
    ENDIF.
    CONCATENATE gv_json_metadata ']}]},'  INTO gv_json_metadata.
* End of METADATA

    lt_mara_all[] = gt_mara[].

    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_mara_all ).

    lv_registros = lv_totall.
*    lt_idoc_all[] = lt_idoc[].

**** Read DATA
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_mara_all ).
      lv_registros = lv_totall.

      CLEAR gt_mara[].

      FIELD-SYMBOLS <lfs_mara> TYPE mara.
      LOOP AT lt_mara_all INTO ls_mara.
        APPEND INITIAL LINE TO gt_mara ASSIGNING <lfs_mara>.
        MOVE-CORRESPONDING ls_mara TO <lfs_mara>.
        DELETE TABLE lt_mara_all FROM ls_mara.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_mara_all ).

      CLEAR lt_kdoc[].
      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_mara ).
        CHECK lv_lines > 0.

        lv_skip = abap_false.
        CASE gs_data_lake-priority.
          WHEN zonec_main.
            CLEAR <lt_tab>.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr  .
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr  .
            ELSE.
              lv_where = ' = gt_mara-matnr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF lv_fields CS 'SPRAS'.
              lv_where = 'spras not in lt_spras[]'.
              DELETE <lt_tab> WHERE (lv_where).
            ENDIF.

          WHEN zonec_clases.

          WHEN OTHERS.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_mara INTO ls_mara.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_mara-matnr.
            gs_eventid_data-sec_key_val  = ls_mara-matnr.
            GET TIME STAMP FIELD lv_time_stamp.
            CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
            lv_timestamp = lv_time_stamp.
            gs_eventid_data-timestamp = lv_timestamp.
            APPEND gs_eventid_data TO gt_eventid_data.
          ENDIF.
          gs_key-key = ls_mara-matnr.
          APPEND gs_key TO gt_key.


          CLEAR lr_itabt.
          CREATE DATA lr_itabt TYPE HANDLE go_tdescr.
          ASSIGN lr_itabt->* TO <lt_tabt>.

          LOOP AT <lt_tab> ASSIGNING <fs_struct>.
            ASSIGN COMPONENT 'MATNR' OF STRUCTURE <fs_struct> TO <lv_value>.
            IF <lv_value> IS ASSIGNED AND <lv_value> = ls_mara-matnr.
              APPEND INITIAL LINE TO <lt_tabt> ASSIGNING <ls_send>.
              <ls_send> = <fs_struct>.
            ENDIF.
          ENDLOOP.

          IF gv_error_no_data = abap_false AND <lt_tabt> IS ASSIGNED AND NOT <lt_tabt> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tabt>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tabt> eventid_data = gt_eventid_data[] ).
            ENDIF.
            APPEND INITIAL LINE TO lt_kdoc ASSIGNING <fs_kdoc>.
            READ TABLE lt_alias INTO ls_alias WITH KEY tabname = gs_data_lake-tabname BINARY SEARCH.
            IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
              <fs_kdoc>-alias        = ls_alias-alias_name.
              lv_tab = <fs_kdoc>-alias.
            ENDIF.
            <fs_kdoc>-tabname        = gs_data_lake-tabname.
            IF lv_tab IS INITIAL.
              lv_tab = <fs_kdoc>-tabname.
            ENDIF.
*            <fs_kdoc>-json_data      = json_data->get_json_string( ).
            CONCATENATE '{ "table" :"' lv_tab '",' INTO gv_json.
            CALL METHOD json_data->get_json_string
              IMPORTING
                e_json = lv_jsont.
            REPLACE FIRST OCCURRENCE OF '{' IN lv_jsont WITH space.
            CONCATENATE gv_json lv_jsont INTO <fs_kdoc>-json_data.
            <fs_kdoc>-key            = ls_mara-matnr.

*          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
*          me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
*          CLEAR gt_return[].
          ENDIF.
        ENDLOOP.
      ENDLOOP.


* Create JSON with data info
      CLEAR gv_json_data.
      gv_json_data = '{ "data": ['.
      CLEAR lv_index.
      lt_idoc[] = lt_idoc_all[].
      SORT lt_kdoc BY tabname key.

      LOOP AT gt_mara INTO ls_mara.

        lv_exist = abap_false.
        lt_idoc[] = lt_idoc_all[].
        LOOP AT lt_idoc INTO ls_idoc.
          CLEAR ls_kdoc.
          READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
          IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
            lv_tab = ls_alias-alias_name.
          ELSE.
            lv_tab = ls_idoc-tabname.
          ENDIF.
          IF ls_idoc-klevel = 1.
            READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname key = ls_mara-matnr BINARY SEARCH.
            IF sy-subrc = 0.
              gv_json = ls_kdoc-json_data.
            ENDIF.
            CONCATENATE gv_json_data '{ "' lv_tab '": [' INTO gv_json_data.
            CONCATENATE gv_json_data gv_json ',' INTO gv_json_data.

          ELSE.
            lv_index = 0.
            LOOP AT lt_idoc INTO ls_child WHERE parent_tabname = ls_idoc-tabname.
              lv_index = lv_index + 1.
              IF lv_index = 1.
                APPEND  INITIAL LINE TO lt_child ASSIGNING <fs_child>.
                MOVE-CORRESPONDING ls_idoc TO <fs_child>.
              ENDIF.
              APPEND INITIAL LINE TO lt_child ASSIGNING <fs_child>.
              MOVE-CORRESPONDING ls_child TO <fs_child>.
              lv_exist = abap_true.
            ENDLOOP.
            IF lv_exist = abap_false.  "No child
              READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname key = ls_mara-matnr BINARY SEARCH.
              IF sy-subrc = 0.
                gv_json = ls_kdoc-json_data.
              ENDIF.
              CONCATENATE gv_json_data gv_json ',' INTO gv_json_data.
            ELSE.  "child node
              lv_exist = abap_false.
*              READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
*              IF sy-subrc = 0.
              CONCATENATE gv_json_data '{"' lv_tab '": [' INTO gv_json_data.
*              ELSE.
*                CONCATENATE gv_json_data '{"' ls_idoc-tabname '": [' INTO gv_json_data.
*              ENDIF.
              lv_total_lines = lines( lt_child ).
              lv_index = 0.
              LOOP AT lt_child INTO ls_child.
                lv_index = lv_index + 1.
                READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_child-tabname key = ls_mara-matnr BINARY SEARCH.
                IF sy-subrc = 0.
                  gv_json = ls_kdoc-json_data.
                ELSE.
*                    gv_json = '{}'.
                  CONCATENATE '{ "table" :"' lv_tab '", "itab" : [] }' INTO gv_json.
                ENDIF.
                IF lv_index < lv_total_lines.
                  CONCATENATE gv_json_data gv_json ',' INTO gv_json_data.
                ELSE.
                  CONCATENATE gv_json_data gv_json ']},' INTO gv_json_data.
                ENDIF.
                DELETE lt_idoc WHERE tabname = ls_child-tabname AND parent_tabname = ls_child-parent_tabname.
              ENDLOOP.
              CLEAR lt_child[].
            ENDIF.
          ENDIF.
          CLEAR lt_child[].
          DELETE lt_idoc WHERE tabname = ls_idoc-tabname AND parent_tabname = ls_idoc-parent_tabname.
        ENDLOOP.
        lv_segmentt = gv_json_data.
        lv_len = strlen( lv_segmentt ).
        lv_len = lv_len - 1.
        lv_segment = lv_segmentt+lv_len(1).
        IF lv_segment = ','.
          REPLACE REGEX ',$' IN gv_json_data WITH space.
        ENDIF.

        CONCATENATE gv_json_data ']},' INTO gv_json_data.

      ENDLOOP.
      lv_segmentt = gv_json_data.
      lv_len = strlen( lv_segmentt ).
      lv_len = lv_len - 1.
      lv_segment = lv_segmentt+lv_len(1).
      IF lv_segment = ','.
        REPLACE REGEX ',$' IN gv_json_data WITH space.
      ENDIF.
*      CONCATENATE gv_json_data ']]}}'  INTO gv_json_data.
      CONCATENATE gv_json_data ']}]}' INTO gv_json_data.
* End of DATA

      IF gv_json_metadata IS NOT INITIAL AND
         gv_json_data IS NOT INITIAL.
        CONCATENATE gv_json_metadata gv_json_data INTO gv_json_whole.
      ENDIF.

      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_mara[].
      CLEAR: gv_json_whole,  gv_json_data." gv_json_metadata.
    ENDWHILE.

    e_size    = gv_size.

    e_size    = gv_size.
    e_records = gv_records.


  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD execute_oneconnect_process.

    DATA: lv_method_name TYPE string VALUE zonec_send.

    gv_query = i_query.

    CREATE OBJECT go_values.
    CONCATENATE lv_method_name i_conf-proceso INTO lv_method_name.
    gv_deletion = i_par-p_deletion.

    IF i_conf-eventid_act = abap_true.
      me->gv_eventid_active = abap_true.
    ENDIF.

    IF i_par-p_kdoc = abap_true.
      CONCATENATE lv_method_name '_' zonec_kdoc INTO lv_method_name.
    ENDIF.

*   Method will be named based on the process
    TRY.
        CALL METHOD me->(lv_method_name)
          EXPORTING
            i_options    = i_options[]
            i_parameters = i_par
            i_conf       = i_conf
          IMPORTING
            e_size       = e_size
            e_records    = e_records.
      CATCH  cx_sy_dyn_call_illegal_method.
    ENDTRY.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD get_fields_clause.

    DATA: ls_columns LIKE LINE OF gt_columns.
    CLEAR e_fields.

*   Field clase will be built according to the columns defined in ZONTA_DL_COLUMNS
    LOOP AT gt_columns INTO ls_columns WHERE tabname = i_table.
**      CONCATENATE e_fields ls_columns-fldname INTO e_fields SEPARATED BY zonec_coma.
      CONCATENATE e_fields ls_columns-fldname INTO e_fields SEPARATED BY space.
    ENDLOOP.

    SHIFT e_fields BY 1 PLACES.
  ENDMETHOD.


  METHOD get_metadata_columns.

    DATA: go_sdescr     TYPE REF TO cl_abap_structdescr,
          go_sdescr_new TYPE REF TO cl_abap_structdescr,
          lt_components TYPE abap_component_tab,
          cl_wwarea     TYPE REF TO cl_abap_typedescr,
          lv_name       TYPE string,
          gs_component  LIKE LINE OF go_sdescr->components.

    FIELD-SYMBOLS: <fs_ifc>        TYPE lvc_s_fcat,
                   <fs_components> LIKE LINE OF lt_components.
    SORT gt_columns BY tabname fldname alias_fldname.

    CALL METHOD me->rfc_read_table_columns
      EXPORTING
        i_alias = i_alias
      CHANGING
        i_out   = i_out.

    IF gs_metadata-metadata IS INITIAL.
      gv_error = abap_true.
    ENDIF.

    CHECK gv_error = abap_false.

    CLEAR lt_components[].
    READ TABLE gt_components_all INTO gs_components_all WITH KEY tabname = gs_data_lake-tabname.
    IF sy-subrc = 0.
      lt_components[] = gs_components_all-table[].
    ELSE.
      go_sdescr ?= cl_abap_structdescr=>describe_by_name( gs_data_lake-tabname ).

      SORT gt_ifc BY fieldname.
      LOOP AT go_sdescr->components INTO gs_component.
        READ TABLE gt_ifc ASSIGNING <fs_ifc> WITH KEY fieldname = gs_component-name BINARY SEARCH.
        IF sy-subrc = 0 AND NOT <fs_ifc>-rollname IS INITIAL.
          APPEND INITIAL LINE TO lt_components ASSIGNING <fs_components>.
          CALL METHOD cl_abap_elemdescr=>describe_by_name
            EXPORTING
              p_name         = <fs_ifc>-rollname
            RECEIVING
              p_descr_ref    = cl_wwarea
            EXCEPTIONS
              type_not_found = 1
              OTHERS         = 2.
          IF sy-subrc IS INITIAL.
            <fs_components>-type ?= cl_wwarea.
          ELSE.
            CONCATENATE gs_data_lake-tabname zonec_guion gs_component-name INTO lv_name.
            CALL METHOD cl_abap_elemdescr=>describe_by_name
              EXPORTING
                p_name         = lv_name
              RECEIVING
                p_descr_ref    = cl_wwarea
              EXCEPTIONS
                type_not_found = 1
                OTHERS         = 2.
            IF sy-subrc IS INITIAL.
              <fs_components>-type ?= cl_wwarea.
            ENDIF.
          ENDIF.
          <fs_components>-name  = gs_component-name.
        ENDIF.
      ENDLOOP.
      gs_components_all-tabname = gs_data_lake-tabname.
      gs_components_all-table   = lt_components[].
      APPEND gs_components_all TO gt_components_all.

    ENDIF.

    go_sdescr_new  = cl_abap_structdescr=>create( lt_components ).
    go_tdescr      = cl_abap_tabledescr=>create( go_sdescr_new ).

    IF i_alias = abap_true.
      gs_metadata = gs_metadata_alias.
    ENDIF.

  ENDMETHOD.


  method GET_RETURN.
    e_return = gt_return[].
  endmethod.


  METHOD get_size.
    e_size = gv_size.
    e_records = gv_records.

    CLEAR gv_size.
    CLEAR gv_records.
  ENDMETHOD.


  METHOD IF_HTTP_EXTENSION~HANDLE_REQUEST.

  ENDMETHOD.


  METHOD KDOC_METADATA_JSON.
    DATA: ls_data    TYPE  string,
          ls_datas   TYPE zonst_data,
          lv_size    TYPE zonde_num30,
          lv_records TYPE zonde_num30.

    ls_datas-data   = json_data->get_json( ).
    IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
      APPEND gs_metadata TO gt_metadata.
      CLEAR  gs_data.
      APPEND ls_datas-data TO gs_data-data[].
      APPEND gs_data TO gt_data.
    ENDIF.

* Send the json
    CLEAR: lv_size, lv_records.

    IF lines( gt_data ) > 0.
      json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
      IF gs_data_lake-synch = zonec_guion OR
         gs_data_lake-last_update > gs_data_lake-last_synch.
        gv_change = zonec_x.
        gs_data_lake-last_synch = sy-datum.
        gs_data_lake-synch = zonec_x.
      ELSE.
        CLEAR gv_change.
      ENDIF.

      json_doc->reformat_data( EXPORTING i_change = gv_change i_deletion = gv_deletion CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
      CALL METHOD json_doc->get_json_string
        IMPORTING
          e_json =  gv_json.

*      lv_size = json_doc->get_json_size( ).
*      IF lv_size < 9000000.
*        IF i_alias = abap_true.
*          DATA: lv_table TYPE zonta_dl_alias-alias_name.
*
*          SELECT  SINGLE alias_name
*            INTO  lv_table
*            FROM  zonta_dl_alias
*            WHERE tabname = gs_data_lake-tabname.
*
*          IF sy-subrc NE 0.
*            lv_table = gs_data_lake-tabname.
*          ENDIF.
*        ELSE.
*          lv_table = gs_data_lake-tabname.
*        ENDIF.
*
*      ENDIF.
    ENDIF.
*    CALL METHOD me->send_json_with_log
*      EXPORTING
*        i_conf    = i_conf
*        i_dest    = i_parameters-p_dest
*        i_alias   = i_parameters-p_alias
*      CHANGING
*        e_size    = lv_size
*        e_records = lv_records.

    gv_size    = gv_size + lv_size.
    gv_records = gv_records + lv_records.

    CLEAR gs_metadata-data.
    CLEAR gt_metadata[].
    CLEAR gt_data[].
    FREE json_data.
    FREE json_doc.
  ENDMETHOD.


  METHOD move_corresponding_options.
    DATA: ls_op TYPE rsdsselopt.
    LOOP AT i_opt INTO ls_op.
      APPEND ls_op TO e_target.
    ENDLOOP.

  ENDMETHOD.


  METHOD prepare_and_send_json.
    DATA: ls_data    TYPE  string,
          ls_datas   TYPE zonst_data,
          lv_size    TYPE zonde_num30,
          lv_records TYPE zonde_num30.

    ls_datas-data   = json_data->get_json( ).
    IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
      APPEND gs_metadata TO gt_metadata.
      CLEAR  gs_data.
      APPEND ls_datas-data TO gs_data-data[].
      APPEND gs_data TO gt_data.
    ENDIF.

* Send the json
    CLEAR: lv_size, lv_records.
    CALL METHOD me->send_json_with_log
      EXPORTING
        i_conf    = i_conf
        i_dest    = i_parameters-p_dest
        i_alias   = i_parameters-p_alias
      CHANGING
        e_size    = lv_size
        e_records = lv_records.

    gv_size    = gv_size + lv_size.
    gv_records = gv_records + lv_records.

    CLEAR gs_metadata-data.
    CLEAR gt_metadata[].
    CLEAR gt_data[].
    FREE json_data.
    FREE json_doc.
  ENDMETHOD.


  METHOD prepare_kdoc_json.
    DATA: ls_data    TYPE  string,
          ls_datas   TYPE zonst_data,
          lv_size    TYPE zonde_num30,
          lv_records TYPE zonde_num30.

    IF gs_metadata-metadata IS NOT INITIAL.
      APPEND gs_metadata TO gt_metadata.
    ENDIF.

    CLEAR: lv_size, lv_records.

    IF lines( gt_metadata ) > 0.
      json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
      CALL METHOD json_doc->get_json_string
        IMPORTING
          e_json = gv_json.
    ENDIF.

    CLEAR gs_metadata-data.
    CLEAR gt_metadata[].
    CLEAR gt_data[].
    FREE json_data.
    FREE json_doc.
  ENDMETHOD.


  METHOD rfc_read_table_columns.

    DATA :lt_options    TYPE TABLE OF  zonst_rfc_db_fld,
          lt_fields     TYPE TABLE OF  zonst_rfc_db_fld,
          ls_fields     TYPE zonst_rfc_db_fld,
          lt_fields_al  TYPE TABLE OF  zonst_rfc_db_fld,
          ls_fields_al  TYPE zonst_rfc_db_fld,
          lt_data       TYPE TABLE OF  tab512,
          ls_data       TYPE tab512,
          lt_dfies_tab  TYPE TABLE OF  dfies,
          lt_dfies_tabe TYPE TABLE OF  dfies,
          ls_dfies_tab  TYPE dfies,
          lt_fieldsn    TYPE STANDARD TABLE OF dbfield,
          ls_fieldsn    TYPE dbfield,
          ls_ifc_all    TYPE zonec_ty_ifc,
          ls_components TYPE abap_component_tab.

    DATA : ls_tab   TYPE dd02l,
           lo_type  TYPE REF TO cl_abap_typedescr,
           lo_struc TYPE REF TO cl_abap_structdescr,
           lt_comp  TYPE abap_compdescr_tab,
           ls_comp  TYPE abap_compdescr,
           lo_grid  TYPE REF TO cl_gui_alv_grid,
           lt_fcat  TYPE lvc_t_fcat,
           ls_fcat  TYPE lvc_s_fcat.
    DATA : dr_tab                TYPE REF TO data,
           lt_columns            TYPE zonta_tt_dl_columns,
           ls_metadata_all       LIKE LINE OF gt_metadata_all,
           ls_colu               LIKE LINE OF lt_columns,
           ls_metadata_alias_all LIKE LINE OF gt_metadata_alias_all.

    DATA: lv_alias_table TYPE zonta_dl_alias-alias_name.
    FIELD-SYMBOLS : <fs_tab>   TYPE STANDARD TABLE,
                    <lfs_col>  LIKE LINE OF gt_columns,
                    <lfs_colu> LIKE LINE OF gt_columns.

    CLEAR: lt_options[], lt_fields[], lt_data[], lt_fieldsn[].
    CLEAR:ls_data,gs_metadata, ls_fieldsn, gs_metadata_alias.

    CLEAR gt_ifc[].
    SORT gt_metadata_all BY table.
    lt_columns[] = gt_columns[].
    DELETE lt_columns WHERE tabname NE gs_data_lake-tabname.
    SORT lt_columns BY tabname fldname alias_fldname.


    SELECT SINGLE alias_name
      INTO  lv_alias_table
      FROM  zonta_dl_alias
      WHERE tabname = gs_data_lake-tabname.

    IF sy-subrc NE 0.
      lv_alias_table = gs_data_lake-tabname.
    ENDIF.

    READ TABLE gt_metadata_all INTO ls_metadata_all WITH KEY table = gs_data_lake-tabname.
    IF sy-subrc NE 0.
      CALL FUNCTION 'DDIF_FIELDINFO_GET'
        EXPORTING
          tabname        = gs_data_lake-tabname
          langu          = sy-langu
        TABLES
          dfies_tab      = lt_dfies_tab
        EXCEPTIONS
          not_found      = 1
          internal_error = 2
          OTHERS         = 3.
      IF sy-subrc <> 0.
      ELSE.
        IF lines( lt_columns ) = 0.
          SORT lt_fieldsn BY name.
          LOOP AT  lt_dfies_tab INTO ls_dfies_tab .
            APPEND INITIAL LINE TO gt_columns ASSIGNING <lfs_col>.
            <lfs_col>-fldname = ls_dfies_tab-lfieldname.
            <lfs_col>-tabname = gs_data_lake-tabname.
            MOVE-CORRESPONDING ls_dfies_tab  TO ls_fields.

            ls_fields-length =  ls_dfies_tab-leng.
**        Mapping data string or data SAP
            IF i_out IS INITIAL.
              i_out = zonec_s.
            ENDIF.
*         String type
            IF i_out = zonec_s.
              ls_fields-type =  ls_dfies_tab-datatype.
*        SAP type
            ELSE.
              ls_fields-type =  ls_dfies_tab-inttype.
            ENDIF.
            IF ls_fields-type = zonec_el OR ls_fields-type = zonec_e.
              ls_dfies_tab-inttype = zonec_ctype.
              ls_dfies_tab-intlen  = ls_dfies_tab-outputlen.
            ENDIF.

            REPLACE ALL OCCURRENCES OF zonec_comilla IN ls_fields-fieldtext WITH space.
            REPLACE ALL OCCURRENCES OF zonec_sign1  IN ls_fields-fieldtext WITH space.
            REPLACE ALL OCCURRENCES OF zonec_sign2  IN ls_fields-fieldtext WITH space.

            IF i_alias = abap_true.
              ls_fields_al = ls_fields.
              READ TABLE lt_columns INTO ls_colu WITH KEY tabname = gs_data_lake-tabname
                                                                fldname = ls_dfies_tab-lfieldname BINARY SEARCH.
              IF sy-subrc = 0 AND ls_colu-alias_fldname IS NOT INITIAL.
                ls_fields_al-fieldname = ls_colu-alias_fldname.
              ENDIF.
              APPEND ls_fields_al TO lt_fields_al.
            ENDIF.

            APPEND ls_fields TO lt_fields.

            CLEAR:ls_fields .

            CLEAR gs_xfc.
            gs_xfc-fieldname = ls_dfies_tab-lfieldname .
            MOVE-CORRESPONDING ls_dfies_tab TO gs_xfc.
            APPEND gs_xfc TO gt_ifc.
          ENDLOOP.

        ELSE.
          SORT lt_fieldsn BY name.
          LOOP AT  lt_dfies_tab INTO ls_dfies_tab .
            IF ls_dfies_tab-keyflag = abap_false.
              READ TABLE lt_columns TRANSPORTING NO FIELDS WITH KEY fldname =  ls_dfies_tab-lfieldname BINARY SEARCH.
              IF sy-subrc NE 0.
                CONTINUE.
              ENDIF.
            ELSE.
              READ TABLE gt_columns TRANSPORTING NO FIELDS WITH KEY tabname = gs_data_lake-tabname fldname =  ls_dfies_tab-lfieldname BINARY SEARCH.
              IF sy-subrc NE 0.
                APPEND INITIAL LINE TO gt_columns ASSIGNING <lfs_colu>.

                <lfs_colu>-tabname = gs_data_lake-tabname.
                <lfs_colu>-fldname = ls_dfies_tab-lfieldname.
                SORT gt_columns BY tabname fldname.
              ENDIF.
            ENDIF.

            MOVE-CORRESPONDING ls_dfies_tab  TO ls_fields.
            ls_fields-length =  ls_dfies_tab-leng.


**        Mapping data string or data SAP
            IF i_out IS INITIAL.
              i_out = zonec_ctype.
            ENDIF.
*         String type
            IF i_out = zonec_s.
              ls_fields-type =  ls_dfies_tab-datatype.
*         SAP type
            ELSE.
              ls_fields-type =  ls_dfies_tab-inttype.
            ENDIF.

            IF ls_fields-type = zonec_el OR ls_fields-type = zonec_e.
              ls_dfies_tab-inttype = zonec_ctype.
              ls_dfies_tab-intlen  = ls_dfies_tab-outputlen.
            ENDIF.
            REPLACE ALL OCCURRENCES OF zonec_comilla IN ls_fields-fieldtext WITH space.
            REPLACE ALL OCCURRENCES OF zonec_sign1  IN ls_fields-fieldtext WITH space.
            REPLACE ALL OCCURRENCES OF zonec_sign2  IN ls_fields-fieldtext WITH space.

            IF i_alias = abap_true.
              ls_fields_al = ls_fields.
              READ TABLE lt_columns INTO ls_colu WITH KEY tabname = gs_data_lake-tabname
                                                          fldname = ls_dfies_tab-lfieldname BINARY SEARCH.
              IF sy-subrc = 0 AND ls_colu-alias_fldname IS NOT INITIAL.
                ls_fields_al-fieldname = ls_colu-alias_fldname.
              ENDIF.
              APPEND ls_fields_al TO lt_fields_al.
            ENDIF.

            APPEND ls_fields TO lt_fields.
            CLEAR:ls_fields .

            CLEAR gs_xfc.
            gs_xfc-fieldname = ls_dfies_tab-lfieldname .
            MOVE-CORRESPONDING ls_dfies_tab TO gs_xfc.
            APPEND gs_xfc TO gt_ifc.
          ENDLOOP.
        ENDIF.
      ENDIF.

      IF me->gv_eventid_active = abap_true.
        CLEAR lt_dfies_tabe[].
        CALL FUNCTION 'DDIF_FIELDINFO_GET'
          EXPORTING
            tabname        = 'ZONST_EVENTID'
            langu          = sy-langu
          TABLES
            dfies_tab      = lt_dfies_tabe
          EXCEPTIONS
            not_found      = 1
            internal_error = 2
            OTHERS         = 3.
        IF sy-subrc = 0.

          LOOP AT  lt_dfies_tabe INTO ls_dfies_tab .
            MOVE-CORRESPONDING ls_dfies_tab  TO ls_fields.

            ls_fields-length =  ls_dfies_tab-leng.
**        Mapping data string or data SAP
            IF i_out IS INITIAL.
              i_out = zonec_s.
            ENDIF.
*         String type
            IF i_out = zonec_s.
              ls_fields-type =  ls_dfies_tab-datatype.
*        SAP type
            ELSE.
              ls_fields-type =  ls_dfies_tab-inttype.
            ENDIF.
            IF ls_fields-type = zonec_el OR ls_fields-type = zonec_e.
              ls_dfies_tab-inttype = zonec_ctype.
              ls_dfies_tab-intlen  = ls_dfies_tab-outputlen.
            ENDIF.

            REPLACE ALL OCCURRENCES OF zonec_comilla IN ls_fields-fieldtext WITH space.
            REPLACE ALL OCCURRENCES OF zonec_sign1  IN ls_fields-fieldtext WITH space.
            REPLACE ALL OCCURRENCES OF zonec_sign2  IN ls_fields-fieldtext WITH space.

            IF i_alias = abap_true.
              ls_fields_al = ls_fields.
              APPEND ls_fields_al TO lt_fields_al.
            ENDIF.

            APPEND ls_fields TO lt_fields.
            CLEAR:ls_fields .
          ENDLOOP.
        ENDIF.
      ENDIF.


      IF i_alias = abap_true.
        gs_metadata_alias-table = lv_alias_table.
        gs_metadata_alias-metadata =  lt_fields_al.
        APPEND gs_metadata_alias TO gt_metadata_alias_all.
      ENDIF.
      gs_metadata-table = gs_data_lake-tabname.
      gs_metadata-metadata =  lt_fields.
      APPEND gs_metadata TO gt_metadata_all.

      ls_ifc_all-tabname = gs_data_lake-tabname.
      ls_ifc_all-table   = gt_ifc.
      APPEND ls_ifc_all TO gt_ifc_all.
    ELSE.
      IF i_alias = abap_true.
        READ TABLE gt_metadata_alias_all INTO ls_metadata_alias_all WITH KEY table = lv_alias_table.
        IF sy-subrc = 0.
          gs_metadata_alias-table = lv_alias_table.
          gs_metadata_alias-metadata =  ls_metadata_alias_all-metadata.
        ENDIF.
      ENDIF.

      gs_metadata-table = gs_data_lake-tabname.
      gs_metadata-metadata =  ls_metadata_all-metadata.

      READ TABLE gt_ifc_all INTO ls_ifc_all WITH KEY tabname = gs_data_lake-tabname.
      IF sy-subrc = 0.
        gt_ifc[] = ls_ifc_all-table.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD save_log.
    DATA:  ls_log     TYPE  bal_s_log.

    ls_log-object     = zonec_onec.
    ls_log-subobject  = i_conf-proceso.
    ls_log-aluser     = sy-uname.
    ls_log-alprog     = sy-cprog.


* Set up the expiration date according with the customizing
    IF i_conf-expiration_log NE 0.
       ls_log-aldate_del = sy-datum + i_conf-expiration_log.
      ls_log-del_before = zonec_x.
    ENDIF.

    CASE i_log.
      WHEN zonec_e.
* send just error log
        DELETE e_return  WHERE type NE zonec_error.
        DELETE gt_log_ext WHERE type NE zonec_error.
      WHEN zonec_a.
* send all logs
      WHEN zonec_n.
* Do not send any log
        CLEAR e_return[].
    ENDCASE.

    IF lines( e_return ) > 0.
      CALL METHOD me->update_slg1_log
        EXPORTING
          it_ret     = e_return[]
          is_log     = ls_log
          it_log_ext = gt_log_ext[].
      clear e_return[].
    ENDIF.
    CLEAR gt_log_ext[].

  ENDMETHOD. "#EC CI_VALPAR


  METHOD send_account.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_ska1_all   TYPE STANDARD TABLE OF ska1,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: rl_saknr TYPE RANGE OF saknr.
    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_ktopl TYPE  zon_trsdsselopt,
          lt_bukrs TYPE  zon_trsdsselopt,
          lt_saknr TYPE  zon_trsdsselopt,
          lt_hbkid TYPE  zon_trsdsselopt,
          lt_hktid TYPE  zon_trsdsselopt,
          lt_erdat TYPE  zon_trsdsselopt,
          lt_spras TYPE  zon_trsdsselopt.


    DATA: lv_counter TYPE i.
    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.
    lv_where = ' = gt_ska1-saknr '.

    SELECT *
        INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_ktopl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ktopl[] ).
        WHEN go_values->so_bukrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
        WHEN go_values->so_saknr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_saknr[] ).
        WHEN go_values->so_hbkid.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_hbkid[] ).
        WHEN go_values->so_hktid.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_hktid[] ).
        WHEN go_values->so_erdat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_erdat[] ).
        WHEN go_values->so_spras.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spras[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.


      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_ska1[].
      TYPES: BEGIN OF ty_saknr,
               saknr TYPE saknr,
             END OF ty_saknr.
      DATA lt_skb1 TYPE TABLE OF ty_saknr.
      IF NOT lt_bukrs IS INITIAL OR NOT lt_hbkid[] IS INITIAL OR NOT  lt_hktid[] IS INITIAL .
        SELECT saknr  FROM skb1
            INTO TABLE lt_skb1
          WHERE saknr IN lt_saknr[]
            AND bukrs IN lt_bukrs[]
            AND hbkid IN lt_hbkid[]
            AND hktid IN lt_hktid[].
        IF sy-subrc = 0.
          SELECT *  FROM ska1
            INTO TABLE gt_ska1
           FOR ALL ENTRIES IN lt_skb1
            WHERE saknr =  lt_skb1-saknr
              AND ktopl IN lt_ktopl
              AND erdat IN lt_erdat.               "#EC CI_NO_TRANSFORM
        ENDIF.
      ELSE.
        SELECT * INTO TABLE gt_ska1 FROM ska1 WHERE saknr IN lt_saknr AND ktopl IN lt_ktopl AND erdat IN lt_erdat . "#EC CI_NO_TRANSFORM
      ENDIF.
      IF lines( gt_ska1 ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_ska1_all[] = gt_ska1[].
    DATA lv_totall TYPE i.
    lv_totall = lines( lt_ska1_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_ska1_all ).
      lv_registros = lv_totall.

      CLEAR gt_ska1[].
      FIELD-SYMBOLS <lfs_ska1> TYPE ska1.
      DATA ls_ska1 LIKE LINE OF lt_ska1_all.
      LOOP AT lt_ska1_all INTO ls_ska1.
        APPEND INITIAL LINE TO gt_ska1 ASSIGNING <lfs_ska1>.
        MOVE-CORRESPONDING ls_ska1 TO <lfs_ska1>.
        DELETE TABLE lt_ska1_all FROM ls_ska1.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_ska1_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].

        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_ska1 ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            CLEAR <lt_tab>.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ska1 WHERE saknr = gt_ska1-saknr .
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ska1 WHERE saknr = gt_ska1-saknr .
            ELSE.
              lv_where = ' = gt_ska1-saknr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ska1 WHERE (lv_where).
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF lv_fields CS 'SPRAS'.
              lv_where = 'spras not in lt_spras[]'.
              DELETE <lt_tab> WHERE (lv_where).
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_ska1 INTO ls_ska1.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_ska1-saknr.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_ska1-saknr.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_ska1-saknr BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_ska1-saknr.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      CLEAR gt_ska1[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.



**        CLEAR gt_key[].
**        LOOP AT gt_ska1 INTO ls_ska1.
**          gs_key-key = ls_ska1-saknr.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**      ENDLOOP.
**      CLEAR gt_ska1[].
**
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.
**

  ENDMETHOD.                                             "#EC CI_VALPAR


    METHOD send_acct_doc_automatic.
      DATA:
        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
        ls_rfc_db_fld TYPE rfc_db_fld,
        lr_itab       TYPE REF TO data,
        lv_tab        TYPE dd02l-tabname,
        lt_bkpf_all   TYPE STANDARD TABLE OF bkpf,
        lt_bsad_all   TYPE STANDARD TABLE OF bsad,
        lv_lines      TYPE i,
        lv_max        TYPE i,
        lv_registros  TYPE i,
        lv_size       TYPE zonde_num30,
        lv_key        TYPE string,
        lv_fields     TYPE string,
        lv_response   TYPE string,
        lv_records    TYPE zonde_num30,
        lv_where      TYPE string,
        lv_main       TYPE tabname.

      DATA: lv_time_stamp TYPE timestamp,
            lv_date       TYPE d,
            lv_time       TYPE t,
            lv_tz         TYPE ttzz-tzone,
            lv_timestamp  TYPE string,
            ls_eventid    TYPE zonst_eventid_data.

      lv_tz = sy-tzone.

      DATA: lv_counter TYPE i.

      DATA: ls_opt   TYPE  zon_strsdsselopt,
            lt_bukrs TYPE  zon_trsdsselopt,
            lt_kunnr TYPE  zon_trsdsselopt,
            lt_augdt TYPE  zon_trsdsselopt,
            lt_gjahr TYPE  zon_trsdsselopt,
            lt_belnr TYPE  zon_trsdsselopt,
            lt_budat TYPE  zon_trsdsselopt,
            lt_open  TYPE  zon_trsdsselopt.

      FIELD-SYMBOLS:
        <lt_tab>    TYPE table,
        <lv_fldval> TYPE any.

      lv_max = i_conf-no_registros.

      SELECT *
        INTO  TABLE gt_data_lake
        FROM  zonta_data_lake
        WHERE cdobjcl = i_conf-cdobjcl
          AND mestyp  = i_conf-mestyp.

      SORT gt_data_lake BY priority.
      IF lines( gt_data_lake ) > 0.
        SELECT *
          INTO TABLE gt_columns
          FROM zonta_dl_columns
          FOR ALL ENTRIES IN gt_data_lake
          WHERE tabname = gt_data_lake-tabname.
        SORT gt_columns BY tabname fldname.
      ENDIF.
      DATA ls_obj TYPE zonta_obj_dl.
      SELECT SINGLE *                         "#EC CI_ALL_FIELDS_NEEDED
        INTO ls_obj
        FROM zonta_obj_dl
        WHERE cdobjcl = i_conf-cdobjcl.

      LOOP AT i_options INTO ls_opt.
        CASE ls_opt-fieldnm.
          WHEN go_values->so_bukrs.
            me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
          WHEN go_values->so_kunnr.
            me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kunnr[] ).
          WHEN go_values->so_augdt.
            me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_augdt[] ).
          WHEN go_values->so_gjahr.
            me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gjahr[] ).
          WHEN go_values->so_belnr.
            me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_belnr[] ).
          WHEN go_values->so_budat.
            me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_budat[] ).
          WHEN go_values->so_open.
            me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_open[] ).
        ENDCASE.
      ENDLOOP.


      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_bkpf[].
      SELECT * FROM bkpf INTO TABLE gt_bkpf  WHERE bukrs IN lt_bukrs[] AND gjahr IN lt_gjahr[] AND belnr IN lt_belnr[]. "#EC CI_NO_TRANSFORM
      IF lines( gt_bkpf ) = 0.
        gv_error = abap_true.
      ENDIF.

      lt_bkpf_all[] = gt_bkpf[].

      DATA lv_totall TYPE i.
      lv_totall = lines( lt_bkpf_all ).
      lv_registros = lv_totall.
      WHILE lv_registros > 0 .

        CHECK gv_error = abap_false.
        lv_totall = lines( lt_bkpf_all ).
        lv_registros = lv_totall.

        CLEAR gt_bkpf[].
        DATA ls_bkpf TYPE bkpf.
        FIELD-SYMBOLS <lfs_bkpf> TYPE bkpf.
        LOOP AT lt_bkpf_all INTO ls_bkpf.
          APPEND INITIAL LINE TO gt_bkpf ASSIGNING <lfs_bkpf>.
          MOVE-CORRESPONDING ls_bkpf TO <lfs_bkpf>.
          DELETE TABLE lt_bkpf_all FROM ls_bkpf.
          lv_counter = lv_counter + 1.
          IF lv_counter = lv_max.
            EXIT.                                       "#EC CI_NOORDER
          ENDIF.
        ENDLOOP.
        lv_counter = 0.
        lv_registros = lines( lt_bkpf_all ).

        LOOP AT gt_data_lake INTO gs_data_lake.

          lv_tab = gs_data_lake-tabname.
          me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

          CLEAR lr_itab.
          CREATE DATA lr_itab TYPE HANDLE go_tdescr.

          ASSIGN lr_itab->* TO <lt_tab>.
          CLEAR: lt_rfc_db_fld.
          DATA w_meta TYPE zonst_rfc_db_fld.
          DATA w_data TYPE rfc_db_fld.
          LOOP AT gs_metadata-metadata INTO w_meta.
            MOVE-CORRESPONDING w_meta TO w_data.
            APPEND w_data TO lt_rfc_db_fld.
          ENDLOOP.      .
          me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

          CHECK gv_error = abap_false.

          lv_lines = lines( gt_bkpf ).
          CHECK lv_lines > 0.

          CASE gs_data_lake-priority.
            WHEN zonec_main.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_bkpf WHERE bukrs = gt_bkpf-bukrs AND
                 belnr = gt_bkpf-belnr AND gjahr = gt_bkpf-gjahr .
            WHEN zonec_secondary.
              CLEAR :<lt_tab>.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_bkpf WHERE bukrs = gt_bkpf-bukrs AND
               belnr = gt_bkpf-belnr AND gjahr = gt_bkpf-gjahr .
          ENDCASE.

          CLEAR gt_key[].
          CLEAR gt_key.
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

          SORT gt_eventid_data_main BY main_key_val.
          LOOP AT gt_bkpf INTO ls_bkpf.
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_bkpf-belnr.
              CASE gs_data_lake-priority .
                WHEN zonec_main
                  OR zonec_secondary
                  OR zonec_special.
                  gs_eventid_data-sec_key_val  = ls_bkpf-belnr.
                  IF gs_data_lake-priority = zonec_main.
                    GET TIME STAMP FIELD lv_time_stamp.
                    CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                    lv_timestamp = lv_time_stamp.
                    gs_eventid_data-timestamp = lv_timestamp.
                  ENDIF.

                  IF gs_data_lake-priority NE zonec_main.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_bkpf-belnr BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                  ENDIF.
                  APPEND gs_eventid_data TO gt_eventid_data.

              ENDCASE.
            ENDIF.
            gs_key-key = ls_bkpf-belnr.
            APPEND gs_key TO gt_key.
          ENDLOOP.

          IF gs_data_lake-priority = zonec_main.
            gt_eventid_data_main[] =  gt_eventid_data[].
            SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
            DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          ENDIF.

          SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tab>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data(  data = <lt_tab> eventid_data = gt_eventid_data[] ).
            ENDIF.
            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
          ENDIF.

        ENDLOOP.
        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      ENDWHILE.

      e_size    = gv_size.
      e_records = gv_records.

**          CLEAR gt_key[].
**          CLEAR gt_key.
**          LOOP AT gt_bkpf INTO ls_bkpf.
**            CONCATENATE ls_bkpf-bukrs ls_bkpf-belnr ls_bkpf-gjahr INTO gs_key-key.
**            APPEND gs_key TO gt_key.
**          ENDLOOP.
**
**          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**            IF i_parameters-p_alias = abap_true.
**              CALL METHOD zoncl_json_document=>create_with_data_alias
**                EXPORTING
**                  data          = <lt_tab>
**                  alias         = gt_columns[]
**                  table         = gs_data_lake-tabname
**                RECEIVING
**                  json_document = json_data.
**            ELSE.
**              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**            ENDIF.
**            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**          ENDIF.
**
**        ENDLOOP.
**      ENDWHILE.
**
**
**      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**      CLEAR gt_return[].
**      e_size    = gv_size.
**      e_records = gv_records.

    ENDMETHOD.                                           "#EC CI_VALPAR


  METHOD send_acct_doc_customer.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_bsid_all   TYPE STANDARD TABLE OF bsid,
      lt_bsad_all   TYPE STANDARD TABLE OF bsad,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string,
      lv_main       TYPE tabname.

    DATA: lv_counter TYPE i.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_bukrs TYPE  zon_trsdsselopt,
          lt_kunnr TYPE  zon_trsdsselopt,
          lt_augdt TYPE  zon_trsdsselopt,
          lt_gjahr TYPE  zon_trsdsselopt,
          lt_belnr TYPE  zon_trsdsselopt,
          lt_budat TYPE  zon_trsdsselopt,
          lt_open  TYPE  zon_trsdsselopt.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_bukrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
        WHEN go_values->so_kunnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kunnr[] ).
        WHEN go_values->so_augdt.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_augdt[] ).
        WHEN go_values->so_gjahr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gjahr[] ).
        WHEN go_values->so_belnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_belnr[] ).
        WHEN go_values->so_budat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_budat[] ).
        WHEN go_values->so_open.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_open[] ).
      ENDCASE.
    ENDLOOP.
    DATA ls_open LIKE LINE OF lt_open.
    READ TABLE lt_open INTO ls_open INDEX 1.
    IF ls_open-low = zonec_x.
      lv_main = go_values->main_bsid.
    ELSE.
      lv_main = go_values->main_bsad.
    ENDIF.
    DELETE gt_data_lake WHERE priority = 1 AND tabname NE lv_main.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      IF lv_tab = go_values->main_bsid.
        CLEAR gt_bsid[].
        SELECT * FROM bsid INTO TABLE gt_bsid  WHERE bukrs IN lt_bukrs[] AND kunnr IN lt_kunnr[] AND augdt IN lt_augdt[]
          AND gjahr IN lt_gjahr[] AND belnr IN lt_belnr[] AND budat IN lt_budat[]. "#EC CI_NO_TRANSFORM
        IF lines( gt_bsid ) = 0.
          gv_error = abap_true.
        ENDIF.
      ELSE.
        CLEAR gt_bsad[].
        SELECT * FROM bsad INTO TABLE gt_bsad  WHERE bukrs IN lt_bukrs[] AND kunnr IN lt_kunnr[] AND augdt IN lt_augdt[]
          AND gjahr IN lt_gjahr[] AND belnr IN lt_belnr[] AND budat IN lt_budat[]. "#EC CI_NO_TRANSFORM
        IF lines( gt_bsad ) = 0.
          gv_error = abap_true.
        ENDIF.
      ENDIF.
    ENDIF.

*******************************************
*          OPEN ITEMS - BSID              *
*******************************************
    IF lv_main = go_values->main_bsid.
      lt_bsid_all[] = gt_bsid[].
      DATA lv_totall TYPE i.
      lv_totall  = lines( lt_bsid_all ).
      lv_registros = lv_totall.
      WHILE lv_registros > 0 .

        CHECK gv_error = abap_false.
        lv_totall = lines( lt_bsid_all ).
        lv_registros = lv_totall.

        CLEAR gt_bsid[].
        DATA ls_bsid LIKE LINE OF lt_bsid_all.
        FIELD-SYMBOLS <lfs_bsid> TYPE bsid.
        LOOP AT lt_bsid_all INTO ls_bsid.
          APPEND INITIAL LINE TO gt_bsid ASSIGNING <lfs_bsid>.
          MOVE-CORRESPONDING ls_bsid TO <lfs_bsid>.
          DELETE TABLE lt_bsid_all FROM ls_bsid.
          lv_counter = lv_counter + 1.
          IF lv_counter = lv_max.
            EXIT.                                       "#EC CI_NOORDER
          ENDIF.
        ENDLOOP.
        lv_counter = 0.
        lv_registros = lines( lt_bsid_all ).

        LOOP AT gt_data_lake INTO gs_data_lake.

          lv_tab = gs_data_lake-tabname.
          me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

          CLEAR lr_itab.
          CREATE DATA lr_itab TYPE HANDLE go_tdescr.

          ASSIGN lr_itab->* TO <lt_tab>.
          CLEAR: lt_rfc_db_fld.
          DATA w_meta TYPE zonst_rfc_db_fld.
          DATA w_data TYPE rfc_db_fld.
          LOOP AT gs_metadata-metadata INTO w_meta.
            MOVE-CORRESPONDING w_meta TO w_data.
            APPEND w_data TO lt_rfc_db_fld.
          ENDLOOP.      .
*         MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

          me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

          CHECK gv_error = abap_false.

          lv_lines = lines( gt_bsid ).
          CHECK lv_lines > 0.

          CASE gs_data_lake-priority.
            WHEN zonec_main.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_bsid WHERE bukrs = gt_bsid-bukrs AND
                 belnr = gt_bsid-belnr AND gjahr = gt_bsid-gjahr.
            WHEN zonec_secondary.
              CLEAR :<lt_tab>.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_bsid WHERE bukrs = gt_bsid-bukrs AND
               belnr = gt_bsid-belnr AND gjahr = gt_bsid-gjahr.
          ENDCASE.

       CLEAR gt_key[].
          CLEAR gt_key.
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

          SORT gt_eventid_data_main BY main_key_val.
          LOOP AT gt_bsid INTO ls_bsid.
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_bsid-belnr.
              CASE gs_data_lake-priority .
                WHEN zonec_main
                  OR zonec_secondary
                  OR zonec_special.
                  gs_eventid_data-sec_key_val  = ls_bsid-belnr.
                  IF gs_data_lake-priority = zonec_main.
                    GET TIME STAMP FIELD lv_time_stamp.
                    CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                    lv_timestamp = lv_time_stamp.
                    gs_eventid_data-timestamp = lv_timestamp.
                  ENDIF.

                  IF gs_data_lake-priority NE zonec_main.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_bsid-belnr BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                  ENDIF.
                  APPEND gs_eventid_data TO gt_eventid_data.

              ENDCASE.
            ENDIF.
            gs_key-key = ls_bsid-belnr.
            APPEND gs_key TO gt_key.
          ENDLOOP.

          IF gs_data_lake-priority = zonec_main.
            gt_eventid_data_main[] =  gt_eventid_data[].
            SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
            DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          ENDIF.

          SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tab>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
            ENDIF.
            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
          ENDIF.

        ENDLOOP.
        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

      ENDWHILE.

**          CLEAR gt_key[].
**          CLEAR gt_key.
**          LOOP AT gt_bsid INTO ls_bsid.
**            CONCATENATE ls_bsid-bukrs ls_bsid-belnr ls_bsid-gjahr INTO gs_key-key.
**            APPEND gs_key TO gt_key.
**          ENDLOOP.
**
**          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**            IF i_parameters-p_alias = abap_true.
**              CALL METHOD zoncl_json_document=>create_with_data_alias
**                EXPORTING
**                  data          = <lt_tab>
**                  alias         = gt_columns[]
**                  table         = gs_data_lake-tabname
**                RECEIVING
**                  json_document = json_data.
**            ELSE.
**              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**            ENDIF.
**            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**          ENDIF.
**
**        ENDLOOP.
**      ENDWHILE.

      CLEAR: gt_bsid[].
*******************************************
*          OPEN ITEMS - BSAD              *
*******************************************
    ELSEIF lv_main = go_values->main_bsad.
      lt_bsad_all[] = gt_bsad[].
      lv_totall = lines( lt_bsad_all ).
      lv_registros = lv_totall.
      WHILE lv_registros > 0 .

        CHECK gv_error = abap_false.
        lv_totall = lines( lt_bsad_all ).
        lv_registros = lv_totall.

        CLEAR gt_bsad[].
        DATA ls_bsad LIKE LINE OF lt_bsad_all.
        FIELD-SYMBOLS <lfs_bsad> TYPE bsad.
        LOOP AT lt_bsad_all INTO ls_bsad .
          APPEND INITIAL LINE TO gt_bsad ASSIGNING <lfs_bsad>.
          MOVE-CORRESPONDING ls_bsad TO <lfs_bsad>.
          DELETE TABLE lt_bsad_all FROM ls_bsad.
          lv_counter = lv_counter + 1.
          IF lv_counter = lv_max.
            EXIT.                                       "#EC CI_NOORDER
          ENDIF.
        ENDLOOP.
        lv_counter = 0.
        lv_registros = lines( lt_bsad_all ).

        LOOP AT gt_data_lake INTO gs_data_lake.

          lv_tab = gs_data_lake-tabname.
          me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

          CLEAR lr_itab.
          CREATE DATA lr_itab TYPE HANDLE go_tdescr.

          ASSIGN lr_itab->* TO <lt_tab>.
          CLEAR: lt_rfc_db_fld.

          LOOP AT gs_metadata-metadata INTO w_meta.
            MOVE-CORRESPONDING w_meta TO w_data.
            APPEND w_data TO lt_rfc_db_fld.
          ENDLOOP.      .
*         MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

          me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

          CHECK gv_error = abap_false.

          lv_lines = lines( gt_bsad ).
          CHECK lv_lines > 0.

          CASE gs_data_lake-priority.
            WHEN zonec_main.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_bsad WHERE bukrs = gt_bsad-bukrs AND
                belnr = gt_bsad-belnr AND gjahr = gt_bsad-gjahr.
            WHEN zonec_secondary.
              CLEAR :<lt_tab>.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
               FOR ALL ENTRIES IN gt_bsad WHERE bukrs = gt_bsad-bukrs AND
               belnr = gt_bsad-belnr AND gjahr = gt_bsad-gjahr.
          ENDCASE.


          CLEAR gt_key[].
          CLEAR gt_key.
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

          SORT gt_eventid_data_main BY main_key_val.
          LOOP AT gt_bsid INTO ls_bsid.
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_bsid-belnr.
              CASE gs_data_lake-priority .
                WHEN zonec_main
                  OR zonec_secondary
                  OR zonec_special.
                  gs_eventid_data-sec_key_val  = ls_bsid-belnr.
                  IF gs_data_lake-priority = zonec_main.
                    GET TIME STAMP FIELD lv_time_stamp.
                    CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                    lv_timestamp = lv_time_stamp.
                    gs_eventid_data-timestamp = lv_timestamp.
                  ENDIF.

                  IF gs_data_lake-priority NE zonec_main.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_bsid-belnr BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                  ENDIF.
                  APPEND gs_eventid_data TO gt_eventid_data.

              ENDCASE.
            ENDIF.
            gs_key-key = ls_bsid-belnr.
            APPEND gs_key TO gt_key.
          ENDLOOP.

          IF gs_data_lake-priority = zonec_main.
            gt_eventid_data_main[] =  gt_eventid_data[].
            SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
            DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          ENDIF.

          SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tab>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
            ENDIF.
            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
          ENDIF.

        ENDLOOP.
        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

      ENDWHILE.

      CLEAR: gt_bsid[].
*******************************************
*          OPEN ITEMS - BSAD              *
*******************************************
    ELSEIF lv_main = go_values->main_bsad.
      lt_bsad_all[] = gt_bsad[].
      lv_totall = lines( lt_bsad_all ).
      lv_registros = lv_totall.
      WHILE lv_registros > 0 .

        CHECK gv_error = abap_false.
        lv_totall = lines( lt_bsad_all ).
        lv_registros = lv_totall.

        CLEAR gt_bsad[].


        LOOP AT lt_bsad_all INTO ls_bsad.
          APPEND INITIAL LINE TO gt_bsad ASSIGNING <lfs_bsad>.
          MOVE-CORRESPONDING ls_bsad TO <lfs_bsad>.
          DELETE TABLE lt_bsad_all FROM ls_bsad.
          lv_counter = lv_counter + 1.
          IF lv_counter = lv_max.
            EXIT.                                       "#EC CI_NOORDER
          ENDIF.
        ENDLOOP.
        lv_counter = 0.
        lv_registros = lines( lt_bsad_all ).

        LOOP AT gt_data_lake INTO gs_data_lake.

          lv_tab = gs_data_lake-tabname.
          me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

          CLEAR lr_itab.
          CREATE DATA lr_itab TYPE HANDLE go_tdescr.

          ASSIGN lr_itab->* TO <lt_tab>.
          CLEAR: lt_rfc_db_fld.

          LOOP AT gs_metadata-metadata INTO w_meta.
            MOVE-CORRESPONDING w_meta TO w_data.
            APPEND w_data TO lt_rfc_db_fld.
          ENDLOOP.      .
*          MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

          me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

          CHECK gv_error = abap_false.

          lv_lines = lines( gt_bsad ).
          CHECK lv_lines > 0.

          CASE gs_data_lake-priority.
            WHEN zonec_main.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_bsad WHERE bukrs = gt_bsad-bukrs AND
                 belnr = gt_bsad-belnr AND gjahr = gt_bsad-gjahr.
            WHEN zonec_secondary.
              CLEAR :<lt_tab>.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_bsad WHERE bukrs = gt_bsad-bukrs AND
               belnr = gt_bsad-belnr AND gjahr = gt_bsad-gjahr .
          ENDCASE.

          CLEAR gt_key[].
          CLEAR gt_key.
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

          SORT gt_eventid_data_main BY main_key_val.
          LOOP AT gt_bsad INTO ls_bsad.
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_bsad-belnr.
              CASE gs_data_lake-priority .
                WHEN zonec_main
                  OR zonec_secondary
                  OR zonec_special.
                  gs_eventid_data-sec_key_val  = ls_bsad-belnr.
                  IF gs_data_lake-priority = zonec_main.
                    GET TIME STAMP FIELD lv_time_stamp.
                    CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                    lv_timestamp = lv_time_stamp.
                    gs_eventid_data-timestamp = lv_timestamp.
                  ENDIF.

                  IF gs_data_lake-priority NE zonec_main.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_bsad-belnr BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                  ENDIF.
                  APPEND gs_eventid_data TO gt_eventid_data.

              ENDCASE.
            ENDIF.
            gs_key-key = ls_bsad-belnr.
            APPEND gs_key TO gt_key.
          ENDLOOP.

          IF gs_data_lake-priority = zonec_main.
            gt_eventid_data_main[] =  gt_eventid_data[].
            SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
            DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          ENDIF.

          SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tab>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
            ENDIF.
            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
          ENDIF.

        ENDLOOP.
        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

      ENDWHILE.

      CLEAR: gt_bsad[].

    ENDIF.

    e_size    = gv_size.
    e_records = gv_records.

**          CLEAR gt_key[].
**          CLEAR gt_key.
**          LOOP AT gt_bsad INTO ls_bsad.
**            CONCATENATE ls_bsad-bukrs ls_bsad-belnr ls_bsad-gjahr INTO gs_key-key.
**            APPEND gs_key TO gt_key.
**          ENDLOOP.
**
**          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**            IF i_parameters-p_alias = abap_true.
**              CALL METHOD zoncl_json_document=>create_with_data_alias
**                EXPORTING
**                  data          = <lt_tab>
**                  alias         = gt_columns[]
**                  table         = gs_data_lake-tabname
**                RECEIVING
**                  json_document = json_data.
**            ELSE.
**              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**            ENDIF.
**            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**          ENDIF.
**
**        ENDLOOP.
**      ENDWHILE.
**
**      CLEAR: gt_bsad[].
**
**    ENDIF.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_acct_doc_supplier.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_bsik_all   TYPE STANDARD TABLE OF bsik,
      lt_bsak_all   TYPE STANDARD TABLE OF bsak,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string,
      lv_main       TYPE tabname.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_bukrs TYPE  zon_trsdsselopt,
          lt_lifnr TYPE  zon_trsdsselopt,
          lt_augdt TYPE  zon_trsdsselopt,
          lt_gjahr TYPE  zon_trsdsselopt,
          lt_belnr TYPE  zon_trsdsselopt,
          lt_budat TYPE  zon_trsdsselopt,
          lt_open  TYPE  zon_trsdsselopt.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.


    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_bukrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
        WHEN go_values->so_lifnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lifnr[] ).
        WHEN go_values->so_augdt.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_augdt[] ).
        WHEN go_values->so_gjahr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gjahr[] ).
        WHEN go_values->so_belnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_belnr[] ).
        WHEN go_values->so_budat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_budat[] ).
        WHEN go_values->so_open.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_open[] ).
      ENDCASE.
    ENDLOOP.
    DATA ls_open LIKE LINE OF lt_open.
    READ TABLE lt_open INTO ls_open INDEX 1.
    IF ls_open-low = zonec_x.
      lv_main = go_values->main_bsik.
    ELSE.
      lv_main = go_values->main_bsak.
    ENDIF.
    DELETE gt_data_lake WHERE priority = 1 AND tabname NE lv_main.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      IF lv_tab = go_values->main_bsik.
        CLEAR gt_bsik[].
        SELECT * FROM bsik INTO TABLE gt_bsik  WHERE bukrs IN lt_bukrs[] AND lifnr IN lt_lifnr[] AND augdt IN lt_augdt[]
          AND gjahr IN lt_gjahr[] AND belnr IN lt_belnr[] AND budat IN lt_budat[]. "#EC CI_NO_TRANSFORM
        IF lines( gt_bsik ) = 0.
          gv_error = abap_true.
        ENDIF.
      ELSE.
        CLEAR gt_bsak[].
        SELECT * FROM bsak INTO TABLE gt_bsak  WHERE bukrs IN lt_bukrs[] AND lifnr IN lt_lifnr[] AND augdt IN lt_augdt[]
          AND gjahr IN lt_gjahr[] AND belnr IN lt_belnr[] AND budat IN lt_budat[]. "#EC CI_NO_TRANSFORM
        IF lines( gt_bsak ) = 0.
          gv_error = abap_true.
        ENDIF.
      ENDIF.
    ENDIF.

*******************************************
*          OPEN ITEMS - bsik              *
*******************************************
    IF lv_main = go_values->main_bsik.
      lt_bsik_all[] = gt_bsik[].
      DATA lv_totall TYPE i.
      lv_totall = lines( lt_bsik_all ).
      lv_registros = lv_totall.
      WHILE lv_registros > 0 .

        CHECK gv_error = abap_false.
        lv_totall = lines( lt_bsik_all ).
        lv_registros = lv_totall.

        CLEAR gt_bsik[].
        DATA ls_bsik LIKE LINE OF lt_bsik_all.
        FIELD-SYMBOLS <lfs_bsik> TYPE bsik.
        LOOP AT lt_bsik_all INTO ls_bsik.
          APPEND INITIAL LINE TO gt_bsik ASSIGNING <lfs_bsik>.
          MOVE-CORRESPONDING ls_bsik TO <lfs_bsik>.
          DELETE TABLE lt_bsik_all FROM ls_bsik.
          lv_counter = lv_counter + 1.
          IF lv_counter = lv_max.
            EXIT.                                       "#EC CI_NOORDER
          ENDIF.
        ENDLOOP.
        lv_counter = 0.
        lv_registros = lines( lt_bsik_all ).

        LOOP AT gt_data_lake INTO gs_data_lake.
          lv_tab = gs_data_lake-tabname.
          me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

          CLEAR lr_itab.
          CREATE DATA lr_itab TYPE HANDLE go_tdescr.

          ASSIGN lr_itab->* TO <lt_tab>.
          CLEAR: lt_rfc_db_fld.
          DATA w_meta TYPE zonst_rfc_db_fld.
          DATA w_data TYPE rfc_db_fld.
          LOOP AT gs_metadata-metadata INTO w_meta.
            MOVE-CORRESPONDING w_meta TO w_data.
            APPEND w_data TO lt_rfc_db_fld.
          ENDLOOP.      .

*          MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
          me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

          CHECK gv_error = abap_false.

          lv_lines = lines( gt_bsik ).
          CHECK lv_lines > 0.

          CASE gs_data_lake-priority.
            WHEN zonec_main.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
                 FOR ALL ENTRIES IN gt_bsik WHERE bukrs = gt_bsik-bukrs AND
                 belnr = gt_bsik-belnr AND gjahr = gt_bsik-gjahr.
            WHEN zonec_secondary.
              CLEAR :<lt_tab>.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
               FOR ALL ENTRIES IN gt_bsik WHERE bukrs = gt_bsik-bukrs AND
               belnr = gt_bsik-belnr AND gjahr = gt_bsik-gjahr.
          ENDCASE.

          CLEAR gt_key[].
          CLEAR gt_key.
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

          SORT gt_eventid_data_main BY main_key_val.
          LOOP AT gt_bsik INTO ls_bsik.
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_bsik-belnr.
              CASE gs_data_lake-priority .
                WHEN zonec_main
                  OR zonec_secondary
                  OR zonec_special.
                  gs_eventid_data-sec_key_val  = ls_bsik-belnr.
                  IF gs_data_lake-priority = zonec_main.
                    GET TIME STAMP FIELD lv_time_stamp.
                    CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                    lv_timestamp = lv_time_stamp.
                    gs_eventid_data-timestamp = lv_timestamp.
                  ENDIF.

                  IF gs_data_lake-priority NE zonec_main.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_bsik-belnr BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                  ENDIF.
                  APPEND gs_eventid_data TO gt_eventid_data.

              ENDCASE.
            ENDIF.
            gs_key-key = ls_bsik-belnr.
            APPEND gs_key TO gt_key.
          ENDLOOP.

          IF gs_data_lake-priority = zonec_main.
            gt_eventid_data_main[] =  gt_eventid_data[].
            SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
            DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          ENDIF.

          SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tab>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
            ENDIF.
            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
          ENDIF.

        ENDLOOP.
        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

      ENDWHILE.

**          CLEAR gt_key[].
**          CLEAR gt_key.
**          LOOP AT gt_bsik INTO ls_bsik.
**            CONCATENATE ls_bsik-bukrs ls_bsik-belnr ls_bsik-gjahr INTO gs_key-key.
**            APPEND gs_key TO gt_key.
**          ENDLOOP.
**
**          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**            IF i_parameters-p_alias = abap_true.
**              CALL METHOD zoncl_json_document=>create_with_data_alias
**                EXPORTING
**                  data          = <lt_tab>
**                  alias         = gt_columns[]
**                  table         = gs_data_lake-tabname
**                RECEIVING
**                  json_document = json_data.
**            ELSE.
**              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**            ENDIF.
**            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**          ENDIF.
**
**        ENDLOOP.
**      ENDWHILE.

      CLEAR: gt_bsik[].
*******************************************
*          OPEN ITEMS - bsak              *
*******************************************
    ELSEIF lv_main = go_values->main_bsak.
      lt_bsak_all[] = gt_bsak[].
      lv_totall = lines( lt_bsak_all ).
      lv_registros = lv_totall.
      WHILE lv_registros > 0 .

        CHECK gv_error = abap_false.
        lv_totall = lines( lt_bsak_all ).
        lv_registros = lv_totall.

        CLEAR gt_bsak[].
        DATA ls_bsak LIKE LINE OF lt_bsak_all.
        FIELD-SYMBOLS <lfs_bsak> TYPE bsak.
        LOOP AT lt_bsak_all INTO ls_bsak.
          APPEND INITIAL LINE TO gt_bsak ASSIGNING <lfs_bsak>.
          MOVE-CORRESPONDING ls_bsak TO <lfs_bsak>.
          DELETE TABLE lt_bsak_all FROM ls_bsak.
          lv_counter = lv_counter + 1.
          IF lv_counter = lv_max.
            EXIT.                                       "#EC CI_NOORDER
          ENDIF.
        ENDLOOP.
        lv_counter = 0.
        lv_registros = lines( lt_bsak_all ).

        LOOP AT gt_data_lake INTO gs_data_lake.

          lv_tab = gs_data_lake-tabname.
          me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

          CLEAR lr_itab.
          CREATE DATA lr_itab TYPE HANDLE go_tdescr.

          ASSIGN lr_itab->* TO <lt_tab>.
          CLEAR: lt_rfc_db_fld.
          LOOP AT gs_metadata-metadata INTO w_meta.
            MOVE-CORRESPONDING w_meta TO w_data.
            APPEND w_data TO lt_rfc_db_fld.
          ENDLOOP.      .
*          MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

          me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

          CHECK gv_error = abap_false.

          lv_lines = lines( gt_bsak ).
          CHECK lv_lines > 0.

          CASE gs_data_lake-priority.
            WHEN zonec_main.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_bsak WHERE bukrs = gt_bsak-bukrs AND
                 belnr = gt_bsak-belnr AND gjahr = gt_bsak-gjahr.
            WHEN zonec_secondary.
              CLEAR :<lt_tab>.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_bsak WHERE bukrs = gt_bsak-bukrs AND
               belnr = gt_bsak-belnr AND gjahr = gt_bsak-gjahr.
          ENDCASE.

          CLEAR gt_key[].
          CLEAR gt_key.
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

          SORT gt_eventid_data_main BY main_key_val.
          LOOP AT gt_bsak INTO ls_bsak.
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_bsak-belnr.
              CASE gs_data_lake-priority .
                WHEN zonec_main
                  OR zonec_secondary
                  OR zonec_special.
                  gs_eventid_data-sec_key_val  = ls_bsak-belnr.
                  IF gs_data_lake-priority = zonec_main.
                    GET TIME STAMP FIELD lv_time_stamp.
                    CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                    lv_timestamp = lv_time_stamp.
                    gs_eventid_data-timestamp = lv_timestamp.
                  ENDIF.

                  IF gs_data_lake-priority NE zonec_main.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_bsak-belnr BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                  ENDIF.
                  APPEND gs_eventid_data TO gt_eventid_data.

              ENDCASE.
            ENDIF.
            gs_key-key = ls_bsak-belnr.
            APPEND gs_key TO gt_key.
          ENDLOOP.

          IF gs_data_lake-priority = zonec_main.
            gt_eventid_data_main[] =  gt_eventid_data[].
            SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
            DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          ENDIF.

          SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tab>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
            ENDIF.
            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
          ENDIF.

        ENDLOOP.
        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

      ENDWHILE.

      CLEAR: gt_bsak[].

    ENDIF.


    e_size    = gv_size.
    e_records = gv_records.

**          CLEAR gt_key[].
**          CLEAR gt_key.
**          LOOP AT gt_bsak INTO ls_bsak.
**            CONCATENATE ls_bsak-bukrs ls_bsak-belnr ls_bsak-gjahr INTO gs_key-key.
**            APPEND gs_key TO gt_key.
**          ENDLOOP.
**
**          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**            IF i_parameters-p_alias = abap_true.
**              CALL METHOD zoncl_json_document=>create_with_data_alias
**                EXPORTING
**                  data          = <lt_tab>
**                  alias         = gt_columns[]
**                  table         = gs_data_lake-tabname
**                RECEIVING
**                  json_document = json_data.
**            ELSE.
**              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**            ENDIF.
**            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**          ENDIF.
**
**        ENDLOOP.
**      ENDWHILE.
**
**      CLEAR: gt_bsak[].
**
**    ENDIF.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.
**
  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_any.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lr_itab_all   TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30.


    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA: ls_opt    TYPE  zon_strsdsselopt.

    DATA: lv_offset    TYPE i,
          lv_limit     TYPE i,
          lv_norecords TYPE i.

    DATA: lv_counter TYPE i.
    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>     TYPE table,
      <lt_tab_all> TYPE table,
      <lv_fldval>  TYPE any,
      <lv_value>   TYPE any,
      <ls_rfc>     TYPE rfc_db_fld.

    DATA:
      ls_where     TYPE zonec_ty_clause.

    lv_max = i_conf-no_registros.
    ls_where = gv_query.

    lv_tab = i_parameters-p_table.
    gs_data_lake-tabname = lv_tab.

    SELECT *
      INTO TABLE gt_columns
      FROM zonta_dl_columns
      WHERE tabname = i_parameters-p_table
      .
    SORT gt_columns BY tabname fldname.

    me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

    CLEAR lr_itab.
    CREATE DATA lr_itab TYPE HANDLE go_tdescr.
    CREATE DATA lr_itab_all TYPE HANDLE go_tdescr.

    ASSIGN lr_itab->* TO <lt_tab>.
    CLEAR: lt_rfc_db_fld[].

*    MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
    LOOP AT gs_metadata-metadata INTO ls_meta.
      APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
      MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
    ENDLOOP.

    me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

    ls_where-line = gv_query.
    APPEND ls_where TO lt_where.

    TRY.
        DATA: lo_dyn_sql TYPE REF TO cx_sy_dynamic_osql_semantics.
        SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (lv_tab) WHERE (lt_where)  .
      CATCH cx_sy_dynamic_osql_error.
        MESSAGE `Wrong WHERE condition!` TYPE 'I'.
    ENDTRY.

    ASSIGN lr_itab_all->* TO <lt_tab_all>.
    <lt_tab_all> = <lt_tab>.

    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( <lt_tab_all> ).

    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( <lt_tab_all> ).
      lv_registros = lv_totall.

      CLEAR <lt_tab>.

      FIELD-SYMBOLS <lfs_tab> TYPE any.
      LOOP AT <lt_tab_all> ASSIGNING <lv_fldval>.
        APPEND INITIAL LINE TO <lt_tab> ASSIGNING <lfs_tab>.
        MOVE-CORRESPONDING <lv_fldval> TO <lfs_tab>.
        DELETE TABLE <lt_tab_all> FROM <lv_fldval>.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.
        ENDIF.
      ENDLOOP.

      CLEAR gt_key[].

      DATA ls_metaall TYPE zonst_metadata.
      LOOP AT <lt_tab> ASSIGNING  <lv_fldval>.
        CLEAR: lv_key, ls_metaall.

        READ TABLE gt_metadata_all INTO ls_metaall INDEX 1.
        IF sy-subrc = 0.
          LOOP AT ls_metaall-metadata INTO ls_meta WHERE keyflag = 'X'.
            ASSIGN COMPONENT ls_meta-fieldname OF STRUCTURE <lv_fldval> TO <lv_value>.
            IF <lv_value> IS ASSIGNED.
              CONCATENATE lv_key <lv_value> INTO lv_key.
            ENDIF.
          ENDLOOP.
          gs_key-key = lv_key.
          APPEND gs_key TO gt_key.
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( <lt_tab_all> ).

      IF me->gv_eventid_active = abap_true.
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        APPEND gs_eventid_data TO gt_eventid_data.
      ENDIF.

      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
        IF i_parameters-p_alias = abap_true.
          CALL METHOD zoncl_json_document=>create_with_data_alias
            EXPORTING
              data          = <lt_tab>
              alias         = gt_columns[]
              table         = gs_data_lake-tabname
              eventid_data  = gt_eventid_data[]
            RECEIVING
              json_document = json_data.
        ELSE.
          json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
        ENDIF.
        me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
      ENDIF.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR gt_return[].

    ENDWHILE.

    CLEAR gs_metadata.
    CLEAR gt_metadata[].

    e_size    = gv_size.
    e_records = gv_records.

**      lv_counter = 0.
**      lv_registros = lines( <lt_tab_all> ).
**      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**        IF i_parameters-p_alias = abap_true.
**          CALL METHOD zoncl_json_document=>create_with_data_alias
**            EXPORTING
**              data          = <lt_tab>
**              alias         = gt_columns[]
**              table         = gs_data_lake-tabname
**            RECEIVING
**              json_document = json_data.
**        ELSE.
**          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**        ENDIF.
**        me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**      ENDIF.
**
**    ENDWHILE.
**
**    CLEAR gs_metadata.
**    CLEAR gt_metadata[].
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.
**
  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD SEND_BILL_OF_MATERIALS.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_stpo_all   TYPE STANDARD TABLE OF stpo,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE ZONST_EVENTID_DATA.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_matnr TYPE  zon_trsdsselopt,
          lt_werks TYPE  zon_trsdsselopt,
          lt_stlan TYPE  zon_trsdsselopt,
          lt_stlnr TYPE  zon_trsdsselopt,
          lt_stlal TYPE  zon_trsdsselopt,
          lt_andat TYPE  zon_trsdsselopt,
          lt_datuv TYPE  zon_trsdsselopt.


    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.

    DATA LS_OBJ TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_matnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matnr[] ).
        WHEN go_values->so_werks.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
        WHEN go_values->so_stlan.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_stlan[] ).
        WHEN go_values->so_stlnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_stlnr[] ).
        WHEN go_values->so_stlal.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_stlal[] ).
        WHEN go_values->so_andat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_andat[] ).
        WHEN go_values->so_datuv.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_datuv[] ).
      ENDCASE.
    ENDLOOP.


    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_stpo[].


      IF NOT lt_matnr[] IS INITIAL OR NOT lt_werks[] IS INITIAL
      OR NOT lt_stlan[] IS INITIAL OR NOT lt_stlnr[] IS INITIAL
      OR NOT lt_stlal[] IS INITIAL.
        types: BEGIN OF ty_stlnr,
                 stlnr TYPE STNUM,
               END OF ty_stlnr.
        data lt_mast TYPE TABLE OF ty_stlnr.

        SELECT stlnr FROM mast
          INTO TABLE lt_mast
          WHERE matnr IN lt_matnr[]
            AND werks IN lt_werks[]
            AND stlan IN lt_stlan[]
            AND stlnr IN lt_stlnr[]
            AND stlal IN lt_stlal[].
        IF sy-subrc = 0.
          SELECT * FROM stpo
            INTO TABLE gt_stpo
            FOR ALL ENTRIES IN lt_mast
            WHERE stlnr = lt_mast-stlnr
             AND  andat IN lt_andat[]
             AND  datuv IN lt_datuv[].  "#EC CI_NO_TRANSFORM
        ENDIF.
      ELSE.
        SELECT * FROM stpo
          INTO TABLE gt_stpo
          WHERE stlnr IN lt_stlnr
           AND  andat IN lt_andat[]
           AND  datuv IN lt_datuv[].  "#EC CI_NO_TRANSFORM
      ENDIF.

      IF lines( gt_stpo ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_stpo_all[] = gt_stpo[].
    DATA lv_totall type i.
    lv_totall = lines( lt_stpo_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_stpo_all ).
      lv_registros = lv_totall.

      CLEAR gt_stpo[].
      DATA ls_stpo like LINE OF lt_stpo_all .
      FIELD-SYMBOLS <lfs_stpo> TYPE stpo.
      LOOP AT lt_stpo_all INTO ls_stpo.
        APPEND INITIAL LINE TO gt_stpo ASSIGNING <lfs_stpo>.
        MOVE-CORRESPONDING ls_stpo TO <lfs_stpo>.
        DELETE TABLE lt_stpo_all FROM ls_stpo.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_stpo_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld.
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_stpo ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_stpo WHERE stlnr = gt_stpo-stlnr.
          WHEN zonec_secondary.
            CLEAR :<lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_stpo WHERE stlnr = gt_stpo-stlnr.
            ELSE.
              lv_where = ' = gt_stpo-stlnr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_stpo WHERE (lv_where).
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gt_key.
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_stpo INTO ls_stpo.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_stpo-stlnr.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_stpo-stlnr.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_stpo-stlnr BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_stpo-stlnr.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab>  eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    CLEAR: gt_stpo[].
    e_size    = gv_size.
    e_records = gv_records.


**        CLEAR gt_key[].
**        CLEAR gt_key.
**        LOOP AT gt_stpo INTO ls_stpo.
**          gs_key-key = ls_stpo-stlnr.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**    ENDWHILE.
**
**    CLEAR: gt_stpo[].
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD SEND_COST_CENTER.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_csks_all   TYPE STANDARD TABLE OF csks,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE ZONST_EVENTID_DATA.

    lv_tz = sy-tzone.

    DATA: rl_kostl TYPE RANGE OF kostl.
    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_kokrs TYPE  zon_trsdsselopt,
          lt_kostl TYPE  zon_trsdsselopt,
          lt_datbi TYPE  zon_trsdsselopt,
          lt_spras TYPE  zon_trsdsselopt.

    DATA: lv_counter TYPE i.
    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.
    lv_where = ' = gt_csks-kostl '.

    SELECT *
        INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj type zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_kokrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kokrs[] ).
        WHEN go_values->so_kostl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kostl[] ).
        WHEN go_values->so_datbi.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_datbi[] ).
        WHEN go_values->so_spras.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spras[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.

      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_csks[].
      SELECT *   INTO TABLE gt_csks FROM csks  WHERE kokrs IN lt_kokrs[] AND kostl IN lt_kostl[] AND datbi IN lt_datbi[].  "#EC CI_NO_TRANSFORM
      IF lines( gt_csks ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_csks_all[] = gt_csks[].
    DATA lv_totall type i.
    lv_totall = lines( lt_csks_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_csks_all ).
      lv_registros = lv_totall.

      CLEAR gt_csks[].
      data ls_csks like LINE OF lt_csks_all.
      FIELD-SYMBOLS <lfs_csks> type csks.
      LOOP AT lt_csks_all INTO ls_csks.
        APPEND INITIAL LINE TO gt_csks ASSIGNING <lfs_csks>.
        MOVE-CORRESPONDING ls_csks TO <lfs_csks>.
        DELETE TABLE lt_csks_all FROM ls_csks.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_csks_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_csks ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            CLEAR <lt_tab>.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_csks WHERE kostl = gt_csks-kostl .
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields)   INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_csks WHERE kostl = gt_csks-kostl.
            ELSE.
              lv_where = ' = gt_csks-kostl '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_csks WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF lv_fields CS 'SPRAS'.
              lv_where = 'spras not in lt_spras[]'.
              DELETE <lt_tab> WHERE (lv_where).
            ENDIF.
        ENDCASE.

      CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_csks INTO ls_csks.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_csks-kostl.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_csks-kostl.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_csks-kostl BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_csks-kostl.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      CLEAR gt_csks[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        LOOP AT gt_csks INTO ls_csks.
**          gs_key-key = ls_csks-kostl.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**      ENDLOOP.
**      CLEAR gt_csks[].
**
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.
**

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_customer.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_kna1_all   TYPE STANDARD TABLE OF kna1,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.


    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    TYPES: BEGIN OF st_knvv,
             kunnr TYPE kunnr,
           END OF st_knvv.
    DATA: lt_knvv TYPE STANDARD TABLE OF st_knvv.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_kunnr TYPE  zon_trsdsselopt,
          lt_vkorg TYPE  zon_trsdsselopt,
          lt_vtweg TYPE  zon_trsdsselopt,
          lt_spart TYPE  zon_trsdsselopt.

    DATA: lv_counter TYPE i.
    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.


    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.

      SORT gt_columns BY tabname fldname.
    ENDIF.

    DATA: ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.


    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_kunnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kunnr[] ).
        WHEN go_values->so_vkorg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vkorg[] ).
        WHEN go_values->so_vtweg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vtweg[] ).
        WHEN go_values->so_spart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spart[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR lt_rfc_db_fld[].
      CLEAR gt_kna1[].
      IF NOT lt_vkorg[] IS INITIAL OR NOT lt_vtweg[] IS INITIAL OR NOT lt_spart[] IS INITIAL.

        SELECT kunnr  FROM knvv
          INTO TABLE  lt_knvv
          WHERE kunnr IN lt_kunnr
          AND vtweg IN lt_vtweg[]
          AND vkorg IN lt_vkorg[]
          AND spart IN lt_spart[].

        IF sy-subrc = 0.
          SELECT *  FROM kna1                      "#EC CI_NO_TRANSFORM
            INTO TABLE gt_kna1
           FOR ALL ENTRIES IN lt_knvv
            WHERE kunnr = lt_knvv-kunnr.

        ENDIF.
      ELSE.
        SELECT * INTO TABLE gt_kna1  FROM kna1  WHERE kunnr IN lt_kunnr .
      ENDIF.
      IF lines( gt_kna1 ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_kna1_all[] = gt_kna1[].
    DATA: lv_totall TYPE i.
    lv_totall = lines( lt_kna1_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_kna1_all ).
      lv_registros = lv_totall.

      CLEAR gt_kna1[].

      FIELD-SYMBOLS: <lfs_kna1> TYPE kna1.
      DATA: ls_kna1 TYPE kna1.
      LOOP AT lt_kna1_all INTO ls_kna1.
        APPEND INITIAL LINE TO gt_kna1 ASSIGNING <lfs_kna1>.
        MOVE-CORRESPONDING ls_kna1 TO <lfs_kna1>.
        DELETE TABLE lt_kna1_all FROM ls_kna1.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_kna1_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR lt_rfc_db_fld[].

        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_kna1 ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main .
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE kunnr = gt_kna1-kunnr .
          WHEN zonec_secondary.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE kunnr = gt_kna1-kunnr  .
            ELSE.
              lv_where = ' = gt_kna1-kunnr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE (lv_where)  .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.

          WHEN zonec_address.
            CLEAR <lt_tab>.
            IF lines( gt_kna1 ) > 0.
              SELECT (lv_fields)
                INTO CORRESPONDING FIELDS OF TABLE <lt_tab>
                FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_kna1
                WHERE addrnumber = gt_kna1-adrnr.
            ENDIF.
          WHEN OTHERS.
        ENDCASE.

        CLEAR gt_key[].

        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_kna1 INTO ls_kna1.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_kna1-kunnr.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_kna1-kunnr BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_address.
                gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                gs_eventid_data-sec_key_val  = ls_kna1-adrnr.
                me->add_eventid_data( ).

            ENDCASE.
          ENDIF.
          gs_key-key = ls_kna1-kunnr.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab>  eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_kna1[].
    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        LOOP AT gt_kna1 INTO ls_kna1.
**          gs_key-key = ls_kna1-kunnr.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**      ENDLOOP.
**      CLEAR gt_kna1[].
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_customer_kdoc.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lv_tab2       TYPE dd02l-tabname,
      lt_kna1_all   TYPE STANDARD TABLE OF kna1,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string,
      lr_itabt      TYPE REF TO data,
      lv_jsont      TYPE string,
      lv_ind        TYPE sy-index,
      lt_alias      TYPE STANDARD TABLE OF zonta_dl_alias,
      ls_alias      TYPE zonta_dl_alias.


    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA:          lv_exist TYPE boolean.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.



    DATA: lv_len      TYPE i,
          lv_segmentt TYPE string,
          lv_segment  TYPE string.

    FIELD-SYMBOLS:
           <fs_kdoc>  TYPE zonst_kdoc_base.

    DATA: ls_child TYPE zonta_kdoc_cust,
          lt_child TYPE STANDARD TABLE OF zonta_kdoc_cust,
          lt_kdoc  TYPE zontt_kdoc_base,
          lt_metak TYPE zontt_kdoc_base,
          ls_kdoc  TYPE zonst_kdoc_base,
          ls_metak TYPE zonst_kdoc_base.


    FIELD-SYMBOLS: <fs_child> TYPE zonta_kdoc_cust.
    TYPES: BEGIN OF st_knvv,
             kunnr TYPE kunnr,
           END OF st_knvv.
    DATA: lt_knvv TYPE STANDARD TABLE OF st_knvv.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_kunnr TYPE  zon_trsdsselopt,
          lt_vkorg TYPE  zon_trsdsselopt,
          lt_vtweg TYPE  zon_trsdsselopt,
          lt_spart TYPE  zon_trsdsselopt.


    DATA lv_skip   TYPE boolean.
    DATA ls_inob   TYPE inob.
    DATA lv_index  TYPE i.
    DATA lv_total_lines TYPE i.

    DATA: lv_counter TYPE i.
    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lt_tabt>   TYPE table,
      <lt_send>   TYPE table,
      <ls_tab>    TYPE any,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld,
      <fs_struct> TYPE any,
      <lv_value>  TYPE any,
      <ls_send>   TYPE any.



    lv_max = i_conf-no_registros.
    lv_where = ' = gt_mara-matnr '.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.


    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.

      SORT gt_columns BY tabname fldname.

      SELECT *
        INTO TABLE lt_alias
        FROM zonta_dl_alias
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
    ENDIF.

    DATA: lv_keep TYPE boolean.

*****************+READ KDOC structure
    DATA: lt_idoc     TYPE STANDARD TABLE OF zonta_kdoc_cust,
          lt_idoc_all TYPE STANDARD TABLE OF zonta_kdoc_cust,
          ls_idoc     TYPE zonta_kdoc_cust.

    SELECT *
      INTO TABLE lt_idoc
      FROM zonta_kdoc_cust
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.
    SORT lt_idoc BY klevel.

    SELECT *
      INTO TABLE gt_data_lake
      FROM zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl.                       "'BUS1001'.
    SORT gt_data_lake BY priority.

    DATA: ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.


    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_kunnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kunnr[] ).
        WHEN go_values->so_vkorg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vkorg[] ).
        WHEN go_values->so_vtweg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vtweg[] ).
        WHEN go_values->so_spart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spart[] ).
      ENDCASE.
    ENDLOOP.


    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR lt_rfc_db_fld[].
      CLEAR gt_kna1[].
      IF NOT lt_vkorg[] IS INITIAL OR NOT lt_vtweg[] IS INITIAL OR NOT lt_spart[] IS INITIAL.

        SELECT kunnr  FROM knvv
          INTO TABLE  lt_knvv
          WHERE kunnr IN lt_kunnr
          AND vtweg IN lt_vtweg[]
          AND vkorg IN lt_vkorg[]
          AND spart IN lt_spart[].

        IF sy-subrc = 0.
          SELECT *  FROM kna1                      "#EC CI_NO_TRANSFORM
            INTO TABLE gt_kna1
           FOR ALL ENTRIES IN lt_knvv
            WHERE kunnr = lt_knvv-kunnr.

        ENDIF.
      ELSE.
        SELECT * INTO TABLE gt_kna1  FROM kna1  WHERE kunnr IN lt_kunnr .
      ENDIF.
      IF lines( gt_kna1 ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_kna1_all[] = gt_kna1[].
    DATA: lv_totall TYPE i.
    lv_totall = lines( lt_kna1_all ).
    lv_registros = lv_totall.
*    WHILE lv_registros > 0 .


* Build Metadata for all needed tables.
    SORT lt_alias BY tabname.
    LOOP AT gt_data_lake INTO gs_data_lake.
      lv_tab = gs_data_lake-tabname.
      me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
      me->prepare_kdoc_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
      REPLACE   '{ "itab"' IN  gv_json WITH space.
*      REPLACE  ' : ["table"' IN gv_json WITH '{"table"'.
      REPLACE ': [{"table"' IN gv_json WITH  '{"table"'.
      REPLACE   ',"" : []}] ' IN  gv_json WITH space.
      APPEND INITIAL LINE TO lt_kdoc ASSIGNING <fs_kdoc>.
      READ TABLE lt_alias INTO ls_alias WITH KEY tabname = gs_data_lake-tabname BINARY SEARCH.
      IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
        <fs_kdoc>-alias        = ls_alias-alias_name.
      ENDIF.
      <fs_kdoc>-tabname        = gs_data_lake-tabname.
      <fs_kdoc>-json_metadata  = gv_json.
    ENDLOOP.

* Create JSON with Metatada info
    CLEAR gv_json_metadata.
    gv_json_metadata = '{"CUSTOMER_KDOC": [{ "metadata": ['.
    CLEAR lv_index.
    lt_idoc_all[] = lt_idoc[].
    SORT lt_kdoc BY tabname.
    lv_exist = abap_false.
    LOOP AT lt_idoc INTO ls_idoc.
      CLEAR ls_kdoc.
      READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
      IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
        lv_tab = ls_alias-alias_name.
      ELSE.
        lv_tab = ls_idoc-tabname.
      ENDIF.

      IF ls_idoc-klevel = 1.
        READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
        IF sy-subrc = 0.
          gv_json = ls_kdoc-json_metadata.
        ENDIF.
        CONCATENATE gv_json_metadata '{ "' lv_tab '": [' INTO gv_json_metadata.
        CONCATENATE gv_json_metadata gv_json ',' INTO gv_json_metadata.

      ELSE.
        lv_index = 0.
        LOOP AT lt_idoc INTO ls_child WHERE parent_tabname = ls_idoc-tabname.
          lv_index = lv_index + 1.
          IF lv_index = 1.
            APPEND INITIAL LINE TO lt_child ASSIGNING <fs_child>.
            MOVE-CORRESPONDING ls_idoc TO <fs_child>.
          ENDIF.
          APPEND INITIAL LINE TO lt_child ASSIGNING <fs_child>.
          MOVE-CORRESPONDING ls_child TO <fs_child>.
          lv_exist = abap_true.
        ENDLOOP.
        IF lv_exist = abap_false.  "No child
          READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
          IF sy-subrc = 0.
            gv_json = ls_kdoc-json_metadata.
          ELSE.
            CONCATENATE '{ "table" :"' lv_tab '", "itab" : [] }' INTO gv_json.
          ENDIF.
          CONCATENATE gv_json_metadata gv_json ',' INTO gv_json_metadata.
        ELSE.  "child node
          lv_exist = abap_false.
*          READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
*          IF sy-subrc = 0.
          CONCATENATE gv_json_metadata '{"' lv_tab '": [' INTO gv_json_metadata.
*          ELSE.
*            CONCATENATE gv_json_metadata '{"' ls_idoc-tabname '": [' INTO gv_json_metadata.
*          ENDIF.
          lv_total_lines = lines( lt_child ).
          lv_index = 0.
          LOOP AT lt_child INTO ls_child.
            lv_index = lv_index + 1.
            READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_child-tabname BINARY SEARCH.
            IF sy-subrc = 0.
              gv_json = ls_kdoc-json_metadata.
            ELSE.
              CONCATENATE '{ "table" :"' lv_tab '", "itab" : [] }' INTO gv_json.
            ENDIF.
            IF lv_index < lv_total_lines.
              CONCATENATE gv_json_metadata gv_json ',' INTO gv_json_metadata.
            ELSE.
              CONCATENATE gv_json_metadata gv_json ']},' INTO gv_json_metadata.
            ENDIF.
            DELETE lt_idoc WHERE tabname = ls_child-tabname AND parent_tabname = ls_child-parent_tabname.
          ENDLOOP.
          CLEAR lt_child[].

        ENDIF.
      ENDIF.
      CLEAR lt_child[].
      DELETE lt_idoc WHERE tabname = ls_idoc-tabname AND parent_tabname = ls_idoc-parent_tabname.
    ENDLOOP.
    lv_segmentt = gv_json_metadata.
    lv_len = strlen( lv_segmentt ).
    lv_len = lv_len - 1.
    lv_segment = lv_segmentt+lv_len(1).
    IF lv_segment = ','.
      REPLACE REGEX ',$' IN gv_json_metadata WITH space.
    ENDIF.
    CONCATENATE gv_json_metadata ']}]},'  INTO gv_json_metadata.
* End of METADATA



**** Read DATA
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_kna1_all ).
      lv_registros = lv_totall.

      CLEAR gt_kna1[].

      FIELD-SYMBOLS: <lfs_kna1> TYPE kna1.
      DATA: ls_kna1 TYPE kna1.
      LOOP AT lt_kna1_all INTO ls_kna1.
        APPEND INITIAL LINE TO gt_kna1 ASSIGNING <lfs_kna1>.
        MOVE-CORRESPONDING ls_kna1 TO <lfs_kna1>.
        DELETE TABLE lt_kna1_all FROM ls_kna1.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_kna1_all ).

      CLEAR lt_kdoc[].
      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_kna1 ).
        CHECK lv_lines > 0.

        lv_skip = abap_false.
        CASE gs_data_lake-priority.
          WHEN zonec_main .
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE kunnr = gt_kna1-kunnr .
          WHEN zonec_secondary.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE kunnr = gt_kna1-kunnr  .
            ELSE.
              lv_where = ' = gt_kna1-kunnr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE (lv_where)  .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.

          WHEN zonec_address.
            CLEAR <lt_tab>.
            IF lines( gt_kna1 ) > 0.
              SELECT (lv_fields)
                INTO CORRESPONDING FIELDS OF TABLE <lt_tab>
                FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_kna1
                WHERE addrnumber = gt_kna1-adrnr.
            ENDIF.
          WHEN OTHERS.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_kna1 INTO ls_kna1.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_kna1-kunnr.
            gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
            GET TIME STAMP FIELD lv_time_stamp.
            CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
            lv_timestamp = lv_time_stamp.
            gs_eventid_data-timestamp = lv_timestamp.
            APPEND gs_eventid_data TO gt_eventid_data.
          ENDIF.
          gs_key-key = ls_kna1-kunnr.
          APPEND gs_key TO gt_key.


          CLEAR lr_itabt.
          CREATE DATA lr_itabt TYPE HANDLE go_tdescr.
          ASSIGN lr_itabt->* TO <lt_tabt>.

          LOOP AT <lt_tab> ASSIGNING <fs_struct>.
            ASSIGN COMPONENT 'KUNNR' OF STRUCTURE <fs_struct> TO <lv_value>.
            IF <lv_value> IS ASSIGNED AND <lv_value> = ls_kna1-kunnr.
              APPEND INITIAL LINE TO <lt_tabt> ASSIGNING <ls_send>.
              <ls_send> = <fs_struct>.
            ENDIF.
          ENDLOOP.

          IF gv_error_no_data = abap_false AND <lt_tabt> IS ASSIGNED AND NOT <lt_tabt> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tabt>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tabt> eventid_data = gt_eventid_data[] ).
            ENDIF.
            APPEND INITIAL LINE TO lt_kdoc ASSIGNING <fs_kdoc>.
            READ TABLE lt_alias INTO ls_alias WITH KEY tabname = gs_data_lake-tabname BINARY SEARCH.
            IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
              <fs_kdoc>-alias        = ls_alias-alias_name.
              lv_tab = <fs_kdoc>-alias.
            ENDIF.
            <fs_kdoc>-tabname        = gs_data_lake-tabname.
            IF lv_tab IS INITIAL.
              lv_tab = <fs_kdoc>-tabname.
            ENDIF.
*            <fs_kdoc>-json_data      = json_data->get_json_string( ).
            CONCATENATE '{ "table" :"' lv_tab '",' INTO gv_json.
            CALL METHOD json_data->get_json_string
              IMPORTING
                e_json = lv_jsont.
            REPLACE FIRST OCCURRENCE OF '{' IN lv_jsont WITH space.
            CONCATENATE gv_json lv_jsont INTO <fs_kdoc>-json_data.
            <fs_kdoc>-key            = ls_kna1-kunnr.

*          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
*          me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
*          CLEAR gt_return[].
          ENDIF.
        ENDLOOP.
      ENDLOOP.


* Create JSON with data info
      CLEAR gv_json_data.
      gv_json_data = '{ "data": ['.
      CLEAR lv_index.
      lt_idoc[] = lt_idoc_all[].
      SORT lt_kdoc BY tabname key.

      LOOP AT gt_kna1 INTO ls_kna1.

        lv_exist = abap_false.
        lt_idoc[] = lt_idoc_all[].
        LOOP AT lt_idoc INTO ls_idoc.
          CLEAR ls_kdoc.
          READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
          IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
            lv_tab = ls_alias-alias_name.
          ELSE.
            lv_tab = ls_idoc-tabname.
          ENDIF.
          IF ls_idoc-klevel = 1.
            READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname key = ls_kna1-kunnr BINARY SEARCH.
            IF sy-subrc = 0.
              gv_json = ls_kdoc-json_data.
            ELSE.
              CONCATENATE '{ "table" :"' lv_tab '", "itab" : [] }' INTO gv_json.
            ENDIF.
            CONCATENATE gv_json_data '{ "' lv_tab '": [' INTO gv_json_data.
            CONCATENATE gv_json_data gv_json ',' INTO gv_json_data.

          ELSE.
            lv_index = 0.
            LOOP AT lt_idoc INTO ls_child WHERE parent_tabname = ls_idoc-tabname.
              lv_index = lv_index + 1.
              IF lv_index = 1.
                APPEND  INITIAL LINE TO lt_child ASSIGNING <fs_child>.
                MOVE-CORRESPONDING ls_idoc TO <fs_child>.
              ENDIF.
              APPEND INITIAL LINE TO lt_child ASSIGNING <fs_child>.
              MOVE-CORRESPONDING ls_child TO <fs_child>.
              lv_exist = abap_true.
            ENDLOOP.
            IF lv_exist = abap_false.  "No child
              READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname key = ls_kna1-kunnr BINARY SEARCH.
              IF sy-subrc = 0.
                gv_json = ls_kdoc-json_data.
              ELSE.
                CONCATENATE '{ "table" :"' lv_tab '", "itab" : [] }' INTO gv_json.
              ENDIF.
              CONCATENATE gv_json_data gv_json ',' INTO gv_json_data.
            ELSE.  "child node
              lv_exist = abap_false.
*              READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
*              IF sy-subrc = 0.
              CONCATENATE gv_json_data '{"' lv_tab '": [' INTO gv_json_data.
*              ELSE.
*                CONCATENATE gv_json_data '{"' ls_idoc-tabname '": [' INTO gv_json_data.
*              ENDIF.
              lv_total_lines = lines( lt_child ).
              lv_index = 0.
              LOOP AT lt_child INTO ls_child.
                lv_index = lv_index + 1.
                READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_child-tabname key = ls_kna1-kunnr BINARY SEARCH.
                IF sy-subrc = 0.
                  gv_json = ls_kdoc-json_data.
                ELSE.
*                    gv_json = '{}'.
                  READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_child-tabname.
                  IF sy-subrc = 0.
                    lv_tab2 = ls_alias-alias_name.
                  ELSE.
                    lv_tab2 = ls_child-tabname.
                  ENDIF.
                  CONCATENATE '{ "table" :"' lv_tab2 '", "itab" : [] }' INTO gv_json.
                ENDIF.
                IF lv_index < lv_total_lines.
                  CONCATENATE gv_json_data gv_json ',' INTO gv_json_data.
                ELSE.
                  CONCATENATE gv_json_data gv_json ']},' INTO gv_json_data.
                ENDIF.
                DELETE lt_idoc WHERE tabname = ls_child-tabname AND parent_tabname = ls_child-parent_tabname.
              ENDLOOP.
              CLEAR lt_child[].
            ENDIF.
          ENDIF.
          CLEAR lt_child[].
          DELETE lt_idoc WHERE tabname = ls_idoc-tabname AND parent_tabname = ls_idoc-parent_tabname.
        ENDLOOP.
        lv_segmentt = gv_json_data.
        lv_len = strlen( lv_segmentt ).
        lv_len = lv_len - 1.
        lv_segment = lv_segmentt+lv_len(1).
        IF lv_segment = ','.
          REPLACE REGEX ',$' IN gv_json_data WITH space.
        ENDIF.

        CONCATENATE gv_json_data ']},' INTO gv_json_data.

      ENDLOOP.
      lv_segmentt = gv_json_data.
      lv_len = strlen( lv_segmentt ).
      lv_len = lv_len - 1.
      lv_segment = lv_segmentt+lv_len(1).
      IF lv_segment = ','.
        REPLACE REGEX ',$' IN gv_json_data WITH space.
      ENDIF.
*      CONCATENATE gv_json_data ']]}}'  INTO gv_json_data.
      CONCATENATE gv_json_data ']}]}' INTO gv_json_data.
* End of DATA

      IF gv_json_metadata IS NOT INITIAL AND
         gv_json_data IS NOT INITIAL.
        CONCATENATE gv_json_metadata gv_json_data INTO gv_json_whole.
      ENDIF.

      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_kna1[].
      CLEAR: gv_json_whole,  gv_json_data." gv_json_metadata.
    ENDWHILE.

    e_size    = gv_size.

    e_size    = gv_size.
    e_records = gv_records.


  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_deleted_data.


    DATA: lt_data       TYPE TABLE OF string,
          ls_data       TYPE  string,
          lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
          ls_rfc_db_fld TYPE rfc_db_fld,
          lr_itab       TYPE REF TO data,
          lr_itab_all   TYPE REF TO data,
          lv_tab        TYPE dd02l-tabname,
          ls_datas      TYPE zonst_data,
          lv_lines      TYPE i,
          json_doc      TYPE REF TO zoncl_json_document,
          json_data     TYPE REF TO zoncl_json_document,
          lv_size       TYPE zonde_num30,
          lv_key        TYPE string,
          lv_fields     TYPE string.

    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata,
          ls_columns LIKE LINE OF gt_columns.

    DATA: lv_counter TYPE i.
    FIELD-SYMBOLS:
      <lt_tab>     TYPE table,
      <lt_tab_all> TYPE table,
      <ls_tab>     TYPE any,
      <lv_fldval>  TYPE any,
      <ls_rfc>     TYPE rfc_db_fld.

    gv_deletion = abap_true.

    lv_tab = gs_data_lake-tabname = i_parameters-p_table.
    CLEAR gt_columns[].
    SELECT *
      INTO TABLE gt_columns
      FROM zonta_dl_columns
      WHERE tabname = gs_data_lake-tabname.

    SORT gt_columns BY tabname fldname.
    me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

    CLEAR lr_itab.
    CREATE DATA lr_itab TYPE HANDLE go_tdescr.

    ASSIGN lr_itab->* TO <lt_tab>.
    CLEAR: lt_rfc_db_fld[].

    LOOP AT gs_metadata-metadata INTO ls_meta.
      APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
      MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
    ENDLOOP.

    me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

    CHECK gv_error = abap_false.


    CLEAR gt_key[].
    DATA: lv_count TYPE i.

    DATA ls_deletion LIKE LINE OF i_deletion.
    LOOP AT i_deletion INTO ls_deletion.
      APPEND INITIAL LINE TO <lt_tab> ASSIGNING <ls_tab>.

      lv_count = 0.


      LOOP AT gs_metadata-metadata INTO ls_meta WHERE keyflag = 'X'.
        SORT gt_columns BY alias_fldname.
        READ TABLE gt_columns INTO ls_columns WITH KEY alias_fldname = ls_meta-fieldname BINARY SEARCH.
        IF sy-subrc = 0.
          ASSIGN COMPONENT ls_columns-fldname OF STRUCTURE <ls_tab> TO <lv_fldval>.
          <lv_fldval> = ls_deletion-tabkey+lv_count(ls_meta-length).
          lv_count = lv_count + ls_meta-length.

        ELSE.
          SORT gt_columns BY fldname.
          READ TABLE gt_columns INTO ls_columns WITH KEY fldname = ls_meta-fieldname BINARY SEARCH.
          IF sy-subrc = 0.
            ASSIGN COMPONENT ls_columns-fldname OF STRUCTURE <ls_tab> TO <lv_fldval>.
            <lv_fldval> = ls_deletion-tabkey+lv_count(ls_meta-length).
            lv_count = lv_count + ls_meta-length.
          ENDIF.
        ENDIF.
      ENDLOOP.
      gs_key-key = ls_deletion-tabkey.
      CONCATENATE gs_key-key zonec_deletion INTO gs_key-key.
      APPEND gs_key TO gt_key.
    ENDLOOP.


    IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
      IF i_parameters-p_alias = abap_true.
        CALL METHOD zoncl_json_document=>create_with_data_alias
          EXPORTING
            data          = <lt_tab>
            alias         = gt_columns[]
            table         = gs_data_lake-tabname
          RECEIVING
            json_document = json_data.
      ELSE.
        json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
      ENDIF.
      me->add_json_data( EXPORTING iv_json_data = json_data ).
      me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
    ENDIF.

    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
    CLEAR gt_return[].
    e_size    = gv_size.
    e_records = gv_records.

  ENDMETHOD.


  METHOD send_delivery.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_likp_all   TYPE STANDARD TABLE OF likp,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.
    DATA: ls_opt    TYPE  zon_strsdsselopt,
          lt_vbelnd TYPE  zon_trsdsselopt,
          lt_erdat  TYPE  zon_trsdsselopt,
          lt_lfart  TYPE  zon_trsdsselopt.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    DATA: lv_offset    TYPE i,
          lv_limit     TYPE i,
          lv_norecords TYPE i.

    lv_max = i_conf-no_registros.
    CLEAR gt_columns[].

    SELECT *
       INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_vbelnd.
*          MOVE-CORRESPONDING ls_opt-options[] TO lt_vbelnd[].
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vbelnd[] ).
        WHEN go_values->so_erdat.
*          MOVE-CORRESPONDING ls_opt-options[] TO lt_erdat[].
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_erdat[] ).
        WHEN go_values->so_lfart.
*          MOVE-CORRESPONDING ls_opt-options[] TO lt_lfart[].
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lfart[] ).
      ENDCASE.
    ENDLOOP.

    DATA: lv_counter TYPE i.

    IF NOT lt_vbelnd[] IS INITIAL.
      SELECT *  INTO CORRESPONDING FIELDS OF TABLE gt_likp FROM likp WHERE vbeln IN lt_vbelnd[] ORDER BY vbeln ASCENDING . "#EC CI_ALL_FIELDS_NEEDED
    ELSEIF NOT lt_erdat[] IS INITIAL.
      SELECT * INTO CORRESPONDING FIELDS OF TABLE gt_likp FROM likp WHERE erdat IN lt_erdat[] ORDER BY vbeln ASCENDING  . "#EC CI_ALL_FIELDS_NEEDED
    ELSE.
      SELECT *  INTO CORRESPONDING FIELDS OF TABLE gt_likp FROM likp WHERE vbeln IN lt_vbelnd AND erdat IN lt_erdat[] AND lfart IN lt_lfart[]
        ORDER BY vbeln ASCENDING .            "#EC CI_ALL_FIELDS_NEEDED
    ENDIF.

    DELETE gt_likp WHERE vbeln NOT IN lt_vbelnd[].
    DELETE gt_likp WHERE erdat NOT IN lt_erdat[].
    DELETE gt_likp WHERE lfart NOT IN lt_lfart[].

    CHECK lines( gt_likp ) > 0.

    lt_likp_all[] = gt_likp[].
    DATA lv_totall  TYPE i.
    lv_totall  = lines( lt_likp_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_likp_all ).
      lv_registros = lv_totall.

      CLEAR gt_likp[].
      DATA ls_likp LIKE LINE OF lt_likp_all.
      FIELD-SYMBOLS <lfs_likp> TYPE likp.
      LOOP AT lt_likp_all INTO ls_likp.
        APPEND INITIAL LINE TO gt_likp ASSIGNING <lfs_likp>.
        MOVE-CORRESPONDING ls_likp TO <lfs_likp>.
        DELETE TABLE lt_likp_all FROM ls_likp.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_likp_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.
        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR :lt_rfc_db_fld.

        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
**        MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]
        .
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        lv_lines = lines( gt_likp ).
        CHECK lv_lines > 0.

        DATA lv_kschl TYPE edi_mestyp.
        lv_kschl = gs_data_lake-mestyp.
        CLEAR <lt_tab>.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            CLEAR gv_error_no_data.
            CLEAR: <lt_tab>.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp[] WHERE vbeln = gt_likp-vbeln  .

            IF lines( gt_likp ) = 0.
              gv_error_no_data = abap_true.
            ENDIF.

          WHEN zonec_secondary.
            CLEAR: <lt_tab>.
            IF lines( gt_likp ) = 0.
              gv_error_no_data = abap_true.
            ELSE.
              IF gs_data_lake-fldname IS INITIAL.
                SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE vbeln = gt_likp-vbeln  .
              ELSE.
                lv_where = ' = gt_likp-vbeln '.
                CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                TRY.
                    SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>   FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE (lv_where) .
                  CATCH cx_sy_dynamic_osql_error.
                ENDTRY.
              ENDIF.
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        SORT gt_kna1 BY kunnr.
        SORT gt_vbpa BY vbeln.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_likp INTO ls_likp.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_likp-vbeln.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_likp-vbeln.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_likp-vbeln BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_customer.
                DATA: ls_vbpa LIKE LINE OF gt_vbpa,
                      ls_kna1 LIKE LINE OF gt_kna1.
                LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_likp-vbeln.
                  READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_vbpa-kunnr BINARY SEARCH.
                  gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
                  me->add_eventid_data( ).
                ENDLOOP.

              WHEN zonec_address.
                LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_likp-vbeln.
                  gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                  gs_eventid_data-sec_key_val  = ls_vbpa-adrnr.
                  me->add_eventid_data( ).
                ENDLOOP.
                READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_likp-kunnr BINARY SEARCH.
                IF sy-subrc =  0.
                  gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                  gs_eventid_data-sec_key_val  = ls_kna1-adrnr.
                  me->add_eventid_data( ).
                ENDIF.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_likp-vbeln.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        LOOP AT gt_likp INTO ls_likp.
**          gs_key-key = ls_likp-vbeln.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_delivery_sales.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_likp_all   TYPE STANDARD TABLE OF likp,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_sizet      TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_recordst   TYPE zonde_num30,
      ls_par        TYPE zonst_parameters,
      lv_where      TYPE string.


    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.
    DATA: ls_opt    TYPE  zon_strsdsselopt,
          lt_vbelnd TYPE  zon_trsdsselopt,
          lt_erdat  TYPE  zon_trsdsselopt,
          lt_lfart  TYPE  zon_trsdsselopt.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    DATA: lv_offset    TYPE i,
          lv_limit     TYPE i,
          lv_norecords TYPE i.

    lv_max = i_conf-no_registros.
    CLEAR gt_columns[].

    SELECT *
       INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_vbelnd.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vbelnd[] ).
        WHEN go_values->so_erdat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_erdat[] ).
        WHEN go_values->so_lfart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lfart[] ).
      ENDCASE.
    ENDLOOP.

    DATA: lv_counter TYPE i.

    IF NOT lt_vbelnd[] IS INITIAL.
      SELECT *  INTO CORRESPONDING FIELDS OF TABLE gt_likp FROM likp WHERE vbeln IN lt_vbelnd[] ORDER BY vbeln ASCENDING . "#EC CI_ALL_FIELDS_NEEDED
    ELSEIF NOT lt_erdat[] IS INITIAL.
      SELECT *  INTO CORRESPONDING FIELDS OF TABLE gt_likp FROM likp WHERE erdat IN lt_erdat[] ORDER BY vbeln ASCENDING . "#EC CI_ALL_FIELDS_NEEDED
    ELSE.
      SELECT *  INTO CORRESPONDING FIELDS OF TABLE gt_likp FROM likp WHERE vbeln IN lt_vbelnd AND erdat IN lt_erdat[] AND lfart IN lt_lfart[]
        ORDER BY vbeln ASCENDING .            "#EC CI_ALL_FIELDS_NEEDED
    ENDIF.

    DELETE gt_likp WHERE vbeln NOT IN lt_vbelnd[].
    DELETE gt_likp WHERE erdat NOT IN lt_erdat[].
    DELETE gt_likp WHERE lfart NOT IN lt_lfart[].

    CHECK lines( gt_likp ) > 0.
    TYPES: BEGIN OF lty_vbak,
             vbelv TYPE vbelv,
           END OF lty_vbak.
    DATA lt_vbak TYPE TABLE OF lty_vbak.
    IF lines( gt_likp ) > 0.
      SELECT vbelv
         INTO TABLE lt_vbak
         FROM vbfa FOR ALL ENTRIES IN gt_likp
         WHERE vbeln = gt_likp-vbeln.
    ENDIF.

    lt_likp_all[] = gt_likp[].
    DATA lv_totall TYPE i.
    lv_totall = lines( lt_likp_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_likp_all ).
      lv_registros = lv_totall.

      CLEAR gt_likp[].
      DATA ls_likp LIKE LINE OF lt_likp_all.
      FIELD-SYMBOLS <lfs_likp> TYPE likp.
      LOOP AT lt_likp_all INTO ls_likp.
        APPEND INITIAL LINE TO gt_likp ASSIGNING <lfs_likp>.
        MOVE-CORRESPONDING ls_likp TO <lfs_likp>.
        DELETE TABLE lt_likp_all FROM ls_likp.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_likp_all ).


      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR :lt_rfc_db_fld.

        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        lv_lines = lines( gt_likp ).
        CHECK lv_lines > 0.

        DATA lv_kschl TYPE edi_mestyp.
        lv_kschl  = gs_data_lake-mestyp.
        CLEAR <lt_tab>.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            CLEAR gv_error_no_data.
            CLEAR: <lt_tab>.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp[] WHERE vbeln = gt_likp-vbeln  .

            IF lines( gt_likp ) = 0.
              gv_error_no_data = abap_true.
            ENDIF.

          WHEN zonec_secondary.
            CLEAR: <lt_tab>.
            IF lines( gt_likp ) = 0.
              gv_error_no_data = abap_true.
            ELSE.
              IF gs_data_lake-fldname IS INITIAL.
                SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE vbeln = gt_likp-vbeln  .
              ELSE.
                lv_where = ' = gt_likp-vbeln '.
                CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                TRY.
                    SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE (lv_where)  .
                  CATCH cx_sy_dynamic_osql_error.
                ENDTRY.
              ENDIF.
            ENDIF.
        ENDCASE.

**        CLEAR gt_key[].
**        LOOP AT gt_likp INTO ls_likp.
**          gs_key-key = ls_likp-vbeln.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    lv_sizet    = gv_size.
**    lv_recordst = gv_records.
**
**

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        SORT gt_kna1 BY kunnr.
        SORT gt_vbpa BY vbeln.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_likp INTO ls_likp.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_likp-vbeln.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_likp-vbeln.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_likp-vbeln BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_customer.
                DATA: ls_vbpa LIKE LINE OF gt_vbpa,
                      ls_kna1 LIKE LINE OF gt_kna1.
                LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_likp-vbeln.
                  READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_vbpa-kunnr BINARY SEARCH.
                  gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
                  me->add_eventid_data( ).
                ENDLOOP.

              WHEN zonec_address.
                LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_likp-vbeln.
                  gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                  gs_eventid_data-sec_key_val  = ls_vbpa-adrnr.
                  me->add_eventid_data( ).
                ENDLOOP.
                READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_likp-kunnr BINARY SEARCH.
                IF sy-subrc =  0.
                  gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                  gs_eventid_data-sec_key_val  = ls_kna1-adrnr.
                  me->add_eventid_data( ).
                ENDIF.
            ENDCASE.
          ENDIF.
          gs_key-key = ls_likp-vbeln.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    lv_sizet    = gv_size.
    lv_recordst = gv_records.



    DATA: ls_tmp   TYPE zon_trsdsselopt,
          lt_topt  TYPE zon_ttrsdsselopt,
          ls_v     TYPE rsdsselopt,
          lt_vbeln TYPE zon_trsdsselopt.

    IF NOT lt_vbak IS INITIAL.
      ls_opt-fieldnm = 'VBELN'.
      ls_v-sign = 'I'.
      ls_v-option = 'EQ'.

      DATA ls_vbak LIKE LINE OF lt_vbak.

      LOOP AT lt_vbak INTO ls_vbak.
        ls_v-low = ls_vbak-vbelv.
        APPEND ls_v TO lt_vbeln.
      ENDLOOP.

      ls_opt-options = lt_vbeln[].
      APPEND ls_opt TO lt_topt[].
    ENDIF.

    CLEAR ls_par.
    MOVE-CORRESPONDING i_parameters TO ls_par.
    ls_par-proceso    = go_values->process_sales.
    ls_par-cdobjcl    = go_values->object_sales.

    DATA lt_cust_dl TYPE TABLE OF zonta_cust_dl.
    DATA ls_cust_dl TYPE zonta_cust_dl.

    SELECT *                                            "#EC CI_NOORDER
      INTO TABLE lt_cust_dl
      FROM zonta_cust_dl
      WHERE proceso = ls_par-proceso
        AND cdobjcl = ls_par-cdobjcl.

    LOOP AT lt_cust_dl INTO ls_cust_dl.

      CLEAR lv_size.
      CLEAR lv_records.
      CALL METHOD me->send_sales
        EXPORTING
          i_options    = lt_topt[]
          i_parameters = ls_par
          i_conf       = ls_cust_dl
        IMPORTING
          e_size       = lv_size
          e_records    = lv_records.
      lv_sizet = lv_sizet + lv_size.
      lv_recordst = lv_recordst + lv_records.

    ENDLOOP.

    e_size = lv_sizet.
    e_records = lv_recordst.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_hcm_tables.

    TYPES: BEGIN OF st_tables,
             tabname TYPE zonta_data_lake-tabname,
           END OF st_tables.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lr_itab_all   TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      ls_infty      TYPE t778t,
      lt_inftyt     TYPE STANDARD TABLE OF t778t,
      lt_tables     TYPE STANDARD TABLE OF st_tables.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_begda TYPE  zon_trsdsselopt,
          lt_endda TYPE  zon_trsdsselopt,
          lt_infty TYPE  zon_trsdsselopt,
          lt_subty TYPE  zon_trsdsselopt,
          lt_otype TYPE  zon_trsdsselopt,
          lt_objid TYPE  zon_trsdsselopt,
          lt_plvar TYPE  zon_trsdsselopt,
          lt_pernr TYPE  zon_trsdsselopt.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

*    DATA: ls_opt    TYPE  zon_strsdsselopt.

    DATA: lv_offset    TYPE i,
          lv_limit     TYPE i,
          lv_norecords TYPE i.

    DATA: lv_counter TYPE i.
    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>     TYPE table,
      <lt_tab_all> TYPE table,
      <lv_fldval>  TYPE any,
      <lv_value>   TYPE any,
      <ls_rfc>     TYPE rfc_db_fld,
      <ls_tables>  TYPE st_tables.

    DATA:
      ls_where     TYPE zonec_ty_clause.

    lv_max = i_conf-no_registros.
    ls_where = gv_query.

    lv_tab = i_parameters-p_table.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_begda.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_begda[] ).
        WHEN go_values->so_endda.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_endda[] ).
        WHEN go_values->so_infty.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_infty[] ).
        WHEN go_values->so_subty.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_subty[] ).
        WHEN go_values->so_pernr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_pernr[] ).
        WHEN go_values->so_otype.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_otype[] ).
        WHEN go_values->so_objid.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_objid[] ).
        WHEN go_values->so_plvar.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_plvar[] ).
      ENDCASE.
    ENDLOOP.

    CLEAR lt_inftyt[].
    CLEAR lt_tables[].
    CLEAR gv_query.
    CLEAR gv_query1.

    IF lv_tab = zonec_personnel.
*    gs_data_lake-tabname = lv_tab.
      SELECT infty INTO CORRESPONDING FIELDS OF TABLE lt_inftyt  FROM t582a WHERE infty IN lt_infty[].
      SORT lt_inftyt.
      DELETE ADJACENT DUPLICATES FROM lt_inftyt.
      LOOP AT lt_inftyt INTO ls_infty.
        APPEND INITIAL LINE TO lt_tables ASSIGNING <ls_tables>.
        CONCATENATE zonec_personnel ls_infty-infty INTO <ls_tables>-tabname.
      ENDLOOP.
      gv_query = 'subty in lt_subty[] and begda in lt_begda[] and endda in lt_endda[]'.
      gv_query1 = ' and pernr in lt_pernr[]'.
    ELSE.
      SELECT infty INTO CORRESPONDING FIELDS OF TABLE lt_inftyt  FROM t778t WHERE infty IN lt_infty[].
      SORT lt_inftyt.
      DELETE ADJACENT DUPLICATES FROM lt_inftyt.
      LOOP AT lt_inftyt INTO ls_infty.
        APPEND INITIAL LINE TO lt_tables ASSIGNING <ls_tables>.
        CONCATENATE zonec_orgst ls_infty-infty INTO <ls_tables>-tabname.
      ENDLOOP.
      gv_query = 'otype in lt_otype[] and objid in lt_objid[] and plvar in lt_plvar[]  '.
      gv_query1 = 'and begda in lt_begda[] and endda in lt_endda[]'.
    ENDIF.

    LOOP AT lt_tables ASSIGNING <ls_tables>.
      REFRESH lt_where.
      CLEAR ls_where.

      gs_data_lake-tabname = <ls_tables>-tabname.
      lv_tab = gs_data_lake-tabname.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        WHERE tabname = <ls_tables>-tabname.

      SORT gt_columns BY tabname fldname.

      me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

      CLEAR lr_itab.
      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
      CREATE DATA lr_itab_all TYPE HANDLE go_tdescr.

      ASSIGN lr_itab->* TO <lt_tab>.
      CLEAR: lt_rfc_db_fld[].

      LOOP AT gs_metadata-metadata INTO ls_meta.
        APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
        MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
      ENDLOOP.

      me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

      ls_where-line = gv_query.
      APPEND ls_where TO lt_where.

      IF gv_query1 IS NOT INITIAL.
        ls_where-line = gv_query1.
        APPEND ls_where TO lt_where.
      ENDIF.

      TRY.
          DATA: lo_dyn_sql TYPE REF TO cx_sy_dynamic_osql_semantics.
          SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (lv_tab) WHERE (lt_where)  .
        CATCH cx_sy_dynamic_osql_error.
          MESSAGE `Wrong WHERE condition!` TYPE 'I'.
      ENDTRY.

      ASSIGN lr_itab_all->* TO <lt_tab_all>.
      <lt_tab_all> = <lt_tab>.

      DATA lv_totall TYPE sy-tabix.
      lv_totall = lines( <lt_tab_all> ).

      lv_registros = lv_totall.
      WHILE lv_registros > 0 .

        CHECK gv_error = abap_false.
        lv_totall = lines( <lt_tab_all> ).
        lv_registros = lv_totall.

        CLEAR <lt_tab>.

        FIELD-SYMBOLS <lfs_tab> TYPE any.
        LOOP AT <lt_tab_all> ASSIGNING <lv_fldval>.
          APPEND INITIAL LINE TO <lt_tab> ASSIGNING <lfs_tab>.
          MOVE-CORRESPONDING <lv_fldval> TO <lfs_tab>.
          DELETE TABLE <lt_tab_all> FROM <lv_fldval>.
          lv_counter = lv_counter + 1.
          IF lv_counter = lv_max.
            EXIT.
          ENDIF.
        ENDLOOP.

        CLEAR gt_key[].

        DATA ls_metaall TYPE zonst_metadata.
        LOOP AT <lt_tab> ASSIGNING  <lv_fldval>.
          CLEAR: lv_key, ls_metaall.

          READ TABLE gt_metadata_all INTO ls_metaall INDEX 1.
          IF sy-subrc = 0.
            LOOP AT ls_metaall-metadata INTO ls_meta WHERE keyflag = 'X'.
              ASSIGN COMPONENT ls_meta-fieldname OF STRUCTURE <lv_fldval> TO <lv_value>.
              IF <lv_value> IS ASSIGNED.
                CONCATENATE lv_key <lv_value> INTO lv_key.
              ENDIF.
            ENDLOOP.
            gs_key-key = lv_key.
            APPEND gs_key TO gt_key.
          ENDIF.
        ENDLOOP.

        lv_counter = 0.
        lv_registros = lines( <lt_tab_all> ).

        IF me->gv_eventid_active = abap_true.
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
          APPEND gs_eventid_data TO gt_eventid_data.
        ENDIF.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        CLEAR gt_return[].

      ENDWHILE.

      CLEAR gs_metadata.
      CLEAR gt_metadata[].

    ENDLOOP.

    e_size    = gv_size.
    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_internal_table.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lr_itab_all   TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30.

    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata,
          ls_columns LIKE LINE OF gt_columns,
          ls_metaall LIKE LINE OF gt_metadata_all.

    DATA: lv_offset    TYPE i,
          lv_limit     TYPE i,
          lv_norecords TYPE i.

    DATA: lv_counter TYPE i.
    FIELD-SYMBOLS:
      <lt_tab>     TYPE table,
      <lt_tab_all> TYPE table,
      <lv_fldval>  TYPE any,
      <lv_value>   TYPE any,
      <lfs_tab>    TYPE any,
      <ls_rfc>     TYPE rfc_db_fld.


    IF i_conf-eventid_act = abap_true.
      me->gv_eventid_active = abap_true.
    ENDIF.

    lv_max = i_conf-no_registros.

    lv_tab = i_parameters-p_table.
    gs_data_lake-tabname = lv_tab.

    SELECT *
      INTO TABLE gt_columns
      FROM zonta_dl_columns
      WHERE tabname = i_parameters-p_table.

    SORT gt_columns BY tabname fldname.

    me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

    CLEAR lr_itab.
    CREATE DATA lr_itab TYPE HANDLE go_tdescr.
    CREATE DATA lr_itab_all TYPE HANDLE go_tdescr.

    ASSIGN lr_itab->* TO <lt_tab>.
    CLEAR: lt_rfc_db_fld[].

    LOOP AT gs_metadata-metadata INTO ls_meta.
      APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
      MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
    ENDLOOP.

    ASSIGN lr_itab_all->* TO <lt_tab_all>.
    <lt_tab_all> = i_table[].

    DATA: lv_totall TYPE i.
    lv_totall = lines( <lt_tab_all> ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( <lt_tab_all> ).
      lv_registros = lv_totall.

      CLEAR <lt_tab>.
      LOOP AT <lt_tab_all> ASSIGNING <lv_fldval>.
        APPEND INITIAL LINE TO <lt_tab> ASSIGNING <lfs_tab>.
        MOVE-CORRESPONDING <lv_fldval> TO <lfs_tab>.
        DELETE TABLE <lt_tab_all> FROM <lv_fldval>.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.
        ENDIF.
      ENDLOOP.

      CLEAR gt_key[].

      LOOP AT <lt_tab> ASSIGNING  <lv_fldval>.
        CLEAR lv_key.
        READ TABLE gt_metadata_all INTO ls_metaall INDEX 1.
        IF sy-subrc = 0.
          LOOP AT ls_metaall-metadata INTO ls_meta WHERE keyflag = zonec_x.
            ASSIGN COMPONENT ls_meta-fieldname OF STRUCTURE <lv_fldval> TO <lv_value>.
            IF <lv_value> IS ASSIGNED.
              CONCATENATE lv_key <lv_value> INTO lv_key.
            ENDIF.
          ENDLOOP.
          gs_key-key = lv_key.
          APPEND gs_key TO gt_key.
        ENDIF.
      ENDLOOP.

      IF me->gv_eventid_active = abap_true.
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        APPEND gs_eventid_data TO gt_eventid_data.
      ENDIF.

      lv_counter = 0.
      lv_registros = lines( <lt_tab_all> ).
      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
        IF i_parameters-p_alias = abap_true.
          CALL METHOD zoncl_json_document=>create_with_data_alias
            EXPORTING
              data          = <lt_tab>
              alias         = gt_columns[]
              table         = gs_data_lake-tabname
              eventid_data  = gt_eventid_data[]
            RECEIVING
              json_document = json_data.
        ELSE.
          json_data = zoncl_json_document=>create_with_data( data = <lt_tab>  eventid_data = gt_eventid_data[] ).
        ENDIF.
        me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
      ENDIF.

    ENDWHILE.

    CLEAR gs_metadata.
    CLEAR gt_metadata[].

    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
    CLEAR gt_return[].
    e_size    = gv_size.
    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


 METHOD send_inventory.
   DATA:
     lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
     ls_rfc_db_fld TYPE rfc_db_fld,
     lr_itab       TYPE REF TO data,
     lv_tab        TYPE dd02l-tabname,
     lt_mseg_all   TYPE STANDARD TABLE OF mseg,
     lv_lines      TYPE i,
     lv_max        TYPE i,
     lv_registros  TYPE i,
     lv_size       TYPE zonde_num30,
     lv_key        TYPE string,
     lv_fields     TYPE string,
     lv_response   TYPE string,
     lv_records    TYPE zonde_num30.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE ZONST_EVENTID_DATA.

    lv_tz = sy-tzone.

   DATA: lv_counter TYPE i.

   DATA: ls_opt   TYPE  zon_strsdsselopt,
         lt_mjahr TYPE  zon_trsdsselopt,
         lt_mblnr TYPE  zon_trsdsselopt,
         lt_matnr TYPE  zon_trsdsselopt,
         lt_werks TYPE  zon_trsdsselopt,
         lt_lgort TYPE  zon_trsdsselopt,
         lt_budat TYPE  zon_trsdsselopt,
         lt_bwart TYPE  zon_trsdsselopt,
         rl_matnr TYPE RANGE OF matnr.

   DATA: lv_fieldname TYPE string,
         lv_prefix(9) TYPE c VALUE '<fs_tab>-'.


   FIELD-SYMBOLS : <fs_variable> TYPE any.
   FIELD-SYMBOLS:
     <lt_tab>    TYPE table,
     <fs_tab>    TYPE any,
     <lv_fldval> TYPE any.

   lv_max = i_conf-no_registros.


   SELECT *
     INTO TABLE gt_data_lake
     FROM  zonta_data_lake
     WHERE cdobjcl = i_conf-cdobjcl
       AND mestyp  = i_conf-mestyp.

   WAIT UP TO 5 SECONDS.
   SORT gt_data_lake BY priority.
   IF lines( gt_data_lake ) > 0.
     SELECT *
       INTO TABLE gt_columns
       FROM zonta_dl_columns
       FOR ALL ENTRIES IN gt_data_lake
       WHERE tabname = gt_data_lake-tabname.
     SORT gt_columns BY tabname fldname.
   ENDIF.
   DATA ls_obj TYPE zonta_obj_dl.
   SELECT SINGLE *                            "#EC CI_ALL_FIELDS_NEEDED
     INTO ls_obj
     FROM zonta_obj_dl
     WHERE cdobjcl = i_conf-cdobjcl.

   LOOP AT i_options INTO ls_opt.
     CASE ls_opt-fieldnm.
       WHEN go_values->so_mblnr.
         me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_mblnr[] ).
       WHEN go_values->so_mjahr.
         me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_mjahr[] ).
       WHEN go_values->so_matni.
         me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matnr[] ).
       WHEN go_values->so_werki.
         me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
       WHEN go_values->so_lgori.
         me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lgort[] ).
       WHEN go_values->so_budai.
         me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_budat[] ).
       WHEN go_values->so_bwari.
         me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bwart[] ).
     ENDCASE.
   ENDLOOP.



   READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
   IF sy-subrc = 0.
     lv_tab = gs_data_lake-tabname.
     CLEAR: lt_rfc_db_fld[].
     CLEAR gt_mseg[].

     SELECT * INTO TABLE gt_mseg FROM mseg WHERE mblnr IN lt_mblnr AND mjahr IN lt_mjahr AND matnr IN lt_matnr AND werks IN lt_werks AND lgort IN lt_lgort AND
                                 budat_mkpf IN lt_budat AND bwart IN lt_bwart .

     IF lines( gt_mseg ) = 0.
       gv_error = abap_true.
     ENDIF.
   ENDIF.

   lt_mseg_all[] = gt_mseg[].
   DATA lv_totall  TYPE i.
   lv_totall  = lines( lt_mseg_all ).
   lv_registros = lv_totall.
   WHILE lv_registros > 0 .
     CHECK gv_error = abap_false.
     lv_totall = lines( lt_mseg_all ).
     lv_registros = lv_totall.

     CLEAR gt_mseg[].
     DATA ls_mseg LIKE LINE OF lt_mseg_all.
     FIELD-SYMBOLS <lfs_mseg> TYPE mseg.
     LOOP AT lt_mseg_all INTO ls_mseg.
       APPEND INITIAL LINE TO gt_mseg ASSIGNING <lfs_mseg>.
       MOVE-CORRESPONDING ls_mseg TO <lfs_mseg>.
       DELETE TABLE lt_mseg_all FROM ls_mseg.
       lv_counter = lv_counter + 1.
       IF lv_counter = lv_max.
         EXIT.                                          "#EC CI_NOORDER
       ENDIF.
     ENDLOOP.

     lv_counter = 0.
     lv_registros = lines( lt_mseg_all ).

     LOOP AT gt_data_lake INTO gs_data_lake.

       lv_tab = gs_data_lake-tabname.
       me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

       CLEAR lr_itab.
       CREATE DATA lr_itab TYPE HANDLE go_tdescr.

       ASSIGN lr_itab->* TO <lt_tab>.
       CLEAR: lt_rfc_db_fld.

       DATA w_meta TYPE zonst_rfc_db_fld.
       DATA w_data TYPE rfc_db_fld.
       LOOP AT gs_metadata-metadata INTO w_meta.
         MOVE-CORRESPONDING w_meta TO w_data.
         APPEND w_data TO lt_rfc_db_fld.
       ENDLOOP.      .
*        MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

       me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

       CHECK gv_error = abap_false.

       lv_lines =  lines( gt_mseg ).
       CHECK lv_lines > 0.

       CASE gs_data_lake-priority.
         WHEN zonec_main.
           SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mseg WHERE mblnr = gt_mseg-mblnr AND  mjahr = gt_mseg-mjahr.
         WHEN zonec_secondary.
           CLEAR :<lt_tab>.
           SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mseg WHERE mblnr = gt_mseg-mblnr AND  mjahr = gt_mseg-mjahr.
         WHEN zonec_special.
           CLEAR :<lt_tab>.
           DATA lt_mard TYPE TABLE OF mard.
           SELECT *  INTO TABLE lt_mard FROM mard FOR ALL ENTRIES IN gt_mseg WHERE matnr = gt_mseg-matnr AND  werks = gt_mseg-werks AND lgort = gt_mseg-lgort.
           FIELD-SYMBOLS <fs_mseg> TYPE mseg.
           SORT lt_mard BY matnr werks lgort.
           DATA ls_mard LIKE LINE OF lt_mard.
           LOOP AT gt_mseg ASSIGNING <fs_mseg>.
             APPEND INITIAL LINE TO <lt_tab> ASSIGNING <fs_tab>.
             MOVE-CORRESPONDING <fs_mseg> TO <fs_tab>.
             READ TABLE lt_mard INTO ls_mard WITH KEY matnr = <fs_mseg>-matnr werks = <fs_mseg>-werks lgort = <fs_mseg>-lgort BINARY SEARCH.
             IF sy-subrc = 0.
               MOVE-CORRESPONDING ls_mard TO <fs_tab>.
               CONCATENATE lv_prefix 'WERKS_KEY'  INTO lv_fieldname.
               ASSIGN (lv_fieldname) TO <fs_variable>.
               <fs_variable> = ls_mard-werks.
               CONCATENATE lv_prefix 'MATNR_KEY'  INTO lv_fieldname.
               ASSIGN (lv_fieldname) TO <fs_variable>.
               <fs_variable> = ls_mard-matnr.
               CONCATENATE lv_prefix 'LGORT_KEY'  INTO lv_fieldname.
               ASSIGN (lv_fieldname) TO <fs_variable>.
               <fs_variable> = ls_mard-lgort.
             ENDIF.
           ENDLOOP.
       ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.


        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_mseg INTO ls_mseg.
          CONCATENATE ls_mseg-matnr ls_mseg-werks ls_mseg-lgort INTO gs_key-key.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_mseg-matnr. "gs_key-key.
            gs_eventid_data-sec_key_att  = 'MATNR'.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_mseg-matnr. "gs_key-key.
                IF gs_data_lake-priority = zonec_special.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_special.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = gs_key-key BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_material.
                gs_eventid_data-sec_key_val  = ls_mseg-matnr.
                me->add_eventid_data( ).
            ENDCASE.
          ENDIF.
          gs_key-key = gs_key-key.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_special.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.



        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[]  ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
      CLEAR: gt_mseg[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.

**       CLEAR gt_key[].
**       LOOP AT gt_mseg INTO ls_mseg.
**         CONCATENATE ls_mseg-mjahr ls_mseg-mblnr INTO gs_key-key.
**         APPEND gs_key TO gt_key.
**       ENDLOOP.
**
**       IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**         IF i_parameters-p_alias = abap_true.
**           CALL METHOD zoncl_json_document=>create_with_data_alias
**             EXPORTING
**               data          = <lt_tab>
**               alias         = gt_columns[]
**               table         = gs_data_lake-tabname
**             RECEIVING
**               json_document = json_data.
**         ELSE.
**           json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**         ENDIF.
**         me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**       ENDIF.
**
**     ENDLOOP.
**   ENDWHILE.
**
**   CLEAR: gt_mseg[].
**   me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**   CLEAR gt_return[].
**   e_size    = gv_size.
**   e_records = gv_records.

 ENDMETHOD.                                              "#EC CI_VALPAR


  METHOD send_inventory_ini.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_mard_all   TYPE STANDARD TABLE OF mard,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_matkl TYPE  zon_trsdsselopt,
          lt_mtart TYPE  zon_trsdsselopt,
          lt_matnr TYPE  zon_trsdsselopt,
          lt_werks TYPE  zon_trsdsselopt,
          lt_lgort TYPE  zon_trsdsselopt,
          rl_matnr TYPE RANGE OF matnr.

    DATA: lv_fieldname TYPE string,
          lv_prefix(9) TYPE c VALUE '<fs_tab>-'.


    FIELD-SYMBOLS : <fs_variable> TYPE any.
    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <fs_tab>    TYPE any,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.


    SELECT *
      INTO TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_matni.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matnr[] ).
        WHEN go_values->so_werki.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
        WHEN go_values->so_lgori.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lgort[] ).
        WHEN go_values->so_mtari.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_mtart[] ).
        WHEN go_values->so_matki.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matkl[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_mard[].
      TYPES: BEGIN OF ty_mara,
               matnr TYPE matnr,
             END OF ty_mara.
      DATA lt_mara_tmp TYPE TABLE OF ty_mara.
      IF NOT lt_mtart[] IS INITIAL OR NOT lt_matkl[] IS INITIAL .
        SELECT matnr FROM mara
          INTO TABLE lt_mara_tmp
          WHERE matnr IN lt_matnr
          AND mtart IN lt_mtart[]
          AND matkl IN lt_matkl[].
        IF sy-subrc = 0.
          SELECT *  FROM mard
            INTO TABLE gt_mard
            FOR ALL ENTRIES IN lt_mara_tmp
            WHERE matnr = lt_mara_tmp-matnr
              AND werks IN lt_werks
              AND lgort IN lt_lgort.
        ENDIF.
      ELSE.
        SELECT *  INTO TABLE gt_mard[] FROM mard WHERE matnr IN lt_matnr AND werks IN lt_werks AND lgort IN lt_lgort.
      ENDIF.

      IF lines( gt_mard ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_mard_all[] = gt_mard[].
    DATA lv_totall TYPE i.
    lv_totall = lines( lt_mard_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_mard_all ).
      lv_registros = lv_totall.

      CLEAR gt_mard[].
      FIELD-SYMBOLS <lfs_mard> TYPE mard.
      DATA ls_mard LIKE LINE OF lt_mard_all.
      LOOP AT lt_mard_all INTO ls_mard.
        APPEND INITIAL LINE TO gt_mard ASSIGNING <lfs_mard>.
        MOVE-CORRESPONDING ls_mard TO <lfs_mard>.
        DELETE TABLE lt_mard_all FROM ls_mard.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_mard_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld.
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
*        MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines =  lines( gt_mard ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
          WHEN zonec_secondary.
            CLEAR :<lt_tab>.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mseg WHERE mblnr = gt_mseg-mblnr AND  mjahr = gt_mseg-mjahr.
          WHEN zonec_special.
            CLEAR :<lt_tab>.
            CLEAR gt_mseg[].
            SELECT * INTO TABLE gt_mseg FROM mseg FOR ALL ENTRIES IN gt_mard WHERE matnr = gt_mard-matnr AND  werks = gt_mard-werks AND lgort = gt_mard-lgort .
            SORT gt_mseg BY matnr werks lgort mblnr DESCENDING mjahr DESCENDING.
            DELETE ADJACENT DUPLICATES FROM gt_mseg COMPARING matnr werks lgort.
            FIELD-SYMBOLS <fs_mard> TYPE mard.
            LOOP AT gt_mard ASSIGNING <fs_mard>.
              APPEND INITIAL LINE TO <lt_tab> ASSIGNING <fs_tab>.
              MOVE-CORRESPONDING <fs_mard> TO <fs_tab>.
              CONCATENATE lv_prefix 'WERKS_KEY'  INTO lv_fieldname.
              ASSIGN (lv_fieldname) TO <fs_variable>.
              <fs_variable> = <fs_mard>-werks.
              CONCATENATE lv_prefix 'MATNR_KEY'  INTO lv_fieldname.
              ASSIGN (lv_fieldname) TO <fs_variable>.
              <fs_variable> = <fs_mard>-matnr.
              CONCATENATE lv_prefix 'LGORT_KEY'  INTO lv_fieldname.
              ASSIGN (lv_fieldname) TO <fs_variable>.
              <fs_variable> = <fs_mard>-lgort.

              DATA: ls_mseg LIKE LINE OF gt_mseg.
              READ TABLE gt_mseg INTO ls_mseg WITH KEY matnr = <fs_mard>-matnr werks = <fs_mard>-werks lgort = <fs_mard>-lgort BINARY SEARCH.
              IF sy-subrc = 0.
                MOVE-CORRESPONDING ls_mseg TO <fs_tab>.
              ENDIF.
            ENDLOOP.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_mard INTO ls_mard.
          CONCATENATE ls_mard-matnr ls_mard-werks ls_mard-lgort INTO gs_key-key.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_mard-matnr. "gs_key-key.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_mard-matnr. "gs_key-key.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = gs_key-key BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_material.
                gs_eventid_data-sec_key_val  = ls_mard-matnr.
                me->add_eventid_data( ).
            ENDCASE.
          ENDIF.
          gs_key-key = gs_key-key.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          i_conf-proceso = go_values->process_invmgmt.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
      CLEAR: gt_mard[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.


**        CLEAR gt_key[].
**        LOOP AT gt_mard INTO ls_mard.
**          CONCATENATE ls_mard-matnr ls_mard-werks ls_mard-lgort INTO gs_key-key.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          i_conf-proceso = go_values->process_invmgmt.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**    ENDWHILE.
**
**    CLEAR: gt_mard[].
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


METHOD send_invoice.
  DATA:
    lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
    ls_rfc_db_fld TYPE rfc_db_fld,
    lr_itab       TYPE REF TO data,
    lv_tab        TYPE dd02l-tabname,
    lt_vbrk_all   TYPE STANDARD TABLE OF vbrk,
    lv_lines      TYPE i,
    lv_max        TYPE i,
    lv_registros  TYPE i,
    lv_size       TYPE zonde_num30,
    lv_key        TYPE string,
    lv_fields     TYPE string,
    lv_response   TYPE string,
    lv_records    TYPE zonde_num30,
    lv_where      TYPE string.

  DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                  WITH DEFAULT KEY.

  DATA: lv_time_stamp TYPE timestamp,
        lv_date       TYPE d,
        lv_time       TYPE t,
        lv_tz         TYPE ttzz-tzone,
        lv_timestamp  TYPE string,
        ls_eventid    TYPE zonst_eventid_data.

  lv_tz = sy-tzone.

  DATA: ls_opt    TYPE  zon_strsdsselopt,
        lt_vbelnf TYPE  zon_trsdsselopt,
        lt_vbelnd TYPE  zon_trsdsselopt,
        lt_erdat  TYPE  zon_trsdsselopt,
        lt_fkart  TYPE  zon_trsdsselopt.

  FIELD-SYMBOLS:
    <lt_tab>    TYPE table,
    <lv_fldval> TYPE any.

  DATA: lv_offset    TYPE i,
        lv_limit     TYPE i,
        lv_norecords TYPE i.
  DATA: lr_parvwf  TYPE RANGE OF parvw,
        lr_parvws  TYPE RANGE OF parvw,
        ls_parvw_r LIKE LINE OF lr_parvwf,
        ls_param   TYPE zonta_dl_param.

  lv_max = i_conf-no_registros.
  CLEAR gt_columns[].

  ls_parvw_r-sign   = zonec_signi.
  ls_parvw_r-option = zonec_optioneq.
  SELECT *
    INTO ls_param
    FROM zonta_dl_param
    WHERE name = 'VBPA_PARVW_VBRK'.
    ls_parvw_r-low = ls_param-low.
    APPEND ls_parvw_r TO lr_parvwf.
  ENDSELECT.

  SELECT *
    INTO  TABLE gt_data_lake
    FROM  zonta_data_lake
    WHERE cdobjcl = i_conf-cdobjcl
      AND mestyp  = i_conf-mestyp.

  SORT gt_data_lake BY priority.
  IF lines( gt_data_lake ) > 0.
    SELECT *
      INTO TABLE gt_columns
      FROM zonta_dl_columns
      FOR ALL ENTRIES IN gt_data_lake
      WHERE tabname = gt_data_lake-tabname.
    SORT gt_columns BY tabname fldname.
  ENDIF.

  LOOP AT i_options INTO ls_opt.
    CASE ls_opt-fieldnm.
      WHEN go_values->so_vbelnf.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vbelnf[] ).
      WHEN go_values->so_erdat.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_erdat[] ).
      WHEN go_values->so_fkart.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_fkart[] ).
    ENDCASE.
  ENDLOOP.
  DATA: lv_counter TYPE i.

  IF NOT lt_vbelnf[] IS INITIAL.
    SELECT *  INTO TABLE gt_vbrk FROM vbrk WHERE vbeln IN lt_vbelnf[] ORDER BY vbeln ASCENDING . "#EC CI_ALL_FIELDS_NEEDED
  ELSEIF NOT lt_erdat[] IS INITIAL.
    SELECT * INTO TABLE gt_vbrk FROM vbrk WHERE erdat IN lt_erdat[] ORDER BY vbeln ASCENDING . "#EC CI_ALL_FIELDS_NEEDED
  ELSE.
    SELECT * INTO TABLE gt_vbrk  FROM vbrk WHERE vbeln IN lt_vbelnf[] AND erdat IN lt_erdat[] AND fkart IN lt_fkart
      ORDER BY vbeln ASCENDING.               "#EC CI_ALL_FIELDS_NEEDED
  ENDIF.

  DELETE gt_vbrk WHERE vbeln NOT IN lt_vbelnf[].
  DELETE gt_vbrk WHERE erdat NOT IN lt_erdat[].
  DELETE gt_vbrk WHERE fkart NOT IN lt_fkart[].


  lt_vbrk_all[] = gt_vbrk[].
  DATA lv_totall TYPE i.
  lv_totall = lines( lt_vbrk_all ).
  lv_registros = lv_totall.
  WHILE lv_registros > 0 .

    CHECK gv_error = abap_false.
    lv_totall = lines( lt_vbrk_all ).
    lv_registros = lv_totall.

    CLEAR gt_vbrk[].
    DATA ls_vbrk LIKE LINE OF lt_vbrk_all.
    FIELD-SYMBOLS <lfs_vbrk> TYPE vbrk.

    LOOP AT lt_vbrk_all INTO ls_vbrk.
      APPEND INITIAL LINE TO gt_vbrk ASSIGNING <lfs_vbrk>.
      MOVE-CORRESPONDING ls_vbrk TO <lfs_vbrk>.
      DELETE TABLE lt_vbrk_all FROM ls_vbrk.
      lv_counter = lv_counter + 1.
      IF lv_counter = lv_max.
        EXIT.
      ENDIF.
    ENDLOOP.
    lv_counter = 0.
    lv_registros = lines( lt_vbrk_all ).

    LOOP AT gt_data_lake INTO gs_data_lake.

      lv_tab = gs_data_lake-tabname.
      me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
      CLEAR lr_itab.

      CREATE DATA lr_itab TYPE HANDLE go_tdescr.

      ASSIGN lr_itab->* TO <lt_tab>.
      CLEAR lt_rfc_db_fld[].

      DATA w_meta TYPE zonst_rfc_db_fld.
      DATA w_data TYPE rfc_db_fld.
      LOOP AT gs_metadata-metadata INTO w_meta.
        MOVE-CORRESPONDING w_meta TO w_data.
        APPEND w_data TO lt_rfc_db_fld.
      ENDLOOP.      .
      me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

      lv_lines = lines( gt_vbrk ).
      CHECK lv_lines > 0.

      DATA lv_kschl TYPE edi_mestyp.
      lv_kschl = gs_data_lake-mestyp.
      CLEAR <lt_tab>.

      CASE gs_data_lake-priority.
        WHEN zonec_main.
          CLEAR gv_error_no_data.
          CLEAR <lt_tab>.
          SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk[] WHERE vbeln = gt_vbrk-vbeln  .

          IF lines( gt_vbrk ) = 0.
            gv_error_no_data = abap_true.
          ENDIF.

        WHEN zonec_secondary.
          CLEAR: <lt_tab>.
          IF lines( gt_vbrk ) = 0.
            gv_error_no_data = abap_true.
          ELSE.
            IF gs_data_lake-fldname IS INITIAL.
              CLEAR :<lt_tab>.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln  .
              IF gs_data_lake-tabname = 'VBPA'.
                SELECT * INTO CORRESPONDING FIELDS OF TABLE gt_vbpa FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln AND parvw IN lr_parvws . "#EC CI_NO_TRANSFORM
              ENDIF.
            ELSE.
              CLEAR :<lt_tab>.
              lv_where = ' = gt_vbrk-vbeln '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE (lv_where).
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
              IF gs_data_lake-tabname = 'VBPA'.
                TRY.
                    SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE (lv_where) AND parvw IN lr_parvws.
                  CATCH cx_sy_dynamic_osql_error.
                ENDTRY.
              ENDIF.
            ENDIF.
          ENDIF.
        WHEN zonec_pricing.
          CLEAR :<lt_tab>.
          SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE knumv = gt_vbrk-knumv." AND kschl IN lr_kschl.

      ENDCASE.

      CLEAR gt_key[].
      CLEAR gs_eventid_data.
      CLEAR gt_eventid_data[].
      gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
      gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
      SORT gt_kna1 BY kunnr.
      SORT gt_vbpa BY vbeln.

      SORT gt_eventid_data_main BY main_key_val.
      LOOP AT gt_vbrk INTO ls_vbrk.
        IF me->gv_eventid_active = abap_true.
          gs_eventid_data-main_key_val = ls_vbrk-vbeln.
          CASE gs_data_lake-priority .
            WHEN zonec_main
              OR zonec_secondary
              OR zonec_special.
              gs_eventid_data-sec_key_val  = ls_vbrk-vbeln.
              IF gs_data_lake-priority = zonec_main.
                GET TIME STAMP FIELD lv_time_stamp.
                CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                lv_timestamp = lv_time_stamp.
                gs_eventid_data-timestamp = lv_timestamp.
              ENDIF.

              IF gs_data_lake-priority NE zonec_main.
                READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_vbrk-vbeln BINARY SEARCH.
                gs_eventid_data-timestamp = ls_eventid-timestamp.
              ENDIF.
              APPEND gs_eventid_data TO gt_eventid_data.

            WHEN zonec_customer.
              DATA: ls_vbpa LIKE LINE OF gt_vbpa,
                    ls_kna1 LIKE LINE OF gt_kna1.
              LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_vbrk-vbeln.
                READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_vbpa-kunnr BINARY SEARCH.
                gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
                me->add_eventid_data( ).
              ENDLOOP.

            WHEN zonec_address.
              LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_vbrk-vbeln.
                gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                gs_eventid_data-sec_key_val  = ls_vbpa-adrnr.
                me->add_eventid_data( ).
              ENDLOOP.

          ENDCASE.
        ENDIF.
        gs_key-key = ls_vbrk-vbeln.
        APPEND gs_key TO gt_key.
      ENDLOOP.

      IF gs_data_lake-priority = zonec_main.
        gt_eventid_data_main[] =  gt_eventid_data[].
        SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
      ENDIF.
      SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
      DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
        IF i_parameters-p_alias = abap_true.
          CALL METHOD zoncl_json_document=>create_with_data_alias
            EXPORTING
              data          = <lt_tab>
              alias         = gt_columns[]
              table         = gs_data_lake-tabname
              eventid_data  = gt_eventid_data[]
            RECEIVING
              json_document = json_data.
        ELSE.
          json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data  = gt_eventid_data[] ).
        ENDIF.
        me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
      ENDIF.

    ENDLOOP.
    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
    CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

  ENDWHILE.


  e_size    = gv_size.
  e_records = gv_records.


**Update order
  DATA: ls_tmp   TYPE zon_trsdsselopt,
        lt_topt  TYPE zon_ttrsdsselopt,
        ls_v     TYPE rsdsselopt,
        lv_sizet      TYPE zonde_num30,
        lv_recordst   TYPE zonde_num30,
        lt_vbeln TYPE zon_trsdsselopt,
        w_vbfa   TYPE vbfa,
        v_saleor TYPE vbeln,
        ls_par  TYPE zonst_parameters.
  CLEAR v_saleor.

  SELECT SINGLE *
    FROM vbfa
    INTO w_vbfa
    WHERE vbeln = ls_vbrk-vbeln
      AND vbtyp_n = 'M'
      AND vbtyp_v = 'C'.
  IF sy-subrc = 0.
    v_saleor = w_vbfa-vbelv.
  ENDIF.

  IF v_saleor IS NOT INITIAL.
    ls_opt-fieldnm = 'VBELN'.
    ls_v-sign = 'I'.
    ls_v-option = 'EQ'.

    DATA ls_vbak LIKE LINE OF gt_vbak.

    ls_v-low = v_saleor.
    APPEND ls_v TO lt_vbeln.

    ls_opt-options = lt_vbeln[].
    APPEND ls_opt TO lt_topt[].

    CLEAR ls_par.
    MOVE-CORRESPONDING i_parameters TO ls_par.
    ls_par-proceso    = go_values->process_sales.
    ls_par-cdobjcl    = go_values->object_sales.

    DATA lt_cust_dl TYPE TABLE OF zonta_cust_dl.
    DATA ls_cust_dl TYPE zonta_cust_dl.

    SELECT *                                            "#EC CI_NOORDER
      INTO TABLE lt_cust_dl
      FROM zonta_cust_dl
      WHERE proceso = ls_par-proceso
        AND cdobjcl = ls_par-cdobjcl.

    LOOP AT lt_cust_dl INTO ls_cust_dl.

      CLEAR lv_size.
      CLEAR lv_records.
      CALL METHOD me->send_sales
        EXPORTING
          i_options    = lt_topt[]
          i_parameters = ls_par
          i_conf       = ls_cust_dl
        IMPORTING
          e_size       = lv_size
          e_records    = lv_records.
      lv_sizet = lv_sizet + lv_size.
      lv_recordst = lv_recordst + lv_records.

    ENDLOOP.

    e_size = lv_sizet.
    e_records = lv_recordst.
  ENDIF.



**Update delivery
  DATA: v_entrega TYPE vbeln_vl.
  CLEAR v_entrega.

  SELECT SINGLE *
    FROM vbfa
    INTO w_vbfa
    WHERE vbeln = ls_vbrk-vbeln
      AND vbtyp_n = 'M'
      AND vbtyp_v = 'J'.
  IF sy-subrc = 0.
    v_entrega = w_vbfa-vbelv.
  ENDIF.

  IF v_entrega IS NOT INITIAL.
    ls_opt-fieldnm = 'VBELND'.
    ls_v-sign = 'I'.
    ls_v-option = 'EQ'.
    ls_v-low = v_entrega.
    APPEND ls_v TO lt_vbelnd.

    ls_opt-options = lt_vbelnd[].
    APPEND ls_opt TO lt_topt[].

    CLEAR ls_par.
    MOVE-CORRESPONDING i_parameters TO ls_par.
    ls_par-proceso    = go_values->process_sales.
    ls_par-cdobjcl    = go_values->object_sales_delivery.



    SELECT *                                            "#EC CI_NOORDER
      INTO TABLE lt_cust_dl
      FROM zonta_cust_dl
      WHERE proceso = ls_par-proceso
        AND cdobjcl = ls_par-cdobjcl.

    LOOP AT lt_cust_dl INTO ls_cust_dl.

      CLEAR lv_size.
      CLEAR lv_records.
      CALL METHOD me->send_delivery_sales
        EXPORTING
          i_options    = lt_topt[]
          i_parameters = ls_par
          i_conf       = ls_cust_dl
        IMPORTING
          e_size       = lv_size
          e_records    = lv_records.
      lv_sizet = lv_sizet + lv_size.
      lv_recordst = lv_recordst + lv_records.

    ENDLOOP.

    e_size = lv_sizet.
    e_records = lv_recordst.

  ENDIF.
**        CLEAR gt_key[].
**        LOOP AT gt_vbrk INTO ls_vbrk.
**          gs_key-key = ls_vbrk-vbeln.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

ENDMETHOD.                                               "#EC CI_VALPAR


  METHOD send_json_with_log.
    DATA: ls_return   TYPE bapiret2,
          lv_response TYPE string,
          lv_return   TYPE string,
          lv_ret      TYPE i,
          json_doc    TYPE REF TO zoncl_json_document,
          lv_size     TYPE i,
          ls_context  TYPE zonst_log_ext,
          lv_key      TYPE string,
          ls_log_ext  TYPE zonst_log_ext,
          ls_log_con  TYPE zonta_log_con,
          ls_nlog_ext TYPE zonta_log_ext,
          lt_nlog_ext TYPE STANDARD TABLE OF zonta_log_ext,
          lv_log_full TYPE zonta_dl_param-low.


    ls_log_con-execution_date = sy-datum.
    ls_log_con-execution_time = sy-uzeit.
    ls_log_con-process = i_conf-proceso.
    ls_log_con-cdobjcl = i_conf-cdobjcl.
    ls_log_con-mestyp  = i_conf-mestyp.


    IF lines( gt_data ) = 0.
      LOOP AT gt_key INTO gs_key.
        ls_return-type   = zonec_warning.
        ls_return-id     = zonec_zon_cl_dl.
        ls_return-number = '001'.
        ls_return-message_v1 = gs_data_lake-tabname.
        ls_return-message_v2 = gs_key-key.
        APPEND ls_return TO gt_return.

        ls_log_ext-process     = i_conf-proceso.
        ls_log_ext-cdobjcl     = i_conf-cdobjcl.
        ls_log_ext-mestyp      = i_conf-mestyp.
        ls_log_ext-tabname     = gs_data_lake-tabname.
        ls_log_ext-key         = gs_key-key.
        ls_log_ext-type        = ls_return-type.
        ls_log_ext-id          = ls_return-id.
        ls_log_ext-number      = ls_return-number.
        ls_log_ext-message     = ls_return-message.
        ls_log_ext-message_v1  = ls_return-message_v1.
        ls_log_ext-message_v2  = ls_return-message_v2.
        ls_log_ext-message_v3  = ls_return-message_v3.
        APPEND ls_log_ext TO gt_log_ext.

      ENDLOOP.
    ELSE.
      json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
      IF gs_data_lake-synch = zonec_guion OR
         gs_data_lake-last_update > gs_data_lake-last_synch.
        gv_change = zonec_x.
        gs_data_lake-last_synch = sy-datum.
        gs_data_lake-synch = zonec_x.
      ELSE.
        CLEAR gv_change.
      ENDIF.



      json_doc->reformat_data( EXPORTING i_change = gv_change i_deletion = gv_deletion CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
      lv_size = json_doc->get_json_size( ).
      IF lv_size < 9000000.
        CLEAR lv_key.
        LOOP AT gt_key INTO gs_key.
          CONCATENATE lv_key gs_key-key INTO lv_key SEPARATED BY space.
        ENDLOOP.

        IF i_alias = abap_true.
          DATA: lv_table TYPE zonta_dl_alias-alias_name.

          SELECT  SINGLE alias_name
            INTO  lv_table
            FROM  zonta_dl_alias
            WHERE tabname = gs_data_lake-tabname.

          IF sy-subrc NE 0.
            lv_table = gs_data_lake-tabname.
          ENDIF.
        ELSE.
          lv_table = gs_data_lake-tabname.
        ENDIF.



        CALL METHOD json_doc->send_json_http_con_log
          EXPORTING
            i_dest     = i_dest
          IMPORTING
            e_return   = lv_return
            e_size     = e_size
            e_records  = e_records
            e_response = lv_response
          CHANGING
            e_log      = ls_log_con.


        ls_nlog_ext-process         = i_conf-proceso.
        ls_nlog_ext-execution_date  = sy-datum.
        ls_nlog_ext-execution_time  = sy-uzeit.
        ls_nlog_ext-cdobjcl         = i_conf-cdobjcl.
        ls_nlog_ext-mestyp          = i_conf-mestyp.
        ls_nlog_ext-tabname         = gs_data_lake-tabname.

        lv_ret = lv_return.
        LOOP AT gt_key INTO gs_key.
          IF lv_response CS 'errorCode":0' OR lv_ret = 201.
            ls_return-type       = zonec_succ.
            ls_return-id         = zonec_zon_cl_dl.
            ls_return-number     = '002'.
            e_records            = 1.
          ELSE.
            ls_return-type       = zonec_error.
            ls_return-id         = zonec_zon_cl_dl.
            ls_return-number     = '000'.
            ls_return-message    = lv_response.
            ls_return-message_v3 = lv_response.
            CLEAR e_size.
            CLEAR e_records.
          ENDIF.
          ls_return-message_v1 = lv_table.
          ls_return-message_v2 = gs_key-key.
          APPEND ls_return TO gt_return.

          ls_log_ext-process     = i_conf-proceso.
          ls_log_ext-cdobjcl     = i_conf-cdobjcl.
          ls_log_ext-mestyp      = i_conf-mestyp.
          ls_log_ext-tabname     = gs_data_lake-tabname.
          ls_log_ext-key         = gs_key-key.
          ls_log_ext-type        = ls_return-type.
          ls_log_ext-id          = ls_return-id.
          ls_log_ext-number      = ls_return-number.
          ls_log_ext-message     = ls_return-message.
          ls_log_ext-message_v1  = ls_return-message_v1.
          ls_log_ext-message_v2  = ls_return-message_v2.
          ls_log_ext-message_v3  = ls_return-message_v3.
          APPEND ls_log_ext TO gt_log_ext.

          CLEAR:
          ls_nlog_ext-key_val,
          ls_nlog_ext-type,
          ls_nlog_ext-id,
          ls_nlog_ext-mess_number,
          ls_nlog_ext-message,
          ls_nlog_ext-message_v1,
          ls_nlog_ext-message_v2,
          ls_nlog_ext-message_v3,
          ls_nlog_ext-return_code,
          ls_nlog_ext-response.


          ls_nlog_ext-key_val       =  gs_key-key.
          ls_nlog_ext-type          = ls_return-type.
          ls_nlog_ext-id            = ls_return-id.
          ls_nlog_ext-mess_number   = ls_return-number.
          ls_nlog_ext-message       =  ls_return-message.
          ls_nlog_ext-message_v1    = ls_return-message_v1.
          ls_nlog_ext-message_v2    = ls_return-message_v2.
          ls_nlog_ext-message_v3    = ls_return-message_v3.
          ls_nlog_ext-return_code   = lv_return.
          ls_nlog_ext-response      = lv_response.
          APPEND ls_nlog_ext TO lt_nlog_ext.
        ENDLOOP.

        IF gv_change = zonec_x.
          UPDATE zonta_data_lake FROM gs_data_lake.
          IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
            COMMIT WORK .
          ENDIF.
        ENDIF.

        SELECT SINGLE low
          INTO lv_log_full
          FROM zonta_dl_param
          WHERE name = 'FULL_LOG'.
        IF NOT lv_log_full IS INITIAL.
          MODIFY zonta_log_con FROM ls_log_con.
          IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
            COMMIT WORK .
          ENDIF.

          MODIFY zonta_log_ext FROM TABLE lt_nlog_ext.
          IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
            COMMIT WORK .
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD send_kdoc_json_with_log.
    DATA: ls_data    TYPE  string,
          ls_datas   TYPE zonst_data,
          lv_size    TYPE zonde_num30,
          lv_records TYPE zonde_num30.


* Send the json
    CLEAR: lv_size, lv_records.
**********+++
    DATA: ls_return   TYPE bapiret2,
          lv_response TYPE string,
          lv_return   TYPE string,
          lv_ret      TYPE i,
          json_doc    TYPE REF TO zoncl_json_document,
*          lv_size     TYPE i,
          ls_context  TYPE zonst_log_ext,
          lv_key      TYPE string,
          ls_log_ext  TYPE zonst_log_ext.


    DATA:
      lv_string      TYPE string,
      lv_stini       TYPE timestamp,
      lv_stfin       TYPE timestamp,
      lo_http_client TYPE REF TO if_http_client,
      lv_destination TYPE rfcdes-rfcdest,
      lv_servicenr   TYPE rfcdisplay-rfcsysid,
      lv_server      TYPE rfcdisplay-rfchost,
      lv_path_prefix TYPE string,
      lv_err_string  TYPE string,
      lv_ret_code    TYPE sy-subrc,
      r_str          TYPE string,
      result_tab     TYPE TABLE OF string,
      lv_dest        TYPE rfcdest.

    DATA : lv_table TYPE char20,
           lv_low   TYPE zonta_dl_param-low.

    CLEAR lv_key.
    LOOP AT gt_key INTO gs_key.
      CONCATENATE lv_key gs_key-key INTO lv_key SEPARATED BY space.
    ENDLOOP.
    CLEAR:lv_string.
    GET TIME STAMP FIELD lv_stini.


    IF i_dest IS INITIAL.
      SELECT SINGLE low INTO lv_low ##WARN_OK
        FROM zonta_dl_param
        WHERE name = zoncl_oneconnect_values=>rfc_destination.
    ELSE.
      lv_low = i_dest.
    ENDIF.

    IF lv_low IS NOT INITIAL.
      lv_dest = lv_low.

      CALL METHOD cl_http_client=>create_by_destination
        EXPORTING
          destination              = lv_dest
        IMPORTING
          client                   = lo_http_client
        EXCEPTIONS
          destination_not_found    = 1
          internal_error           = 2
          argument_not_found       = 3
          destination_no_authority = 4
          plugin_not_active        = 5
          OTHERS                   = 6.

      DATA lv_payload_x TYPE xstring.


      CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
        EXPORTING
          text   = me->gv_json
        IMPORTING
          buffer = lv_payload_x.


      lo_http_client->request->set_method( 'POST' ).
      lo_http_client->request->set_content_type( 'text/plain' ). "'application/json' ).
      lo_http_client->request->set_data( lv_payload_x ).

* Sending the request
      lo_http_client->send(
                            EXCEPTIONS http_communication_failure = 1
                                       http_invalid_state         = 2 ).

* Receiving the response
      lo_http_client->receive( EXCEPTIONS  http_communication_failure = 1
                                           http_invalid_state         = 2
                                           http_processing_failed     = 3 ).
      IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
        COMMIT WORK .
      ENDIF.

      lo_http_client->response->get_status( IMPORTING  code   = lv_ret_code
                                                       reason = lv_err_string ).

      CLEAR lv_response .
      lv_response = lo_http_client->response->get_cdata( ).
      CLEAR result_tab .

      SPLIT lv_response AT cl_abap_char_utilities=>cr_lf INTO TABLE result_tab .

      CALL METHOD lo_http_client->close.
      lv_size = xstrlen( lv_payload_x ).

      GET TIME STAMP FIELD lv_stfin.
      FORMAT COLOR 3.

      FORMAT COLOR OFF.
    ENDIF.



    lv_ret = lv_return.
    LOOP AT gt_key INTO gs_key.
      IF lv_response CS 'errorCode":0' OR lv_ret = 201.
        ls_return-type       = zonec_succ.
        ls_return-id         = zonec_zon_cl_dl.
        ls_return-number     = '002'.
        e_records            = 1.
      ELSE.
        ls_return-type       = zonec_error.
        ls_return-id         = zonec_zon_cl_dl.
        ls_return-number     = '000'.
        ls_return-message    = lv_response.
        ls_return-message_v3 = lv_response.
        CLEAR e_size.
        CLEAR e_records.
      ENDIF.
      ls_return-message_v1 = lv_table.
      ls_return-message_v2 = gs_key-key.
      APPEND ls_return TO gt_return.

      ls_log_ext-process     = i_conf-proceso.
      ls_log_ext-cdobjcl     = i_conf-cdobjcl.
      ls_log_ext-mestyp      = i_conf-mestyp.
      ls_log_ext-tabname     = gs_data_lake-tabname.
      ls_log_ext-key         = gs_key-key.
      ls_log_ext-type        = ls_return-type.
      ls_log_ext-id          = ls_return-id.
      ls_log_ext-number      = ls_return-number.
      ls_log_ext-message     = ls_return-message.
      ls_log_ext-message_v1  = ls_return-message_v1.
      ls_log_ext-message_v2  = ls_return-message_v2.
      ls_log_ext-message_v3  = ls_return-message_v3.
      APPEND ls_log_ext TO gt_log_ext.
    ENDLOOP.

    gv_size = lv_size.

    CLEAR gs_metadata-data.
    CLEAR gt_metadata[].
    CLEAR gt_data[].
    FREE json_data.
    FREE json_doc.
  ENDMETHOD.


  METHOD send_material.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_mara_all   TYPE STANDARD TABLE OF mara,
      ls_mara       TYPE mara,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string,
      lv_ind        TYPE sy-index.

    DATA: rl_matnr TYPE RANGE OF matnr.
    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.


    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.


    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_matnr TYPE  zon_trsdsselopt,
          lt_werks TYPE  zon_trsdsselopt,
          lt_lgort TYPE  zon_trsdsselopt,
          lt_mtart TYPE  zon_trsdsselopt,
          lt_matkl TYPE  zon_trsdsselopt,
          lt_spras TYPE  zon_trsdsselopt.

    DATA r_objek   TYPE RANGE OF cuobn.
    DATA ls_objek  LIKE LINE OF r_objek.
    DATA lt_inob   TYPE TABLE OF inob.
    DATA lt_ausp   TYPE TABLE OF ausp.
    DATA lt_cabn   TYPE TABLE OF cabn.
    DATA lt_kssk   TYPE TABLE OF kssk.
    DATA lt_klah   TYPE TABLE OF klah.
    DATA lv_cuobj  TYPE char90.
    DATA ls_ausp   TYPE ausp.
    DATA lv_skip   TYPE boolean.
    DATA ls_inob   TYPE inob.

    DATA: lv_counter TYPE i.
    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.
    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <ls_tab>    TYPE any,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld.

    TYPES: BEGIN OF ty_mard,
             matnr TYPE mard-matnr,
           END OF ty_mard.

    DATA: lt_mard TYPE TABLE OF ty_mard.
    DATA: ls_mard TYPE ty_mard.

    lv_max = i_conf-no_registros.
    lv_where = ' = gt_mara-matnr '.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.

      SORT gt_columns BY tabname fldname.
    ENDIF.

    DATA: ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.


    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_matnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matnr[] ).
        WHEN go_values->so_werks.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
        WHEN go_values->so_lgort.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lgort[] ).
        WHEN go_values->so_mtart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_mtart[] ).
        WHEN go_values->so_matkl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matkl[] ).
        WHEN go_values->so_spras.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spras[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.

      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_mara[].
      IF NOT lt_lgort[] IS INITIAL OR NOT lt_werks[] IS INITIAL .

        SELECT matnr
        INTO TABLE lt_mard
        FROM mard
          WHERE matnr IN lt_matnr
          AND lgort IN lt_lgort[]
          AND werks IN lt_werks[]
          .
        IF sy-subrc = 0.
          SELECT *
            INTO TABLE gt_mara
            FROM mara
            FOR ALL ENTRIES IN lt_mard
            WHERE matnr = lt_mard-matnr
            AND mtart IN lt_mtart[]
            AND matkl IN lt_matkl[]
            .                                      "#EC CI_NO_TRANSFORM
        ENDIF.
      ELSE.
        SELECT *  FROM mara
          INTO TABLE gt_mara
          WHERE matnr IN lt_matnr
          AND mtart IN lt_mtart[]
          AND matkl IN lt_matkl[].
      ENDIF.
      IF lines( gt_mara ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_mara_all[] = gt_mara[].

    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_mara_all ).

    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_mara_all ).
      lv_registros = lv_totall.

      CLEAR gt_mara[].

      FIELD-SYMBOLS <lfs_mara> TYPE mara.
      LOOP AT lt_mara_all INTO ls_mara.
        APPEND INITIAL LINE TO gt_mara ASSIGNING <lfs_mara>.
        MOVE-CORRESPONDING ls_mara TO <lfs_mara>.
        DELETE TABLE lt_mara_all FROM ls_mara.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_mara_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].

        LOOP AT gs_metadata-metadata INTO ls_meta.
          APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
          MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
        ENDLOOP.

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_mara ).
        CHECK lv_lines > 0.

        lv_skip = abap_false.
        CASE gs_data_lake-priority.
          WHEN zonec_main.
            CLEAR <lt_tab>.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr  .
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr  .
            ELSE.
              lv_where = ' = gt_mara-matnr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF lv_fields CS 'SPRAS'.
              lv_where = 'spras not in lt_spras[]'.
              DELETE <lt_tab> WHERE (lv_where).
            ENDIF.

          WHEN zonec_clases.
            lv_skip = abap_true.
            CLEAR gt_key[].
            LOOP AT gt_mara INTO ls_mara.
              gs_key-key = ls_mara-matnr.
              APPEND gs_key TO gt_key.
            ENDLOOP.

            READ TABLE gt_data_lake INTO gs_data_lake WITH KEY tabname = 'INOB'.
            IF sy-subrc = 0.
              lv_tab = gs_data_lake-tabname.
              me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
              CLEAR lr_itab.
              CREATE DATA lr_itab TYPE HANDLE go_tdescr.
              ASSIGN lr_itab->* TO <lt_tab>.
              CLEAR: lt_rfc_db_fld[].
              LOOP AT gs_metadata-metadata INTO ls_meta.
                APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
                MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
              ENDLOOP.
              me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

* Read table INOB in order to find the links
              LOOP AT gt_mara INTO ls_mara.
                ls_objek-sign     = 'I'.
                ls_objek-option   = 'EQ'.
                ls_objek-low      = ls_mara-matnr.
                APPEND ls_objek TO r_objek.
              ENDLOOP.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE lt_inob FROM (gs_data_lake-tabname) WHERE klart = '001' AND objek IN r_objek .
              IF lt_inob IS NOT INITIAL.
                CLEAR r_objek.
                LOOP AT lt_inob INTO ls_inob.
                  ls_objek-sign     = 'I'.
                  ls_objek-option   = 'EQ'.
                  ls_objek-low      = ls_inob-cuobj.
                  APPEND ls_objek TO r_objek.
                ENDLOOP.
              ENDIF.
            ENDIF.

            READ TABLE gt_data_lake INTO gs_data_lake WITH KEY tabname = 'AUSP'.
            IF sy-subrc = 0.
              lv_tab = gs_data_lake-tabname.
              me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
              CLEAR lr_itab.
              CREATE DATA lr_itab TYPE HANDLE go_tdescr.
              ASSIGN lr_itab->* TO <lt_tab>.
              CLEAR: lt_rfc_db_fld[].

              LOOP AT gs_metadata-metadata INTO ls_meta.
                APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
                MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
              ENDLOOP.

              me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE lt_ausp FROM (gs_data_lake-tabname) WHERE klart = '001' AND objek IN r_objek.
              CLEAR gs_eventid_data.
              CLEAR gt_eventid_data[].

              LOOP AT lt_ausp INTO ls_ausp.
                lv_ind = sy-tabix.
                LOOP AT  lt_inob INTO ls_inob.
                  lv_cuobj = ls_inob-cuobj.
                  IF lv_cuobj = ls_ausp-objek.
                    ls_ausp-objek = ls_inob-objek.
                  ENDIF.
                ENDLOOP.
                MODIFY lt_ausp FROM ls_ausp INDEX lv_ind.
                IF me->gv_eventid_active = abap_true.
                  gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
                  gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
                  gs_eventid_data-main_key_val = ls_ausp-objek.
                  gs_eventid_data-sec_key_val  = ls_ausp-objek.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_ausp-objek BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                  me->add_eventid_data( ).
                ENDIF.
              ENDLOOP.

              IF lt_ausp IS NOT INITIAL.
                IF i_parameters-p_alias = abap_true.
                  CALL METHOD zoncl_json_document=>create_with_data_alias
                    EXPORTING
                      data          = lt_ausp
                      alias         = gt_columns[]
                      table         = gs_data_lake-tabname
                      eventid_data  = gt_eventid_data[]
                    RECEIVING
                      json_document = json_data.
                ELSE.
                  json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[]  ).
                ENDIF.
                me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
                me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
              ENDIF.
              CLEAR: gt_return[], gt_eventid_data[].
            ENDIF.  "AUSP

**CABN
            READ TABLE gt_data_lake INTO gs_data_lake WITH KEY tabname = 'CABN'.
            IF sy-subrc  = 0 AND lt_ausp IS NOT INITIAL.
              lv_tab = gs_data_lake-tabname.
              me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
              CLEAR lr_itab.
              CREATE DATA lr_itab TYPE HANDLE go_tdescr.
              ASSIGN lr_itab->* TO <lt_tab>.
              CLEAR: lt_rfc_db_fld[].

              LOOP AT gs_metadata-metadata INTO ls_meta.
                APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
                MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
              ENDLOOP.
              me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).
              CLEAR lt_cabn.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE lt_cabn FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_ausp WHERE atinn = lt_ausp-atinn.

              SORT lt_cabn BY atnam.
              DELETE ADJACENT DUPLICATES FROM lt_cabn COMPARING atnam.
              SORT lt_ausp BY atinn.

              IF me->gv_eventid_active = abap_true.
                CLEAR gs_eventid_data.
                CLEAR gt_eventid_data[].
                DATA: ls_cabn like line of lt_cabn.
                LOOP AT lt_cabn INTO ls_cabn.
                  LOOP AT lt_ausp INTO ls_ausp WHERE atinn = ls_cabn-atinn.
                    gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
                    gs_eventid_data-sec_key_att  = 'ATINN'.
                    gs_eventid_data-main_key_val = ls_ausp-objek.
                    gs_eventid_data-sec_key_val  = ls_ausp-atinn.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_ausp-objek BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                    me->add_eventid_data( ).
                  ENDLOOP.
                ENDLOOP.
              ENDIF.

              IF lt_cabn IS NOT INITIAL.
                IF i_parameters-p_alias = abap_true.

                  CALL METHOD zoncl_json_document=>create_with_data_alias
                    EXPORTING
                      data          = lt_cabn
                      alias         = gt_columns[]
                      table         = gs_data_lake-tabname
                      eventid_data  = gt_eventid_data[]
                    RECEIVING
                      json_document = json_data.
                ELSE.
                  json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[]  ).
                ENDIF.
                me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
                me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
              ENDIF.
              CLEAR: gt_return[], gt_eventid_data[].
            ENDIF.  "CABN

******KSSK
            READ TABLE gt_data_lake INTO gs_data_lake WITH KEY tabname = 'KSSK'.
            IF sy-subrc  = 0 AND lt_ausp IS NOT INITIAL.
              lv_tab = gs_data_lake-tabname.
              me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
              CLEAR lr_itab.
              CREATE DATA lr_itab TYPE HANDLE go_tdescr.
              ASSIGN lr_itab->* TO <lt_tab>.
              CLEAR: lt_rfc_db_fld[].
              LOOP AT gs_metadata-metadata INTO ls_meta.
                APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
                MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
              ENDLOOP.
              me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).
              CLEAR lt_kssk.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE lt_kssk FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_ausp WHERE objek = lt_ausp-objek.

              IF me->gv_eventid_active = abap_true.
                CLEAR gs_eventid_data.
                CLEAR gt_eventid_data[].
                DATA: ls_kssk like line of lt_kssk.
                LOOP AT lt_kssk INTO ls_kssk.
                  gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
                  gs_eventid_data-sec_key_att  = 'OBJEK'.
                  gs_eventid_data-main_key_val = ls_kssk-objek.
                  gs_eventid_data-sec_key_val  = ls_kssk-objek.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_kssk-objek BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                  me->add_eventid_data( ).
                ENDLOOP.
              ENDIF.

              IF lt_kssk IS NOT INITIAL.
                IF i_parameters-p_alias = abap_true.
                  CALL METHOD zoncl_json_document=>create_with_data_alias
                    EXPORTING
                      data          = lt_kssk
                      alias         = gt_columns[]
                      table         = gs_data_lake-tabname
                      eventid_data  = gt_eventid_data[]
                    RECEIVING
                      json_document = json_data.
                ELSE.
                  json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[]  ).
                ENDIF.
                me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
                me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
              ENDIF.
              CLEAR: gt_return[], gt_eventid_data[].
            ENDIF.  "KSSK

******KLAH
            READ TABLE gt_data_lake INTO gs_data_lake WITH KEY tabname = 'KLAH'.
            IF sy-subrc  = 0 AND lt_kssk IS NOT INITIAL.
              lv_tab = gs_data_lake-tabname.
              me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
              CLEAR lr_itab.
              CREATE DATA lr_itab TYPE HANDLE go_tdescr.
              ASSIGN lr_itab->* TO <lt_tab>.
              CLEAR: lt_rfc_db_fld[].
              LOOP AT gs_metadata-metadata INTO ls_meta.
                APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
                MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
              ENDLOOP.
              me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).
              CLEAR lt_klah.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE lt_klah FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_kssk WHERE clint = lt_kssk-clint.

              IF me->gv_eventid_active = abap_true.
                SORT lt_kssk BY clint.
                CLEAR gs_eventid_data.
                CLEAR gt_eventid_data[].
                data: ls_klah like line of lt_klah.
                LOOP AT lt_klah INTO ls_klah.
                  READ TABLE lt_kssk INTO ls_kssk WITH KEY clint = ls_klah-clint BINARY SEARCH.
                  IF sy-subrc = 0.
                    gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
                    gs_eventid_data-sec_key_att  = 'CLINT'.
                    gs_eventid_data-main_key_val = ls_kssk-objek.
                    gs_eventid_data-sec_key_val  = ls_klah-clint.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_kssk-objek BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                    me->add_eventid_data( ).
                  ENDIF.
                ENDLOOP.
              ENDIF.

              IF lt_klah IS NOT INITIAL.
                IF i_parameters-p_alias = abap_true.
                  SORT lt_klah BY clint.
                  DELETE ADJACENT DUPLICATES FROM lt_klah COMPARING clint.
                  CALL METHOD zoncl_json_document=>create_with_data_alias
                    EXPORTING
                      data          = lt_klah
                      alias         = gt_columns[]
                      table         = gs_data_lake-tabname
                      eventid_data  = gt_eventid_data[]
                    RECEIVING
                      json_document = json_data.
                ELSE.
                  json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[]  ).
                ENDIF.
                me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
                me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
              ENDIF.
            ENDIF.
            CLEAR: gt_return[], gt_eventid_data[].
            CLEAR <lt_tab>.
*            ENDLOOP.
            DELETE gt_data_lake WHERE priority = zonec_clases.
            CLEAR gt_key[].
          WHEN OTHERS.
        ENDCASE.

        IF lv_skip = abap_false.
          CLEAR gt_key[].
          CLEAR gs_eventid_data.
          CLEAR gt_eventid_data[].
          gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
          gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

          SORT gt_eventid_data_main BY main_key_val.
          LOOP AT gt_mara INTO ls_mara.
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_mara-matnr.
              CASE gs_data_lake-priority .
                WHEN zonec_main
                  OR zonec_secondary
                  OR zonec_special.
                  gs_eventid_data-sec_key_val  = ls_mara-matnr.
                  IF gs_data_lake-priority = zonec_main.
                    GET TIME STAMP FIELD lv_time_stamp.
                    CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                    lv_timestamp = lv_time_stamp.
                    gs_eventid_data-timestamp = lv_timestamp.
                  ENDIF.

                  IF gs_data_lake-priority NE zonec_main.
                    READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_mara-matnr BINARY SEARCH.
                    gs_eventid_data-timestamp = ls_eventid-timestamp.
                  ENDIF.
                  APPEND gs_eventid_data TO gt_eventid_data.
              ENDCASE.
            ENDIF.

            gs_key-key = ls_mara-matnr.
            APPEND gs_key TO gt_key.
          ENDLOOP.

          IF gs_data_lake-priority = zonec_main.
            gt_eventid_data_main[] = gt_eventid_data[].
            SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
            DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          ENDIF.

          SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
            IF i_parameters-p_alias = abap_true.
              CALL METHOD zoncl_json_document=>create_with_data_alias
                EXPORTING
                  data          = <lt_tab>
                  alias         = gt_columns[]
                  table         = gs_data_lake-tabname
                  eventid_data  = gt_eventid_data[]
                RECEIVING
                  json_document = json_data.
            ELSE.
              json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
            ENDIF.
            me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
            me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
            CLEAR gt_return[].
          ENDIF.
        ENDIF.  "lv_skip
      ENDLOOP.

      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_mara[].

    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.


  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_material_kdoc.

    DATA:
      lt_rfc_db_fld      TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld      TYPE rfc_db_fld,
      lr_itab            TYPE REF TO data,
      lr_dist            TYPE REF TO data,
      lr_itabt           TYPE REF TO data,
      lr_itabn           TYPE REF TO data,
      lv_tab             TYPE dd02l-tabname,
      lv_tabn            TYPE dd02l-tabname,
      lv_matnr           TYPE matnr,
      lv_delete          TYPE string,
      lv_temp            TYPE string,
      lv_jsont           TYPE string,
      lt_mara_all        TYPE STANDARD TABLE OF mara,
      lt_alias           TYPE STANDARD TABLE OF zonta_dl_alias,
      ls_mara            TYPE mara,
      ls_alias           TYPE zonta_dl_alias,
      lv_lines           TYPE i,
      lv_lines_dist      TYPE i,
      lv_index_dist      TYPE sy-tabix,
      lv_max             TYPE i,
      lv_registros       TYPE i,
      lv_size            TYPE zonde_num30,
      lv_key             TYPE string,
      lv_fields          TYPE string,
      lv_fieldsn         TYPE string,
      lv_fields_dist     TYPE string,
      lv_response        TYPE string,
      lv_records         TYPE zonde_num30,
      lv_where           TYPE string,
      lv_where1          TYPE string,
      lv_where2          TYPE string,
      lv_ind             TYPE sy-index,
      lv_json_child      TYPE string,
      lv_json_child_temp TYPE string,
      lv_subkey          TYPE string,
      lv_new_mat         TYPE boolean.

    DATA: rl_matnr TYPE RANGE OF matnr.
    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA:          lv_exist TYPE boolean.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.



    DATA: lv_len       TYPE i,
          lv_json_data TYPE string,
          lv_segmentt  TYPE string,
          lv_segment   TYPE string.

    FIELD-SYMBOLS:
      <fs_kdoc>       TYPE zonst_kdoc_base,
      <fs_kdoc_child> TYPE zonst_kdoc_base.

    DATA: ls_child TYPE zonta_kdoc_cust,
          lt_child TYPE STANDARD TABLE OF zonta_kdoc_cust,
          lt_kdoc  TYPE zontt_kdoc_base,
          lt_metak TYPE zontt_kdoc_base,
          ls_kdoc  TYPE zonst_kdoc_base,
          ls_metak TYPE zonst_kdoc_base.


    FIELD-SYMBOLS: <fs_child> TYPE zonta_kdoc_cust.
    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_matnr TYPE  zon_trsdsselopt,
          lt_werks TYPE  zon_trsdsselopt,
          lt_lgort TYPE  zon_trsdsselopt,
          lt_mtart TYPE  zon_trsdsselopt,
          lt_matkl TYPE  zon_trsdsselopt,
          lt_spras TYPE  zon_trsdsselopt.


    DATA lv_skip   TYPE boolean.
    DATA ls_inob   TYPE inob.
    DATA lv_index  TYPE i.
    DATA lv_index_mat  TYPE i.
    DATA lv_index_temp  TYPE i.
    DATA lv_total_lines TYPE i.
    DATA ls_data_lake TYPE zonta_data_lake.

    DATA: lv_counter TYPE i.
    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>        TYPE table,
      <lt_tabn>       TYPE table,
      <lt_dist>       TYPE table,
      <lt_tabt>       TYPE table,
      <lt_send>       TYPE table,
      <ls_tab>        TYPE any,
      <ls_dist>       TYPE any,
      <lv_fldval>     TYPE any,
      <ls_rfc>        TYPE rfc_db_fld,
      <fs_struct>     TYPE any,
      <fs_dist_temp>  TYPE any,
      <lv_value>      TYPE any,
      <lv_value_temp> TYPE any,
      <lv_val_sec>    TYPE any,
      <ls_send>       TYPE any.


    TYPES: BEGIN OF ty_mard,
             matnr TYPE mard-matnr,
           END OF ty_mard.

    TYPES :BEGIN OF ty_json,
             json TYPE string,
           END     OF ty_json.

    DATA: lt_json TYPE STANDARD TABLE OF ty_json.


    DATA: lt_mard TYPE TABLE OF ty_mard.
    DATA: ls_mard TYPE ty_mard.
    DATA: lv_end_of_record TYPE boolean.

    lv_max = i_conf-no_registros.
    lv_where = ' = gt_mara-matnr '.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.


    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.

      SORT gt_columns BY tabname fldname.

      SELECT *
        INTO TABLE lt_alias
        FROM zonta_dl_alias
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
    ENDIF.

    DATA: lv_keep TYPE boolean.

*****************+READ KDOC structure
    DATA: lt_idoc       TYPE STANDARD TABLE OF zonta_kdoc_cust,
          lt_idoc_all   TYPE STANDARD TABLE OF zonta_kdoc_cust,
          ls_idoc       TYPE zonta_kdoc_cust,
          ls_idoc_child TYPE zonta_kdoc_cust,
          ls_idoc_gral  TYPE zonta_kdoc_cust.

    SELECT *
      INTO TABLE lt_idoc
      FROM zonta_kdoc_cust
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.
    SORT lt_idoc BY klevel.

    SELECT *
      INTO TABLE gt_data_lake
      FROM zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl.                       "'BUS1001'.
    SORT gt_data_lake BY priority.

    DATA: ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.


    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_matnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matnr[] ).
        WHEN go_values->so_werks.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
        WHEN go_values->so_lgort.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lgort[] ).
        WHEN go_values->so_mtart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_mtart[] ).
        WHEN go_values->so_matkl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_matkl[] ).
        WHEN go_values->so_spras.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spras[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.

      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_mara[].
      IF NOT lt_lgort[] IS INITIAL OR NOT lt_werks[] IS INITIAL .

        SELECT matnr
        INTO TABLE lt_mard
        FROM mard
          WHERE matnr IN lt_matnr
          AND lgort IN lt_lgort[]
          AND werks IN lt_werks[]
          .
        IF sy-subrc = 0.
          SELECT *
            INTO TABLE gt_mara
            FROM mara
            FOR ALL ENTRIES IN lt_mard
            WHERE matnr = lt_mard-matnr
            AND mtart IN lt_mtart[]
            AND matkl IN lt_matkl[]
            .                                      "#EC CI_NO_TRANSFORM
        ENDIF.
      ELSE.
        SELECT *  FROM mara
          INTO TABLE gt_mara
          WHERE matnr IN lt_matnr
          AND mtart IN lt_mtart[]
          AND matkl IN lt_matkl[].
      ENDIF.
      IF lines( gt_mara ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.


* Build Metadata for all needed tables.
    SORT lt_alias BY tabname.
    LOOP AT gt_data_lake INTO gs_data_lake.
      lv_tab = gs_data_lake-tabname.
      me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
      me->prepare_kdoc_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
      REPLACE   '{ "itab"' IN  gv_json WITH space.
      REPLACE ': [{"table"' IN gv_json WITH  '{"table"'.
      REPLACE   ',"" : []}] ' IN  gv_json WITH space.
      APPEND INITIAL LINE TO lt_kdoc ASSIGNING <fs_kdoc>.
      READ TABLE lt_alias INTO ls_alias WITH KEY tabname = gs_data_lake-tabname BINARY SEARCH.
      IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
        <fs_kdoc>-alias        = ls_alias-alias_name.
      ENDIF.
      <fs_kdoc>-tabname        = gs_data_lake-tabname.
      <fs_kdoc>-json_metadata  = gv_json.
    ENDLOOP.

*********++
    SORT lt_kdoc BY tabname.
    LOOP AT lt_idoc INTO ls_idoc WHERE klevel = '03'.
      READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
      IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
        lv_tab = ls_alias-alias_name.
      ELSE.
        lv_tab = ls_idoc-tabname.
      ENDIF.

      READ TABLE lt_kdoc ASSIGNING <fs_kdoc> WITH KEY tabname = ls_idoc-parent_tabname BINARY SEARCH.
      IF sy-subrc = 0.
        gv_json =  <fs_kdoc>-json_metadata.
        lv_segmentt = gv_json.
        lv_len = strlen( lv_segmentt ).
        lv_len = lv_len - 3.
        lv_segment = lv_segmentt+lv_len(3).
        IF lv_segment = '] }'.
          gv_json = lv_segmentt(lv_len).
        ENDIF.
        CONCATENATE gv_json ',{"fieldname" :"' lv_tab '","offset" :0,"length" :"00","type" :"table","fieldtext" :"' lv_tab '","keyflag" :""}] }' INTO gv_json.
        <fs_kdoc>-json_metadata = gv_json.
      ENDIF.
    ENDLOOP.

    LOOP AT lt_idoc INTO ls_idoc WHERE klevel = '02'.
      READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
      IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
        lv_tab = ls_alias-alias_name.
      ELSE.
        lv_tab = ls_idoc-tabname.
      ENDIF.

      READ TABLE lt_kdoc ASSIGNING <fs_kdoc> WITH KEY tabname = ls_idoc-parent_tabname BINARY SEARCH.
      IF sy-subrc = 0.
        gv_json = <fs_kdoc>-json_metadata.
        lv_segmentt = gv_json.
        lv_len = strlen( lv_segmentt ).
        lv_len = lv_len - 3.
        lv_segment = lv_segmentt+lv_len(3).
        IF lv_segment = '] }'.
          gv_json = lv_segmentt(lv_len).
        ENDIF.
        CONCATENATE gv_json ',{"fieldname" :"' lv_tab '","offset" :0,"length" :"00","type" :"table","fieldtext" :"' lv_tab '","keyflag" :""}] }' INTO gv_json.
        <fs_kdoc>-json_metadata = gv_json.
      ENDIF.
    ENDLOOP.

************
* Create JSON with Metatada info
    CLEAR gv_json_metadata.
    gv_json_metadata = '{"tables": [{ "metadata": ['.
    SORT lt_idoc BY klevel tabname.
    SORT lt_kdoc BY tabname.
    DESCRIBE TABLE lt_idoc LINES lv_total_lines.
    lv_index = 0.
    LOOP AT lt_idoc INTO ls_idoc.
      lv_index = lv_index + 1.
      READ TABLE lt_kdoc INTO ls_kdoc WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
      IF sy-subrc = 0.
        IF lv_index < lv_total_lines.
          CONCATENATE gv_json_metadata ls_kdoc-json_metadata ',' INTO gv_json_metadata.
        ELSE.
          CONCATENATE gv_json_metadata ls_kdoc-json_metadata  INTO gv_json_metadata.
        ENDIF.
      ENDIF.
    ENDLOOP.
*    CONCATENATE gv_json_metadata ']}]}' INTO gv_json_metadata.
*     CONCATENATE gv_json_metadata ']},' INTO gv_json_metadata.
    CONCATENATE gv_json_metadata '],' INTO gv_json_metadata.
* End of METADATA

    lt_mara_all[] = gt_mara[].

    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_mara_all ).

    lv_registros = lv_totall.

**** Read DATA
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_mara_all ).
      lv_registros = lv_totall.

      CLEAR gt_mara[].

      FIELD-SYMBOLS <lfs_mara> TYPE mara.
      LOOP AT lt_mara_all INTO ls_mara.
        APPEND INITIAL LINE TO gt_mara ASSIGNING <lfs_mara>.
        MOVE-CORRESPONDING ls_mara TO <lfs_mara>.
        DELETE TABLE lt_mara_all FROM ls_mara.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_mara_all ).

      CLEAR lt_kdoc[].

      SORT lt_idoc BY klevel ASCENDING.
      LOOP AT lt_idoc INTO ls_idoc_gral.
        CLEAR gv_json.

        READ TABLE gt_data_lake INTO gs_data_lake WITH KEY tabname = ls_idoc_gral-tabname.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.
        CREATE DATA lr_dist TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_mara ).
        CHECK lv_lines > 0.

        lv_skip = abap_false.

* Do the selection for single ITEMS
        IF gs_data_lake-priority = zonec_main OR
          ( gs_data_lake-priority = zonec_secondary AND ls_idoc_gral-klevel NE zonec_level_03 AND ls_idoc_gral-is_parent = abap_false ).
          IF gs_data_lake-priority = zonec_main.
            CLEAR <lt_tab>.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr  .
          ELSEIF  gs_data_lake-priority = zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr  .
            ELSE.
              lv_where = ' = gt_mara-matnr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF lv_fields CS 'SPRAS'.
              lv_where = 'spras not in lt_spras[]'.
              DELETE <lt_tab> WHERE (lv_where).
            ENDIF.
          ENDIF.

          lv_end_of_record = abap_false.
          LOOP AT gt_mara INTO ls_mara.
            CLEAR lr_itabt.
            CREATE DATA lr_itabt TYPE HANDLE go_tdescr.
            ASSIGN lr_itabt->* TO <lt_tabt>.
            lv_end_of_record = abap_false.

            CLEAR: gt_key[], gt_eventid_data[].
            IF me->gv_eventid_active = abap_true.
              gs_eventid_data-main_key_val = ls_mara-matnr.
              gs_eventid_data-sec_key_val  = ls_mara-matnr.
              GET TIME STAMP FIELD lv_time_stamp.
              CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
              lv_timestamp = lv_time_stamp.
              gs_eventid_data-timestamp = lv_timestamp.
              APPEND gs_eventid_data TO gt_eventid_data.
            ENDIF.
            gs_key-key = ls_mara-matnr.
            APPEND gs_key TO gt_key.

            LOOP AT <lt_tab> ASSIGNING <fs_struct>.
              ASSIGN COMPONENT 'MATNR' OF STRUCTURE <fs_struct> TO <lv_value>.
              IF <lv_value> IS ASSIGNED AND <lv_value> = ls_mara-matnr.
                APPEND INITIAL LINE TO <lt_tabt> ASSIGNING <ls_send>.
                <ls_send> = <fs_struct>.
              ENDIF.
            ENDLOOP.

            IF gv_error_no_data = abap_false AND <lt_tabt> IS ASSIGNED AND NOT <lt_tabt> IS INITIAL.
              IF i_parameters-p_alias = abap_true.
                CALL METHOD zoncl_json_document=>create_with_data_alias
                  EXPORTING
                    data          = <lt_tabt>
                    alias         = gt_columns[]
                    table         = gs_data_lake-tabname
                    eventid_data  = gt_eventid_data[]
                    i_endof_rec   = lv_end_of_record
                  RECEIVING
                    json_document = json_data.
              ELSE.
                json_data = zoncl_json_document=>create_with_data( data = <lt_tabt> eventid_data = gt_eventid_data[]  i_endof_rec = lv_end_of_record ).
              ENDIF.


              APPEND INITIAL LINE TO lt_kdoc ASSIGNING <fs_kdoc>.
              READ TABLE lt_alias INTO ls_alias WITH KEY tabname = gs_data_lake-tabname BINARY SEARCH.
              IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
                <fs_kdoc>-alias        = ls_alias-alias_name.
                lv_tab = <fs_kdoc>-alias.
              ENDIF.
              <fs_kdoc>-tabname        = gs_data_lake-tabname.
              IF lv_tab IS INITIAL.
                lv_tab = <fs_kdoc>-tabname.
              ENDIF.
              CONCATENATE  '{"table": "' lv_tab  '",' INTO gv_json.

              CALL METHOD json_data->get_json_string
                IMPORTING
                  e_json = lv_jsont.
              REPLACE FIRST OCCURRENCE OF '{' IN lv_jsont WITH space.
*              REPLACE '"itab"' IN lv_jsont WITH space.
*              REPLACE REGEX '.$' IN lv_jsont WITH space.

              CONCATENATE gv_json lv_jsont INTO <fs_kdoc>-json_data.
              <fs_kdoc>-key            = ls_mara-matnr.
            ENDIF.
          ENDLOOP.

* READ THE NESTED ITEMS
        ELSEIF gs_data_lake-priority = zonec_secondary AND ls_idoc_gral-klevel = zonec_level_02 AND ls_idoc_gral-is_parent = abap_true.
          ASSIGN lr_dist->* TO <lt_dist>.
          CLEAR <lt_tab>.
          CLEAR <lt_dist>.
          CONCATENATE ls_idoc_gral-primary_key ls_idoc_gral-secondary_key INTO lv_fields_dist SEPARATED BY space.
          SELECT  DISTINCT (lv_fields_dist) INTO CORRESPONDING FIELDS OF TABLE <lt_dist> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr .

          lv_lines_dist = lines( <lt_dist> ).
          CLEAR lv_json_child.
          READ TABLE <lt_dist> ASSIGNING <ls_dist> INDEX 1.
          IF sy-subrc = 0.
            ASSIGN COMPONENT ls_idoc_gral-primary_key OF STRUCTURE <ls_dist> TO <lv_value>.
            lv_matnr = <lv_value>.
          ENDIF.

          CLEAR gv_json.
          LOOP AT <lt_dist> ASSIGNING <ls_dist>.
            lv_index_dist = sy-tabix.
            CLEAR gv_json.

            ASSIGN COMPONENT ls_idoc_gral-primary_key OF STRUCTURE <ls_dist> TO <lv_value>.
            ASSIGN COMPONENT ls_idoc_gral-secondary_key OF STRUCTURE <ls_dist> TO <lv_val_sec>.
            lv_matnr = <lv_value>.
            lv_subkey = <lv_val_sec>.

            CONCATENATE ls_idoc_gral-primary_key  ' = ' zonec_apost <lv_value> zonec_apost INTO lv_where1.
            CONCATENATE ls_idoc_gral-secondary_key ' = ' zonec_apost  <lv_val_sec> zonec_apost INTO lv_where2.
            CONCATENATE lv_where1 ' and ' lv_where2 INTO lv_where SEPARATED BY space.

            TRY.
                CLEAR <lt_tab>.
                SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) WHERE (lv_where) .
              CATCH cx_sy_dynamic_osql_error.
            ENDTRY.
            IF lv_fields CS 'SPRAS'.
              lv_where = 'spras not in lt_spras[]'.
              DELETE <lt_tab> WHERE (lv_where).
            ENDIF.


            IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
              IF i_parameters-p_alias = abap_true.
                CALL METHOD zoncl_json_document=>create_with_data_alias
                  EXPORTING
                    data          = <lt_tab>
                    alias         = gt_columns[]
                    table         = gs_data_lake-tabname
                    eventid_data  = gt_eventid_data[]
                    i_endof_rec   = lv_end_of_record
                  RECEIVING
                    json_document = json_data.
              ELSE.
                json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[]  i_endof_rec = lv_end_of_record ).
              ENDIF.

              READ TABLE lt_alias INTO ls_alias WITH KEY tabname = gs_data_lake-tabname BINARY SEARCH.
              IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
                lv_tab           = ls_alias-alias_name.
              ENDIF.

              IF lv_index_dist = 1 OR lv_new_mat = abap_true.
                CONCATENATE  '{"table": "' lv_tab '", "itab" :[' INTO gv_json.
              ELSE.
                gv_json = zonec_coma.
              ENDIF.

              CALL METHOD json_data->get_json_string
                IMPORTING
                  e_json = lv_jsont.
              REPLACE FIRST OCCURRENCE OF '{' IN lv_jsont WITH space.
              REPLACE FIRST OCCURRENCE OF ':' IN lv_jsont WITH space.
              REPLACE FIRST OCCURRENCE OF '[' IN lv_jsont WITH space.
              REPLACE '"itab"' IN lv_jsont WITH space.
              "}] }
              REPLACE REGEX '.$' IN lv_jsont WITH space. "removing }
              REPLACE REGEX '.$' IN lv_jsont WITH space. "removing ]
              REPLACE REGEX '.$' IN lv_jsont WITH space. "removing space
              REPLACE REGEX '.$' IN lv_jsont WITH space. "removing }

              CONCATENATE lv_json_child gv_json lv_jsont INTO lv_json_child.
            ENDIF.

* Search for the last level
            LOOP AT lt_idoc INTO ls_idoc WHERE parent_tabname = gs_data_lake-tabname.
              CLEAR lv_jsont.

              READ TABLE gt_data_lake INTO ls_data_lake WITH KEY tabname = ls_idoc-tabname.

              lv_tabn = ls_data_lake-tabname.
              me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

              CLEAR lr_itabn.
              CREATE DATA lr_itabn TYPE HANDLE go_tdescr.
              ASSIGN lr_itabn->* TO <lt_tabn>.
              CLEAR: lt_rfc_db_fld[].
              CLEAR <lt_tabn>.

              me->get_fields_clause( EXPORTING i_table = lv_tabn CHANGING e_fields = lv_fieldsn ).

              TRY.
                  SELECT (lv_fieldsn) INTO CORRESPONDING FIELDS OF TABLE <lt_tabn>  FROM (ls_data_lake-tabname) WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
              IF lv_fields CS 'SPRAS'.
                lv_where = 'spras not in lt_spras[]'.
                DELETE <lt_tabn> WHERE (lv_where).
              ENDIF.


              IF gv_error_no_data = abap_false AND <lt_tabn> IS ASSIGNED AND NOT <lt_tabn> IS INITIAL.
                IF i_parameters-p_alias = abap_true.
                  CALL METHOD zoncl_json_document=>create_with_data_alias
                    EXPORTING
                      data          = <lt_tabn>
                      alias         = gt_columns[]
                      table         = ls_data_lake-tabname
                      eventid_data  = gt_eventid_data[]
                      i_endof_rec   = lv_end_of_record
                    RECEIVING
                      json_document = json_data.
                ELSE.
                  json_data = zoncl_json_document=>create_with_data( data = <lt_tabn> eventid_data = gt_eventid_data[]  i_endof_rec = lv_end_of_record ).
                ENDIF.

                READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_data_lake-tabname BINARY SEARCH.
                IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
                  lv_tabn = ls_alias-alias_name.
                ELSE.
                  lv_tabn = ls_data_lake-tabname.
                ENDIF.

                CONCATENATE  ', "table": " ' lv_tabn '", "itab"' INTO gv_json.

                CALL METHOD json_data->get_json_string
                  IMPORTING
                    e_json = lv_jsont.
                REPLACE FIRST OCCURRENCE OF '{' IN lv_jsont WITH space.
                REPLACE '"itab"' IN lv_jsont WITH space.
                CONCATENATE lv_json_child gv_json lv_jsont INTO lv_json_child.
              ELSE.
                READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_data_lake-tabname BINARY SEARCH.
                IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
                  lv_tabn = ls_alias-alias_name.
                ELSE.
                  lv_tabn = ls_data_lake-tabname.
                ENDIF.

                CONCATENATE  ', "table": " ' lv_tabn '", "itab" :[ {} ] }' INTO gv_json.
*                {"table": "PLANT_DATA_MAT", "itab" :[ {}] }
                CONCATENATE lv_json_child gv_json lv_jsont INTO lv_json_child.
              ENDIF.
              lv_subkey = <lv_val_sec>.
            ENDLOOP.

            lv_new_mat = abap_false.
            lv_index_temp = lv_index_dist + 1.
            IF <lv_value_temp> IS ASSIGNED.
              CLEAR <lv_value_temp>.
            ENDIF.
            IF <fs_dist_temp> IS ASSIGNED.
              CLEAR <fs_dist_temp>.
            ENDIF.

            READ TABLE <lt_dist> ASSIGNING <fs_dist_temp> INDEX lv_index_temp.
            ASSIGN COMPONENT ls_idoc_gral-primary_key OF STRUCTURE <fs_dist_temp> TO <lv_value_temp>.
            IF <lv_value_temp> NE lv_matnr. "<lv_value>.
              CONCATENATE lv_json_child ']}' INTO lv_json_child.
              APPEND INITIAL LINE TO lt_kdoc ASSIGNING <fs_kdoc>.
              <fs_kdoc>-alias   = lv_tab.
              <fs_kdoc>-tabname = gs_data_lake-tabname.
              <fs_kdoc>-key     = lv_matnr.
              <fs_kdoc>-subkey  = lv_subkey.
              <fs_kdoc>-json_data = lv_json_child.
              CLEAR lv_json_child_temp.
              CLEAR lv_json_child.
              lv_new_mat = abap_true.
            ENDIF.
          ENDLOOP.

        ENDIF.  "all if
        CLEAR ls_idoc.
      ENDLOOP.

      CLEAR gt_key[].
      CLEAR gs_eventid_data.
      CLEAR gt_eventid_data[].
      gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
      gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

      SORT gt_eventid_data_main BY main_key_val.
****************************************************+
      CLEAR gv_json_data.
*** Create JSON with data info
      SORT lt_kdoc BY tabname key.
      SORT lt_idoc BY klevel tabname.
      DELETE lt_idoc WHERE klevel EQ zonec_level_03.
*      gv_json_data = '{'.

      lv_lines = lines( lt_idoc ).
      lv_total_lines = lines( gt_mara ).
      LOOP AT gt_mara INTO ls_mara.
        lv_index_mat = sy-tabix.
        lt_idoc_all[] = lt_idoc[].
        CLEAR lv_index.


        LOOP AT lt_idoc INTO ls_idoc.
          CLEAR lv_jsont.
          lv_index = sy-tabix.

          READ TABLE lt_alias INTO ls_alias WITH KEY tabname = ls_idoc-tabname BINARY SEARCH.
          IF sy-subrc = 0 AND i_parameters-p_alias = abap_true.
            lv_tab = ls_alias-alias_name.
          ELSE.
            lv_tab = ls_idoc-tabname.
          ENDIF.

          READ TABLE lt_kdoc ASSIGNING <fs_kdoc> WITH KEY tabname = ls_idoc-tabname key = ls_mara-matnr BINARY SEARCH.
          IF sy-subrc = 0.
            lv_jsont = <fs_kdoc>-json_data .
            IF ls_idoc-klevel NE zonec_level_01.
              CONCATENATE '"' lv_tab '": ' lv_jsont INTO lv_jsont.
            ENDIF.
          ELSE.
* Empty tables
            IF ls_idoc-klevel NE zonec_level_01.
              CONCATENATE '"' lv_tab '": {"table": "' lv_tab '", "itab" :[]}' INTO lv_jsont.
            ENDIF.
          ENDIF.

          IF ls_idoc-klevel EQ zonec_level_01.
            REPLACE REGEX '.$' IN lv_jsont WITH space. "removing space
            REPLACE REGEX '.$' IN lv_jsont WITH space. "removing ]
            REPLACE REGEX '.$' IN lv_jsont WITH space. "removing }
            REPLACE REGEX '.$' IN lv_jsont WITH space. "removing }
            IF lv_index_mat > 1.
              SPLIT lv_jsont AT '[{' INTO lv_delete lv_temp.
              CONCATENATE '{' lv_temp INTO lv_jsont.
            ENDIF.
          ENDIF.

          CONCATENATE gv_json_data lv_jsont INTO gv_json_data.
          IF lv_index = lv_lines.
            CONCATENATE gv_json_data '}' INTO gv_json_data.  "ok
          ELSE.
            CONCATENATE gv_json_data zonec_coma INTO gv_json_data.
          ENDIF.
        ENDLOOP.

        IF lv_total_lines > lv_index_mat.
          CONCATENATE gv_json_data zonec_coma INTO gv_json_data.
        ENDIF.

        lt_idoc[] = lt_idoc_all[].
      ENDLOOP.
      CONCATENATE gv_json_data ']}' INTO gv_json_data.

      IF gv_json_metadata IS NOT INITIAL AND
         gv_json_data IS NOT INITIAL.
        CONCATENATE gv_json_metadata '"data":' gv_json_data '}]}' INTO gv_json_whole.
      ENDIF.


      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_mara[].
      CLEAR: gv_json_whole,  gv_json_data." gv_json_metadata.
    ENDWHILE.

    CLEAR: gv_json_whole,  gv_json_data, gv_json_metadata.
    CLEAR lt_idoc[].
    CLEAR lt_kdoc[].


    e_size    = gv_size.

    e_size    = gv_size.
    e_records = gv_records.


  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_org_structure.
    DATA:
      lt_rfc_db_fld  TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld  TYPE rfc_db_fld,
      lr_itab        TYPE REF TO data,
      lr_itab2       TYPE REF TO data,
      lv_tab         TYPE dd02l-tabname,
      lt_crhd_all    TYPE STANDARD TABLE OF crhd,
      lv_lines       TYPE i,
      lv_max         TYPE i,
      lv_registros   TYPE i,
      lv_size        TYPE zonde_num30,
      lv_key         TYPE string,
      lv_fields      TYPE string,
      lv_response    TYPE string,
      lv_records     TYPE zonde_num30,
      lv_where       TYPE string,
      lv_main_where  TYPE string,
      lv_where_table TYPE string.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_bukrs TYPE  zon_trsdsselopt,
          lt_kkber TYPE  zon_trsdsselopt,
          lt_gsber TYPE  zon_trsdsselopt,
          lt_fkber TYPE  zon_trsdsselopt,
          lt_kokrs TYPE  zon_trsdsselopt,
          lt_erkrs TYPE  zon_trsdsselopt,
          lt_saprl TYPE  zon_trsdsselopt,
          lt_werks TYPE  zon_trsdsselopt,
          lt_stand TYPE  zon_trsdsselopt,
          lt_spart TYPE  zon_trsdsselopt,
          lt_vkorg TYPE  zon_trsdsselopt,
          lt_vtweg TYPE  zon_trsdsselopt,
          lt_vkbur TYPE  zon_trsdsselopt,
          lt_vkgrp TYPE  zon_trsdsselopt,
          lt_lgort TYPE  zon_trsdsselopt,
          lt_ekorg TYPE  zon_trsdsselopt,
          lt_vstel TYPE  zon_trsdsselopt,
          lt_lstel TYPE  zon_trsdsselopt,
          lt_tplst TYPE  zon_trsdsselopt,
          lt_iwerk TYPE  zon_trsdsselopt,
          lt_lgnum TYPE  zon_trsdsselopt,
          lt_spras TYPE  zon_trsdsselopt.


    FIELD-SYMBOLS:
      <lt_tab>      TYPE table,
      <lv_fldval>   TYPE any,
      <gt_main>     TYPE table,
      <lt_main_all> TYPE table.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.


    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.

      SORT gt_columns BY tabname fldname.
    ENDIF.

    DATA: ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_bukrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
        WHEN go_values->so_kkber.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kkber[] ).
        WHEN go_values->so_gsber.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gsber[] ).
        WHEN go_values->so_fkber.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_fkber[] ).
        WHEN go_values->so_kokrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kokrs[] ).
        WHEN go_values->so_erkrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_erkrs[] ).
        WHEN go_values->so_saprl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_saprl[] ).
        WHEN go_values->so_werks.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
        WHEN go_values->so_stand.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_stand[] ).
        WHEN go_values->so_spart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spart[] ).
        WHEN go_values->so_vkorg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vkorg[] ).
        WHEN go_values->so_vtweg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vtweg[] ).
        WHEN go_values->so_vkbur.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vkbur[] ).
        WHEN go_values->so_vkgrp.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vkgrp[] ).
        WHEN go_values->so_lgort.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lgort[] ).
        WHEN go_values->so_ekorg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ekorg[] ).
        WHEN go_values->so_lgnum.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lgnum[] ).
        WHEN go_values->so_vstel.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vstel[] ).
        WHEN go_values->so_lstel.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lstel[] ).
        WHEN go_values->so_tplst.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_tplst[] ).
        WHEN go_values->so_iwerk.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_iwerk[] ).
        WHEN go_values->so_spras.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spras[] ).

      ENDCASE.
    ENDLOOP.


    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

      CLEAR lr_itab.
      CLEAR lr_itab2.
      CREATE DATA lr_itab  TYPE HANDLE go_tdescr.
      CREATE DATA lr_itab2 TYPE HANDLE go_tdescr.
      ASSIGN lr_itab->* TO <gt_main>.

      me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

      CASE i_parameters-cdobjcl.
* FINANCE
        WHEN go_values->object_company_code.  "Company codes
          lv_where =  'bukrs IN lt_bukrs[]'.
        WHEN go_values->object_control_area. "Credit Control Area
          lv_where =  'kkber IN lt_kkber[]'.
        WHEN go_values->object_business_area.  "Business Area
          lv_where =  'gsber IN lt_gsber[]'.
        WHEN go_values->object_functional_area. "Functional Area
          lv_where =  'fkber IN lt_fkber[]'.
        WHEN go_values->object_controlling_area. "Controlling Area
          lv_where =  'kokrs IN lt_kokrs[]'.
        WHEN go_values->object_operating_concern. "Operating Concern
          lv_where =  'erkrs IN lt_erkrs[] and saprl in lt_saprl[]'.
* LOGISTICS
        WHEN go_values->object_plant.  "Plant
          lv_where =  'werks IN lt_werks[]'.
        WHEN go_values->object_location. "Location
          lv_where =  'werks IN lt_werks[] and stand in lt_stand[]'.
        WHEN go_values->object_division. "Division
          lv_where =  'spart IN lt_spart[]'.
* SALES AND DISTRIBUTION
        WHEN go_values->object_sales_org.  "Sales Organization
          lv_where =  'vkorg IN lt_vkorg[]'.
        WHEN go_values->object_distr_channel. "Distribution Channel
          lv_where =  'vtweg IN lt_vtweg[]'.
        WHEN go_values->object_sales_office. "Sales Office
          lv_where =  'vkbur IN lt_vkbur[]'.
        WHEN go_values->object_sales_group. "Sales group
          lv_where =  'vkgrp IN lt_vkgrp[]'.
* MATERIALS MANAGEMENT
        WHEN go_values->object_storage_loc. "Storage Location
          lv_where =  'werks IN lt_werks[] and lgort IN lt_lgort[]'.
        WHEN go_values->object_purch_org. "Purchasing organization
          lv_where =  'ekorg IN lt_ekorg[]'.
* LOGICSTICS EXECUTION
        WHEN go_values->object_warehouse. "Warehouse number
          lv_where =  'lgnum IN lt_lgnum[]'.
        WHEN go_values->object_shipping_point. "Shipping point
          lv_where =  'vstel IN lt_vstel[]'.
        WHEN go_values->object_loading_point. "Loading point
          lv_where =  'vstel IN lt_vstel[] and lstel IN lt_lstel[]'.
        WHEN go_values->object_planning_point. "Planning point
          lv_where =  'tplst IN lt_tplst[]'.
* PLANT MAINTENANCE
        WHEN go_values->object_planning_point. "Planning point
          lv_where =  'iwerk IN lt_iwerk[]'.
      ENDCASE.

      TRY.
          DATA: lo_dyn_sql TYPE REF TO cx_sy_dynamic_osql_semantics.
          SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <gt_main> FROM (lv_tab) WHERE (lv_where) . "#EC CI_NO_TRANSFORM
        CATCH cx_sy_dynamic_osql_error.
          MESSAGE `Wrong WHERE condition!` TYPE 'I'.
      ENDTRY.
      IF lines( <gt_main> ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    ASSIGN lr_itab2->* TO <lt_main_all>.
    <lt_main_all> = <gt_main>.
    DATA: lv_totall TYPE i.
    lv_totall = lines( <lt_main_all> ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( <lt_main_all> ).
      lv_registros = lv_totall.

      CLEAR <gt_main>.

      FIELD-SYMBOLS: <ls_struct> TYPE any,
                     <lfs_main>  type any.
      LOOP AT <lt_main_all> ASSIGNING <ls_struct>.
        APPEND INITIAL LINE TO <gt_main> ASSIGNING <lfs_main>.
        MOVE-CORRESPONDING <ls_struct> TO <lfs_main>.
        DELETE TABLE <lt_main_all> FROM <ls_struct>.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.


      lv_counter = 0.
      lv_registros = lines( <lt_main_all> ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld.
          DATA w_meta TYPE zonst_rfc_db_fld.
          DATA w_data TYPE rfc_db_fld.
          LOOP AT gs_metadata-metadata INTO w_meta.
            MOVE-CORRESPONDING w_meta TO w_data.
            APPEND w_data TO lt_rfc_db_fld.
          ENDLOOP.      .

**        MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( <gt_main> ).
        CHECK lv_lines > 0.

*        lv_where_table = '= gt_crhd-objid'.
        CLEAR lv_main_where.
        lv_where_table = | = <gt_main>-| & |{ gs_data_lake-fldname } |.
        CONCATENATE gs_data_lake-fldname lv_where_table INTO lv_main_where.

        TRY.
            CASE gs_data_lake-priority.
              WHEN zonec_main.
                SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN <gt_main> WHERE (lv_main_where).
              WHEN zonec_secondary.
                CLEAR :<lt_tab>.
                IF gs_data_lake-fldname IS INITIAL.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN <gt_main> WHERE (lv_main_where).
                ELSE.
                  CONCATENATE gs_data_lake-fldname lv_where_table INTO lv_where.
                  TRY.
                      SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN <gt_main> WHERE (lv_where).
                    CATCH cx_sy_dynamic_osql_error.
                  ENDTRY.
                ENDIF.
                IF lv_fields CS 'SPRAS'.
                  lv_where = 'spras not in lt_spras[]'.
                  DELETE <lt_tab> WHERE (lv_where).
                ENDIF.

              WHEN zonec_address.
                CLEAR :<lt_tab>.
                lv_where = 'addrnumber = <gt_main>-addrnum'.
                TRY.
                    SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN <gt_main> WHERE (lv_where).
                  CATCH cx_sy_dynamic_osql_error.
                ENDTRY.
            ENDCASE.
          CATCH cx_sy_dynamic_osql_error.
            MESSAGE `Wrong WHERE condition!` TYPE 'I'.
        ENDTRY.


        CLEAR gt_key.
        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        SORT gt_kna1 BY kunnr.
        SORT gt_vbpa BY vbeln.

        SORT gt_eventid_data_main BY main_key_val.


        DATA: lv_string TYPE string.
        SORT gt_columns BY alias_fldname.
        LOOP AT <gt_main> ASSIGNING <ls_struct>.
          ASSIGN COMPONENT gs_data_lake-fldname OF STRUCTURE <ls_struct> TO <lv_fldval>.
          GET TIME STAMP FIELD lv_time_stamp.
          CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
          lv_timestamp = lv_time_stamp.
          gs_eventid_data-timestamp = lv_timestamp.
          IF <lv_fldval> IS ASSIGNED.
            gs_eventid_data-main_key_val = <lv_fldval>.
            gs_eventid_data-sec_key_val = <lv_fldval>.
          ENDIF.
          APPEND gs_eventid_data TO gt_eventid_data.
          gs_key-key = gs_eventid_data-main_key_val.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab>  eventid_data  = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
    ENDWHILE.

    CLEAR: <gt_main>.
    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
    CLEAR gt_return[].
    e_size    = gv_size.
    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_prequisition.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_eban_all   TYPE STANDARD TABLE OF eban,
      ls_eban       TYPE eban,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.


    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE ZONST_EVENTID_DATA.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_banfn TYPE  zon_trsdsselopt,
          lt_bsart TYPE  zon_trsdsselopt,
          lt_badat TYPE  zon_trsdsselopt.

    DATA: ls_meta  LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp
      .

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname
        .
      SORT gt_columns BY tabname fldname.
    ENDIF.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_banfn.
*          MOVE-CORRESPONDING ls_opt-options[] TO lt_banfn[].
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_banfn[] ).
        WHEN go_values->so_badat.
*          MOVE-CORRESPONDING ls_opt-options[] TO lt_badat[].
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_badat[] ).
        WHEN go_values->so_bsart.
*          MOVE-CORRESPONDING ls_opt-options[] TO lt_bsart[].
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bsart[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR lt_rfc_db_fld[].
      CLEAR gt_eban[].
      SELECT * INTO TABLE gt_eban FROM eban  WHERE banfn IN lt_banfn[] AND badat IN lt_badat[] AND bsart IN lt_bsart[]. "#EC CI_NO_TRANSFORM
      IF lines( gt_eban ) = 0.
        gv_error = abap_true.
      ENDIF.

    ENDIF.

    lt_eban_all[] = gt_eban[].

    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_eban_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_eban_all ).
      lv_registros = lv_totall.

      CLEAR gt_eban[].

      FIELD-SYMBOLS <lfs_eban> TYPE eban.
      LOOP AT lt_eban_all INTO ls_eban.
        APPEND INITIAL LINE TO gt_eban ASSIGNING <lfs_eban>.
        MOVE-CORRESPONDING ls_eban TO <lfs_eban>.
        DELETE TABLE lt_eban_all FROM ls_eban.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_eban_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR :lt_rfc_db_fld.

        LOOP AT gs_metadata-metadata INTO ls_meta.
          APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
          MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
        ENDLOOP.

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_eban ).
        CHECK lv_lines > 0.

        DATA lv_kschl TYPE edi_mestyp.
        lv_kschl = gs_data_lake-mestyp.
        CLEAR <lt_tab>.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_eban WHERE banfn = gt_eban-banfn  .
          WHEN zonec_secondary.
            CLEAR: <lt_tab>.
*            SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN @gt_eban WHERE banfn = @gt_eban-banfn  INTO CORRESPONDING FIELDS OF TABLE @<lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_eban WHERE banfn = gt_eban-banfn  .
            ELSE.
              lv_where = ' = gt_eban-banfn '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_eban WHERE (lv_where)  .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_eban INTO ls_eban.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_eban-banfn.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_eban-banfn.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_eban-banfn BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.
            ENDCASE.
          ENDIF.
          gs_key-key = ls_eban-banfn.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab>  eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.

      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_eban[].

    ENDWHILE.


    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        LOOP AT gt_eban INTO ls_eban.
**          gs_key-key = ls_eban-banfn.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**      ENDLOOP.
**
**    ENDWHILE.
**
**    CLEAR gt_eban[].
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


METHOD send_pricing.
  DATA:
    lt_rfc_db_fld  TYPE TABLE OF rfc_db_fld,
    ls_rfc_db_fld  TYPE rfc_db_fld,
    lr_itab        TYPE REF TO data,
    lr_itab2       TYPE REF TO data,
    lr_main        TYPE REF TO data,
    lv_tab         TYPE dd02l-tabname,
    lt_konh_all    TYPE STANDARD TABLE OF konh,
    ls_konh        TYPE konh,
    lv_lines       TYPE i,
    lv_max         TYPE i,
    lv_registros   TYPE i,
    lv_size        TYPE zonde_num30,
    lv_key         TYPE string,
    lv_fields      TYPE string,
    lv_response    TYPE string,
    lv_records     TYPE zonde_num30,
    lv_where       TYPE string,
    lv_where_table TYPE string,
    lv_main_where  TYPE string.


  DATA: lv_time_stamp TYPE timestamp,
        lv_date       TYPE d,
        lv_time       TYPE t,
        lv_tz         TYPE ttzz-tzone,
        lv_timestamp  TYPE string,
        ls_eventid    TYPE zonst_eventid_data.

  data: gs_data_lakem  like line of gt_data_lake,
        gs_data_laket  like line of gt_data_lake.

  lv_tz = sy-tzone.

  DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                  WITH DEFAULT KEY.

  DATA: lv_size_total    TYPE zonde_num30,
        lv_records_total TYPE zonde_num30.

  DATA: ls_opt   TYPE  zon_strsdsselopt,
        lt_knumh TYPE  zon_trsdsselopt,
        lt_kapos TYPE  zon_trsdsselopt,
        lt_kappl TYPE  zon_trsdsselopt,
        lt_kschl TYPE  zon_trsdsselopt,
        lt_tabn  TYPE  zon_trsdsselopt.


  DATA: lv_counter TYPE i.
  DATA: ls_meta       LIKE LINE OF gs_metadata-metadata.

  FIELD-SYMBOLS:
    <lt_tab>      TYPE table,
    <lt_main>     TYPE table,
    <lv_fldval>   TYPE any,
    <ls_rfc>      TYPE rfc_db_fld,
    <gt_main>     TYPE table,
    <lt_main_all> TYPE table.

  lv_max = i_conf-no_registros.

  SELECT *
    INTO  TABLE gt_data_lake
    FROM  zonta_data_lake
    WHERE cdobjcl = i_conf-cdobjcl
      AND mestyp  = i_conf-mestyp      .

  SORT gt_data_lake BY priority.
  IF lines( gt_data_lake ) > 0.
    SELECT *
      INTO TABLE gt_columns
      FROM zonta_dl_columns
      FOR ALL ENTRIES IN gt_data_lake
      WHERE tabname = gt_data_lake-tabname
      .
    SORT gt_columns BY tabname fldname.
  ENDIF.
  DATA ls_obj TYPE zonta_obj_dl.
  SELECT SINGLE *                             "#EC CI_ALL_FIELDS_NEEDED
    INTO ls_obj
    FROM zonta_obj_dl
    WHERE cdobjcl = i_conf-cdobjcl
    .

  LOOP AT i_options INTO ls_opt.
    CASE ls_opt-fieldnm.
      WHEN go_values->so_knumh.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_knumh[] ).
      WHEN go_values->so_kapos.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kapos[] ).
      WHEN go_values->so_kappl.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kappl[] ).
      WHEN go_values->so_kschl.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kschl[] ).
      WHEN go_values->so_tabn.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_tabn[] ).
    ENDCASE.
  ENDLOOP.

  lv_where = 'knumh IN lt_knumh[] AND kappl IN lt_kappl[] and kschl IN lt_kschl[]'.

  data: lt_columns_main type STANDARD TABLE OF zonta_dl_columns.
  DELETE gt_data_lake WHERE priority = zonec_main AND tabname NOT IN lt_tabn[].
  LOOP AT gt_data_lake INTO gs_data_lakem WHERE priority = zonec_main.
    gs_data_lake = gs_data_lakem.
    gv_error = abap_false.
    lv_tab = gs_data_lakem-tabname.
    me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

    SORT gt_columns BY alias_fldname.
    lt_columns_main[] = gt_columns[].


    CLEAR lr_itab.
    CLEAR lr_itab2.
    CREATE DATA lr_itab  TYPE HANDLE go_tdescr.
    CREATE DATA lr_itab2 TYPE HANDLE go_tdescr.
    ASSIGN lr_itab->* TO <gt_main>.

    me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

    TRY.
        DATA: lo_dyn_sql TYPE REF TO cx_sy_dynamic_osql_semantics.
        lv_where = 'knumh IN lt_knumh[] AND kappl IN lt_kappl[] and kschl IN lt_kschl[]'.
        SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <gt_main> FROM (lv_tab) WHERE (lv_where) . "#EC CI_NO_TRANSFORM
      CATCH cx_sy_dynamic_osql_error.
        MESSAGE `Wrong WHERE condition!` TYPE 'I'.
    ENDTRY.
    IF lines( <gt_main> ) = 0.
      gv_error = abap_true.
    ENDIF.

    CHECK gv_error = abap_false.

    ASSIGN lr_itab2->* TO <lt_main_all>.
    <lt_main_all> = <gt_main>.
    DATA: lv_totall TYPE i.
    lv_totall = lines( <lt_main_all> ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( <lt_main_all> ).
      lv_registros = lv_totall.

      CLEAR <gt_main>.

      FIELD-SYMBOLS: <ls_struct> TYPE any,
                     <lfs_main>  TYPE any.
      LOOP AT <lt_main_all> ASSIGNING <ls_struct>.
        APPEND INITIAL LINE TO <gt_main> ASSIGNING <lfs_main>.
        MOVE-CORRESPONDING <ls_struct> TO <lfs_main>.
        DELETE TABLE <lt_main_all> FROM <ls_struct>.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

******* Send main data
      CLEAR gt_key.
      CLEAR gt_key[].
      CLEAR gs_eventid_data.
      CLEAR gt_eventid_data[].
      gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
      gs_eventid_data-sec_key_att  = gs_data_lakem-fldname.

      SORT gt_eventid_data_main BY main_key_val.

      DATA: lv_string TYPE string.

      SORT gt_columns BY alias_fldname.
      LOOP AT <gt_main> ASSIGNING <ls_struct>.
        ASSIGN COMPONENT gs_data_lakem-fldname OF STRUCTURE <ls_struct> TO <lv_fldval>.
        GET TIME STAMP FIELD lv_time_stamp.
        CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
        lv_timestamp = lv_time_stamp.
        gs_eventid_data-timestamp = lv_timestamp.
        IF <lv_fldval> IS ASSIGNED.
          gs_eventid_data-main_key_val = <lv_fldval>.
          gs_eventid_data-sec_key_val = <lv_fldval>.
        ENDIF.
        APPEND gs_eventid_data TO gt_eventid_data.
        gs_key-key = gs_eventid_data-main_key_val.
        APPEND gs_key TO gt_key.
      ENDLOOP.

      IF gs_data_lakem-priority = zonec_main.
        gt_eventid_data_main[] =  gt_eventid_data[].
        SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
      ENDIF.

      SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
      DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


    me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

      IF gv_error_no_data = abap_false AND <gt_main> IS ASSIGNED AND NOT <gt_main> IS INITIAL.
        IF i_parameters-p_alias = abap_true.
          FREE: json_data, json_doc.
          CALL METHOD zoncl_json_document=>create_with_data_alias
            EXPORTING
              data          = <gt_main>
              alias         = lt_columns_main[]
              table         = gs_data_lakem-tabname
              eventid_data  = gt_eventid_data[]
            RECEIVING
              json_document = json_data.
        ELSE.
          json_data = zoncl_json_document=>create_with_data( data = <gt_main>  eventid_data  = gt_eventid_data[] ).
        ENDIF.
        me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
      ENDIF.

      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR gt_return[].

      lv_counter = 0.
      lv_registros = lines( <lt_main_all> ).

      gs_data_laket = gs_data_lake.
      LOOP AT gt_data_lake INTO gs_data_lake WHERE priority NE zonec_main.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld.
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( <gt_main> ).
        CHECK lv_lines > 0.

        CLEAR lv_where_table.
        lv_where_table = | = <gt_main>-| & |{ gs_data_lake-fldname } |.
        CONCATENATE gs_data_lake-fldname lv_where_table INTO lv_main_where.

        TRY.
            CASE gs_data_lake-priority.
              WHEN zonec_main.
                SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN <gt_main> WHERE (lv_main_where).
              WHEN zonec_secondary.
                CLEAR :<lt_tab>.
                IF gs_data_lake-fldname IS INITIAL.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN <gt_main> WHERE (lv_main_where).
                ELSE.
                  CONCATENATE gs_data_lake-fldname lv_where_table INTO lv_where.
                  TRY.
                      SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN <gt_main> WHERE (lv_where).
                    CATCH cx_sy_dynamic_osql_error.
                  ENDTRY.
                ENDIF.
                IF lv_fields CS 'SPRAS'.
                  lv_where = 'spras not in lt_spras[]'.
                  DELETE <lt_tab> WHERE (lv_where).
                ENDIF.

            ENDCASE.
          CATCH cx_sy_dynamic_osql_error.
            MESSAGE `Wrong WHERE condition!` TYPE 'I'.
        ENDTRY.


        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab>  eventid_data  = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

        me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
        lv_size_total = lv_size_total + gv_size .
        lv_records_total = lv_records_total + gv_records .
        CLEAR gt_return[].

      ENDLOOP.
      gs_data_lake = gs_data_laket.
    ENDWHILE.

    CLEAR: <gt_main>.
*    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
*    lv_size_total = lv_size_total + gv_size .
*    lv_records_total = lv_records_total + gv_records .
*    CLEAR gt_return[].

  ENDLOOP.

  e_size    = lv_size_total.
  e_records = lv_records_total.

ENDMETHOD.


  METHOD send_production.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_afko_all   TYPE STANDARD TABLE OF afko,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_i          TYPE i,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_aufnr TYPE  zon_trsdsselopt,
          lt_gltrp TYPE  zon_trsdsselopt,
          lt_gstrp TYPE  zon_trsdsselopt,
          lt_ftrms TYPE  zon_trsdsselopt,
          lt_gltrs TYPE  zon_trsdsselopt,
          lt_gstrs TYPE  zon_trsdsselopt,
          lt_gstri TYPE  zon_trsdsselopt,
          lt_getri TYPE  zon_trsdsselopt.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_aufnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_aufnr[] ).
        WHEN go_values->so_gltrp.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gltrp[] ).
        WHEN go_values->so_gstrp.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gstrp[] ).
        WHEN go_values->so_ftrms.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ftrms[] ).
        WHEN go_values->so_gltrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gltrs[] ).
        WHEN go_values->so_gstrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gstrs[] ).
        WHEN go_values->so_gstri.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_gstri[] ).
        WHEN go_values->so_getri.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_getri[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR lt_rfc_db_fld[].
      CLEAR gt_afko[].

      WAIT UP TO 10 SECONDS.

      WHILE lv_i < i_conf-check_times.
        SELECT *  FROM afko INTO TABLE gt_afko  WHERE aufnr IN lt_aufnr[] AND gltrp IN lt_gltrp[] AND gstrp IN lt_gstrp[]
                               AND ftrms IN lt_ftrms[] AND gltrs IN lt_gltrs[] AND gstrp IN lt_gstrs[]
                              AND gstri IN lt_gstri[] AND getri IN lt_getri[].
                                                   "#EC CI_NO_TRANSFORM
        IF sy-subrc = 0.
          lv_i = i_conf-check_times.
        ELSE.
          WAIT UP TO i_conf-wait_sec SECONDS.
        ENDIF.
        lv_i = lv_i + 1.
      ENDWHILE.


      IF lines( gt_afko ) = 0.
        gv_error = abap_true.
      ENDIF.

    ENDIF.

    lt_afko_all[] = gt_afko[].
    DATA lv_totall TYPE i.
    lv_totall =  lines( lt_afko_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_afko_all ).
      lv_registros = lv_totall.

      CLEAR gt_afko[].
      DATA ls_afko LIKE LINE OF lt_afko_all.
      FIELD-SYMBOLS <lfs_afko> TYPE afko.
      LOOP AT lt_afko_all INTO ls_afko .
        APPEND INITIAL LINE TO gt_afko ASSIGNING <lfs_afko>.
        MOVE-CORRESPONDING ls_afko TO <lfs_afko>.
        DELETE TABLE lt_afko_all FROM ls_afko.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_afko_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR :lt_rfc_db_fld.
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_afko ).
        CHECK lv_lines > 0.

        DATA: lv_kschl TYPE zonta_data_lake-mestyp.
        lv_kschl = gs_data_lake-mestyp.
        CLEAR <lt_tab>.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE aufnr = gt_afko-aufnr .
          WHEN zonec_secondary.
            CLEAR: <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE aufnr = gt_afko-aufnr .
            ELSE.
              IF gs_data_lake-fldname EQ 'OBJNR'.
                LOOP AT gt_afko ASSIGNING <lfs_afko>.
                  CONCATENATE 'OR'  <lfs_afko>-aufnr INTO <lfs_afko>-aufnr.
                ENDLOOP.
                lv_where = ' = gt_afko-aufnr '.
                CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                TRY.
                    SELECT (lv_fields)   INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE (lv_where).
                    LOOP AT gt_afko ASSIGNING <lfs_afko>.
                      <lfs_afko>-aufnr = <lfs_afko>-aufnr+2.
                    ENDLOOP.
                  CATCH cx_sy_dynamic_osql_error.
                ENDTRY.

              ELSE.
                lv_where = ' = gt_afko-aufnr '.
                CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                TRY.
                    SELECT (lv_fields)   INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE (lv_where).
                  CATCH cx_sy_dynamic_osql_error.
                ENDTRY.
              ENDIF.
            ENDIF.
          WHEN zonec_oorder.
            CLEAR: <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE aufpl = gt_afko-aufpl.
            ELSE.
              lv_where = ' = gt_afko-aufpl '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
          WHEN zonec_workc.
            CLEAR: <lt_tab>.
            TYPES: BEGIN OF ty_afru,
                     arbid TYPE objektid,
                     aufnr TYPE aufnr,
                   END OF ty_afru.
            DATA lt_afru TYPE TABLE OF ty_afru.
            SELECT arbid aufnr  INTO TABLE lt_afru FROM afru FOR ALL ENTRIES IN gt_afko WHERE aufnr = gt_afko-aufnr .
            IF lines( lt_afru ) > 0.
              IF gs_data_lake-fldname IS INITIAL.
                SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_afru WHERE objid = lt_afru-arbid .
              ELSE.
                lv_where = ' = lt_afru-arbid '.
                CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                TRY.
                    SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_afru WHERE (lv_where) .
                  CATCH cx_sy_dynamic_osql_error.
                ENDTRY.
              ENDIF.
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        SORT gt_lfa1 BY lifnr.
        SORT gt_vbpa BY vbeln.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_afko INTO ls_afko.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_afko-aufnr.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_afko-aufnr.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_afko-aufnr BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_oorder.
                gs_eventid_data-sec_key_att = 'AUFPL'.
                gs_eventid_data-sec_key_val  = ls_afko-aufpl.
                me->add_eventid_data( ).

              WHEN zonec_workc.
                DATA: ls_afru LIKE LINE OF lt_afru.
                LOOP AT lt_afru INTO ls_afru WHERE  aufnr = ls_afko-aufnr.
                  gs_eventid_data-sec_key_att = 'OBJID'.
                  gs_eventid_data-sec_key_val  = ls_afru-arbid.
                  me->add_eventid_data( ).
                ENDLOOP.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_afko-aufnr.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_afko[].

    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        LOOP AT gt_afko INTO ls_afko.
**          gs_key-key = ls_afko-aufnr.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**      ENDLOOP.
**
**    ENDWHILE.
**
**    CLEAR gt_afko[].
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.
**
  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_profit_center.

    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_cepc_all   TYPE STANDARD TABLE OF cepc,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: rl_prctr TYPE RANGE OF prctr.
    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_prctr TYPE  zon_trsdsselopt,
          lt_datbi TYPE  zon_trsdsselopt,
          lt_kokrs TYPE  zon_trsdsselopt,
          lt_datab TYPE  zon_trsdsselopt,
          lt_spras TYPE  zon_trsdsselopt.


    DATA: lv_counter TYPE i.
    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.
    lv_where = ' = gt_cepc-prctr '.

    SELECT *
        INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_prctr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_prctr[] ).
        WHEN go_values->so_datbi.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_datbi[] ).
        WHEN go_values->so_kokrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kokrs[] ).
        WHEN go_values->so_datab.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_datab[] ).
        WHEN go_values->so_spras.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_spras[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.

      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_cepc[].
      SELECT *  INTO TABLE gt_cepc FROM cepc  WHERE prctr IN lt_prctr[] AND datbi IN lt_datbi[] AND kokrs IN lt_kokrs[] AND datab IN lt_datab[]. "#EC CI_NO_TRANSFORM
      IF lines( gt_cepc ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_cepc_all[] = gt_cepc[].
    DATA lv_totall TYPE i.
    lv_totall  = lines( lt_cepc_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_cepc_all ).
      lv_registros = lv_totall.

      CLEAR gt_cepc[].
      FIELD-SYMBOLS <lfs_cepc> TYPE cepc.
      DATA ls_cepc LIKE LINE OF lt_cepc_all.
      LOOP AT lt_cepc_all INTO ls_cepc.
        APPEND INITIAL LINE TO gt_cepc ASSIGNING <lfs_cepc>.
        MOVE-CORRESPONDING ls_cepc TO <lfs_cepc>.
        DELETE TABLE lt_cepc_all FROM ls_cepc.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.

      lv_counter = 0.
      lv_registros = lines( lt_cepc_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.
        lv_lines = lines( gt_cepc ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            CLEAR <lt_tab>.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_cepc WHERE prctr = gt_cepc-prctr.
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_cepc WHERE prctr = gt_cepc-prctr AND kokrs = gt_cepc-kokrs.
            ELSE.
              lv_where = ' = gt_cepc-prctr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_cepc WHERE (lv_where).
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF lv_fields CS 'SPRAS'.
              lv_where = 'spras not in lt_spras[]'.
              DELETE <lt_tab> WHERE (lv_where).
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_cepc INTO ls_cepc.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_cepc-prctr.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_cepc-prctr.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_cepc-prctr BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_cepc-prctr.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      CLEAR gt_cepc[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        LOOP AT gt_cepc INTO ls_cepc.
**          gs_key-key = ls_cepc-prctr.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**      ENDLOOP.
**      CLEAR gt_cepc[].
**
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_purchase.
*************************************************************************************
* Description : Integration of table KONV into purchase orders (EKKO/EKPO           *
*************************************************************************************
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_ekko_all   TYPE STANDARD TABLE OF ekko,
      ls_ekko       TYPE ekko,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lr_kschl   TYPE RANGE OF kschl,
          ls_kschl_r LIKE LINE OF lr_kschl,
          ls_param   TYPE zonta_dl_param.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp
        .

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname
        .
      SORT gt_columns BY tabname fldname.
    ENDIF.

**get price cond from parameter's table
    ls_kschl_r-sign   = zonec_signi.
    ls_kschl_r-option = zonec_optioneq.
    SELECT *
      INTO ls_param
      FROM zonta_dl_param
      WHERE name = 'KONV_PRICE_COND'.

      ls_kschl_r-low = ls_param-low.
      APPEND ls_kschl_r TO lr_kschl.
    ENDSELECT.

    DATA: lv_counter TYPE i.
    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_bsart TYPE  zon_trsdsselopt,
          lt_aedat TYPE  zon_trsdsselopt,
          lt_ebeln TYPE  zon_trsdsselopt,
          lt_bstyp TYPE  zon_trsdsselopt,
          lt_lifnr TYPE  zon_trsdsselopt,
          lt_ekorg TYPE  zon_trsdsselopt,
          lt_bukrs TYPE  zon_trsdsselopt.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_ebeln.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ebeln[] ).
        WHEN go_values->so_bsart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bsart[] ).
        WHEN go_values->so_aedat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_aedat[] ).
        WHEN go_values->so_lifnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lifnr[] ).
        WHEN go_values->so_ekorg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ekorg[] ).
        WHEN go_values->so_bukrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
        WHEN go_values->so_bstyp.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bstyp[] ).
      ENDCASE.
    ENDLOOP.


    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.

      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_ekko[].
      IF NOT lt_ebeln[] IS INITIAL.
        SELECT * INTO TABLE gt_ekko FROM ekko  WHERE ebeln IN lt_ebeln .
      ELSEIF NOT lt_aedat[] IS INITIAL.
        SELECT * INTO TABLE gt_ekko FROM ekko  WHERE aedat IN lt_aedat .
      ELSE.
        SELECT * INTO TABLE gt_ekko FROM ekko  WHERE ebeln IN lt_ebeln AND aedat IN lt_aedat[]
            AND lifnr IN lt_lifnr[] AND ekorg IN lt_ekorg[] AND bsart IN lt_bsart
            AND bukrs IN lt_bukrs[] AND bstyp IN lt_bstyp   .
      ENDIF.


      DELETE gt_ekko WHERE ebeln NOT IN lt_ebeln[].
      DELETE gt_ekko WHERE aedat NOT IN lt_aedat[].
      DELETE gt_ekko WHERE bsart NOT IN lt_bsart[].
      DELETE gt_ekko WHERE lifnr NOT IN lt_lifnr[].
      DELETE gt_ekko WHERE ekorg NOT IN lt_ekorg[].
      DELETE gt_ekko WHERE bstyp NOT IN lt_bstyp[].
      DELETE gt_ekko WHERE bukrs NOT IN lt_bukrs[].

      IF lines( gt_ekko ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_ekko_all[] = gt_ekko[].
    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_ekko_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_ekko_all ).
      lv_registros = lv_totall.

      CLEAR gt_ekko[].
      FIELD-SYMBOLS <lfs_ekko>  TYPE ekko.
      LOOP AT lt_ekko_all INTO ls_ekko.
        APPEND INITIAL LINE TO gt_ekko ASSIGNING <lfs_ekko>.
        MOVE-CORRESPONDING ls_ekko TO <lfs_ekko>.
        DELETE TABLE lt_ekko_all FROM ls_ekko.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_ekko_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].

        LOOP AT gs_metadata-metadata INTO ls_meta.
          APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
          MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
        ENDLOOP.
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_ekko ).
        CHECK lv_lines > 0.

        DATA lv_kschl TYPE edi_mestyp.
        lv_kschl = gs_data_lake-mestyp.
        CLEAR  <lt_tab>.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE ebeln = gt_ekko-ebeln  .
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE ebeln = gt_ekko-ebeln  .
            ELSE.
              lv_where = ' = gt_ekko-ebeln '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF gs_data_lake-tabname = 'EKPO'.
              CLEAR gt_ekpo[].
              SELECT * INTO CORRESPONDING FIELDS OF TABLE gt_ekpo FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE (lv_where) .
            ENDIF.
          WHEN zonec_pricing.
            CLEAR :<lt_tab>.
            gs_metadata-table = 'MM_PRECIOS'.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE knumv = gt_ekko-knumv AND kschl IN lr_kschl.
          WHEN zonec_vendor.
            CLEAR: <lt_tab>.
            SELECT * INTO TABLE gt_lfa1 FROM lfa1  FOR ALL ENTRIES IN gt_ekko WHERE lifnr = gt_ekko-lifnr . "#EC CI_NO_TRANSFORM
          WHEN zonec_address.
            CLEAR: <lt_tab>.
            IF lines( gt_lfa1 ) > 0.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_lfa1 WHERE addrnumber = gt_lfa1-adrnr  .
            ENDIF.
          WHEN zonec_infor.
            CLEAR: <lt_tab>.
            IF lines( gt_ekpo ) > 0.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekpo WHERE infnr = gt_ekpo-infnr  .
            ENDIF.
          WHEN zonec_material. "Add for table EINA
            CLEAR: <lt_tab>.
            IF lines( gt_ekpo ) > 0.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekpo WHERE matnr = gt_ekpo-matnr  .
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        SORT gt_lfa1 BY lifnr.
        SORT gt_vbpa BY vbeln.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_ekko INTO ls_ekko.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_ekko-ebeln.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_ekko-ebeln.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_ekko-ebeln BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_vendor.
                DATA: ls_lfa1 LIKE LINE OF gt_lfa1.
                READ TABLE gt_lfa1 INTO ls_lfa1 WITH KEY lifnr = ls_ekko-lifnr BINARY SEARCH.
                gs_eventid_data-sec_key_val  = ls_lfa1-lifnr.
                me->add_eventid_data( ).

              WHEN zonec_address.
                READ TABLE gt_lfa1 INTO ls_lfa1 WITH KEY lifnr = ls_ekko-lifnr BINARY SEARCH.
                gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                gs_eventid_data-sec_key_val  = ls_lfa1-adrnr.
                me->add_eventid_data( ).

              WHEN zonec_infor.
                DATA: ls_ekpo LIKE LINE OF gt_ekpo.
                LOOP AT gt_ekpo INTO ls_ekpo WHERE ebeln = ls_ekko-ebeln.
                  gs_eventid_data-sec_key_att = 'INFNR'.
                  gs_eventid_data-sec_key_val  = ls_ekpo-infnr.
                  me->add_eventid_data( ).
                ENDLOOP.
            ENDCASE.
          ENDIF.
          gs_key-key = ls_ekko-ebeln.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      CLEAR gt_ekko[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.


    e_size    = gv_size.
    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD SEND_PURCHASE_RQF.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_ekko_all   TYPE STANDARD TABLE OF ekko,
      ls_ekko       TYPE ekko,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.


    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp
        .

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname
        .
      SORT gt_columns BY tabname fldname.
    ENDIF.

    DATA: lv_counter TYPE i.
    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_bsart TYPE  zon_trsdsselopt,
          lt_aedat TYPE  zon_trsdsselopt,
          lt_ebeln TYPE  zon_trsdsselopt,
          lt_bstyp TYPE  zon_trsdsselopt,
          lt_lifnr TYPE  zon_trsdsselopt,
          lt_ekorg TYPE  zon_trsdsselopt,
          lt_bukrs TYPE  zon_trsdsselopt.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_ebeln.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ebeln[] ).
        WHEN go_values->so_bsart.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bsart[] ).
        WHEN go_values->so_aedat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_aedat[] ).
        WHEN go_values->so_lifnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lifnr[] ).
        WHEN go_values->so_ekorg.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ekorg[] ).
        WHEN go_values->so_bukrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
        WHEN go_values->so_bstyp.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bstyp[] ).
      ENDCASE.
    ENDLOOP.


    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.

      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_ekko[].
      IF NOT lt_ebeln[] IS INITIAL.
        SELECT * INTO TABLE gt_ekko FROM ekko  WHERE ebeln IN lt_ebeln .
      ELSEIF NOT lt_aedat[] IS INITIAL.
        SELECT * INTO TABLE gt_ekko FROM ekko  WHERE aedat IN lt_aedat .
      ELSE.
        SELECT * INTO TABLE gt_ekko FROM ekko  WHERE ebeln IN lt_ebeln AND aedat IN lt_aedat[]
            AND lifnr IN lt_lifnr[] AND ekorg IN lt_ekorg[] AND bsart IN lt_bsart
            AND bukrs IN lt_bukrs[] AND bstyp IN lt_bstyp   .
      ENDIF.


      DELETE gt_ekko WHERE ebeln NOT IN lt_ebeln[].
      DELETE gt_ekko WHERE aedat NOT IN lt_aedat[].
      DELETE gt_ekko WHERE bsart NOT IN lt_bsart[].
      DELETE gt_ekko WHERE lifnr NOT IN lt_lifnr[].
      DELETE gt_ekko WHERE ekorg NOT IN lt_ekorg[].
      DELETE gt_ekko WHERE bstyp NOT IN lt_bstyp[].
      DELETE gt_ekko WHERE bukrs NOT IN lt_bukrs[].

      IF lines( gt_ekko ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_ekko_all[] = gt_ekko[].
    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_ekko_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_ekko_all ).
      lv_registros = lv_totall.

      CLEAR gt_ekko[].
      FIELD-SYMBOLS <lfs_ekko>  TYPE ekko.
      LOOP AT lt_ekko_all INTO ls_ekko.
        APPEND INITIAL LINE TO gt_ekko ASSIGNING <lfs_ekko>.
        MOVE-CORRESPONDING ls_ekko TO <lfs_ekko>.
        DELETE TABLE lt_ekko_all FROM ls_ekko.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_ekko_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld[].

        LOOP AT gs_metadata-metadata INTO ls_meta.
          APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
          MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
        ENDLOOP.
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_ekko ).
        CHECK lv_lines > 0.

        DATA lv_kschl TYPE edi_mestyp.
        lv_kschl = gs_data_lake-mestyp.
        CLEAR  <lt_tab>.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE ebeln = gt_ekko-ebeln  .
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE ebeln = gt_ekko-ebeln  .
            ELSE.
              lv_where = ' = gt_ekko-ebeln '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
            IF gs_data_lake-tabname = 'EKPO'.
              CLEAR gt_ekpo[].
              SELECT * INTO CORRESPONDING FIELDS OF TABLE gt_ekpo FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE (lv_where) .
            ENDIF.
          WHEN zonec_pricing.
            CLEAR :<lt_tab>.
          WHEN zonec_vendor.
            CLEAR: <lt_tab>.
            SELECT * INTO TABLE gt_lfa1 FROM lfa1  FOR ALL ENTRIES IN gt_ekko WHERE lifnr = gt_ekko-lifnr . "#EC CI_NO_TRANSFORM
          WHEN zonec_address.
            CLEAR: <lt_tab>.
            IF lines( gt_lfa1 ) > 0.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_lfa1 WHERE addrnumber = gt_lfa1-adrnr  .
            ENDIF.
          WHEN zonec_infor.
            CLEAR: <lt_tab>.
            IF lines( gt_ekpo ) > 0.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekpo WHERE infnr = gt_ekpo-infnr  .
            ENDIF.
          WHEN zonec_material. "Add for table EINA
            CLEAR: <lt_tab>.
            IF lines( gt_ekpo ) > 0.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekpo WHERE matnr = gt_ekpo-matnr  .
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        SORT gt_lfa1 BY lifnr.
        SORT gt_vbpa BY vbeln.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_ekko INTO ls_ekko.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_ekko-ebeln.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_ekko-ebeln.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_ekko-ebeln BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_vendor.
                DATA: ls_lfa1 LIKE LINE OF gt_lfa1.
                READ TABLE gt_lfa1 INTO ls_lfa1 WITH KEY lifnr = ls_ekko-lifnr BINARY SEARCH.
                gs_eventid_data-sec_key_val  = ls_lfa1-lifnr.
                me->add_eventid_data( ).

              WHEN zonec_address.
                READ TABLE gt_lfa1 INTO ls_lfa1 WITH KEY lifnr = ls_ekko-lifnr BINARY SEARCH.
                gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                gs_eventid_data-sec_key_val  = ls_lfa1-adrnr.
                me->add_eventid_data( ).

              WHEN zonec_infor.
                DATA: ls_ekpo LIKE LINE OF gt_ekpo.
                LOOP AT gt_ekpo INTO ls_ekpo WHERE ebeln = ls_ekko-ebeln.
                  gs_eventid_data-sec_key_att = 'INFNR'.
                  gs_eventid_data-sec_key_val  = ls_ekpo-infnr.
                  me->add_eventid_data( ).
                ENDLOOP.
            ENDCASE.
          ENDIF.
          gs_key-key = ls_ekko-ebeln.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      CLEAR gt_ekko[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.


    e_size    = gv_size.
    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_routings.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_afvv_all   TYPE STANDARD TABLE OF afvv,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_aufpl TYPE  zon_trsdsselopt,
          lt_aplzl TYPE  zon_trsdsselopt.


    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_aufpl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_aufpl[] ).
        WHEN go_values->so_aplzl.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_aplzl[] ).
      ENDCASE.
    ENDLOOP.


    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_afvv[].

      SELECT * FROM afvv INTO TABLE gt_afvv  WHERE aufpl  IN lt_aufpl AND aplzl IN lt_aplzl[]. "#EC CI_NO_TRANSFORM
      IF lines( gt_afvv ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_afvv_all[] = gt_afvv[].
    DATA lv_totall  TYPE i.
    lv_totall = lines( lt_afvv_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_afvv_all ).
      lv_registros = lv_totall.

      CLEAR gt_afvv[].
      DATA ls_afvv LIKE LINE OF lt_afvv_all.
      FIELD-SYMBOLS <lfs_afvv> TYPE afvv.
      LOOP AT lt_afvv_all INTO ls_afvv.
        APPEND INITIAL LINE TO gt_afvv ASSIGNING <lfs_afvv>.
        MOVE-CORRESPONDING ls_afvv TO <lfs_afvv>.
        DELETE TABLE lt_afvv_all FROM ls_afvv.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_afvv_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld.
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
*        MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_afvv ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afvv WHERE aufpl = gt_afvv-aufpl.
          WHEN zonec_secondary.
            CLEAR :<lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afvv WHERE aufpl = gt_afvv-aufpl.
            ELSE.
              lv_where = ' = gt_afvv-aufpl '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afvv WHERE (lv_where).
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gt_key.
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_afvv INTO ls_afvv.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_afvv-aufpl.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_afvv-aufpl.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_afvv-aufpl BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_afvv-aufpl.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    CLEAR: gt_afvv[].
    e_size    = gv_size.
    e_records = gv_records.


**
**        CLEAR gt_key[].
**        CLEAR gt_key.
**        LOOP AT gt_afvv INTO ls_afvv.
**          gs_key-key = ls_afvv-aufpl.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**    ENDWHILE.
**
**    CLEAR: gt_afvv[].
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


METHOD send_sales.
  DATA:
    lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
    ls_rfc_db_fld TYPE rfc_db_fld,
    lr_itab       TYPE REF TO data,
    lv_tab        TYPE dd02l-tabname,
    lt_vbak_all   TYPE STANDARD TABLE OF vbak,
    ls_vbak       TYPE vbak,
    lv_lines      TYPE i,
    lv_max        TYPE i,
    lv_registros  TYPE i,
    lv_size       TYPE zonde_num30,
    lv_key        TYPE string,
    lv_fields     TYPE string,
    lv_response   TYPE string,
    lv_records    TYPE zonde_num30,
    rl_vbeln      TYPE RANGE OF vbeln,
    lv_where      TYPE string.

  DATA: lv_time_stamp TYPE timestamp,
        lv_date       TYPE d,
        lv_time       TYPE t,
        lv_tz         TYPE ttzz-tzone,
        lv_timestamp  TYPE string,
        ls_eventid    TYPE zonst_eventid_data.

  lv_tz = sy-tzone.


   TYPES: BEGIN OF ty_totals_pr,
           knumv TYPE  knumv,
           kschl TYPE  kschl,
           kbetr TYPE  konv-kbetr,
         END OF ty_totals_pr.

  DATA: lt_totals    TYPE STANDARD TABLE OF zvbak,
        ls_totals    TYPE zvbak,
        lt_totals_pr TYPE STANDARD TABLE OF ty_totals_pr,
        ls_totals_pr TYPE ty_totals_pr.

  DATA: lr_parvwf  TYPE RANGE OF parvw,
        lr_parvws  TYPE RANGE OF parvw,
        ls_parvw_r LIKE LINE OF lr_parvwf.

  DATA: ls_opt    TYPE  zon_strsdsselopt,
        lt_vbeln  TYPE  zon_trsdsselopt,
        lt_vbelnf TYPE  zon_trsdsselopt,
        lt_vbelnn TYPE  zon_trsdsselopt,
        lt_vbelnd TYPE  zon_trsdsselopt,
        lt_erdat  TYPE  zon_trsdsselopt,
        lt_auart  TYPE  zon_trsdsselopt,
        lt_bukrs  TYPE  zon_trsdsselopt,
        lt_vkorg  TYPE  zon_trsdsselopt,
        lt_kunnr  TYPE  zon_trsdsselopt,
        lt_vbtyp  TYPE  zon_trsdsselopt,
        ls_vbelnf TYPE  rsdsselopt.

  FIELD-SYMBOLS:
    <lt_tab>    TYPE table,
    <lv_fldval> TYPE any,
    <lfs_vbak>  TYPE vbak.

  DATA:
    lv_offset    TYPE i,
    lv_limit     TYPE i,
    lv_norecords TYPE i.

  DATA: lr_kschl   TYPE RANGE OF kschl,
        ls_kschl_r LIKE LINE OF lr_kschl,
        ls_param   TYPE zonta_dl_param.

  TYPES: BEGIN OF ty_vbap,
           vbeln TYPE vbak-vbeln,
           posnr TYPE vbap-posnr,
           netwr TYPE vbap-netwr,
           netpr TYPE vbap-netpr,
           brgew TYPE vbap-brgew,
           knumv TYPE vbak-knumv,
         END OF ty_vbap.

  DATA: lt_vbap TYPE TABLE OF ty_vbap.
  DATA: ls_vbap TYPE ty_vbap.

  DATA lt_delivery TYPE TABLE OF vbfa.
  DATA lt_delivery_tmp TYPE TABLE OF vbfa.
  DATA lt_delivery_tmp1 TYPE TABLE OF vbfa.
  DATA ls_delivery TYPE vbfa.

  DATA lt_invoice TYPE TABLE OF vbfa.
  DATA lt_inv_tmp TYPE TABLE OF vbfa.
  DATA ls_invoice TYPE vbfa.

  TYPES: BEGIN OF ty_konv,
           knumv TYPE konv-knumv,
           kschl TYPE konv-kschl,
           kbetr TYPE konv-kbetr,
         END OF ty_konv.
  DATA: lt_price TYPE TABLE OF ty_konv.
  DATA: ls_price TYPE ty_konv.

  DATA lwa_vbak TYPE vbak.
  DATA lwr_vbeln TYPE selopt.

  CLEAR: lr_parvws, lr_parvwf.

  ls_parvw_r-sign   = zonec_signi.
  ls_parvw_r-option = zonec_optioneq.
  SELECT *
    INTO ls_param
    FROM zonta_dl_param
    WHERE name = 'VBPA_PARVW_VBAK'.

    ls_parvw_r-low = ls_param-low.
    APPEND ls_parvw_r TO lr_parvws.
  ENDSELECT.

  ls_parvw_r-sign   = zonec_signi.
  ls_parvw_r-option = zonec_optioneq.
  SELECT *
    INTO ls_param
    FROM zonta_dl_param
    WHERE name = 'VBPA_PARVW_VBRK'.

    ls_parvw_r-low = ls_param-low.
    APPEND ls_parvw_r TO lr_parvwf.
  ENDSELECT.

**get price cond from parameter's table
  ls_kschl_r-sign   = zonec_signi.
  ls_kschl_r-option = zonec_optioneq.
  SELECT *
    INTO ls_param
    FROM zonta_dl_param
    WHERE name = 'KONV_PRICE_COND'.

    ls_kschl_r-low = ls_param-low.
    APPEND ls_kschl_r TO lr_kschl.
  ENDSELECT.

*    DATA ls_op LIKE LINE OF ls_opt-options.

  LOOP AT i_options INTO ls_opt.
    CASE ls_opt-fieldnm.
      WHEN go_values->so_vbeln.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vbeln[] ).
      WHEN go_values->so_erdat.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_erdat[] ).
      WHEN go_values->so_vbelnf.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vbelnf[] ).
      WHEN go_values->so_vbelnd.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vbelnd[] ).
      WHEN go_values->so_auart.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_auart[] ).
      WHEN go_values->so_bukrs.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
      WHEN go_values->so_kunnr.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_kunnr[] ).
      WHEN go_values->so_vkorg.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vkorg[] ).
      WHEN go_values->so_vbtyp.
        me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_vbtyp[] ).
    ENDCASE.
  ENDLOOP.

  IF i_conf-cdobjcl = go_values->object_sales_invoice AND i_parameters-p_objeto = i_conf-mestyp.
    CALL METHOD me->send_invoice
      EXPORTING
        i_options    = i_options[]
        i_parameters = i_parameters
        i_conf       = i_conf
      IMPORTING
        e_size       = e_size
        e_records    = e_records.

  ELSEIF i_conf-cdobjcl = go_values->object_sales_delivery AND i_parameters-p_objeto = go_values->c_kschl_del.
    CALL METHOD me->send_delivery
      EXPORTING
        i_options    = i_options[]
        i_parameters = i_parameters
        i_conf       = i_conf
      IMPORTING
        e_size       = e_size
        e_records    = e_records.
  ELSEIF i_conf-cdobjcl = go_values->object_sales_delivery AND i_parameters-p_objeto = i_conf-mestyp.
    CALL METHOD me->send_delivery_sales
      EXPORTING
        i_options    = i_options[]
        i_parameters = i_parameters
        i_conf       = i_conf
      IMPORTING
        e_size       = e_size
        e_records    = e_records.
  ELSE.
    lv_max = i_conf-no_registros.
    CLEAR gt_columns.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.


    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.

      SORT gt_columns BY tabname fldname.
    ENDIF.

    DATA: lv_counter TYPE i.
    IF NOT lt_vbeln[] IS INITIAL.
      SELECT * INTO TABLE gt_vbak FROM vbak WHERE vbeln IN lt_vbeln[] ORDER BY vbeln ASCENDING.
    ELSEIF NOT lt_erdat[] IS INITIAL.
      SELECT * INTO TABLE gt_vbak FROM vbak WHERE erdat IN lt_erdat[] ORDER BY vbeln ASCENDING.
    ENDIF.

    DELETE gt_vbak WHERE auart    NOT IN lt_auart[].
    DELETE gt_vbak WHERE bukrs_vf NOT IN lt_bukrs[].
    DELETE gt_vbak WHERE vkorg    NOT IN lt_vkorg[].
    DELETE gt_vbak WHERE kunnr    NOT IN lt_kunnr[].
    DELETE gt_vbak WHERE vbtyp    NOT IN lt_vbtyp[].

    CHECK lines( gt_vbak ) > 0.
    lt_vbelnn[]  = lt_vbeln[].

    IF NOT lt_vbelnf[] IS INITIAL.

      SELECT vbelv
             vbeln                                      "#EC CI_NOFIELD
        INTO TABLE lt_invoice
        FROM vbfa
        WHERE vbeln IN lt_vbelnf
          AND vbtyp_n = 'M'
          AND ( vbtyp_v = 'C' OR vbtyp_v = 'I' ).
      IF sy-subrc = 0.
        SELECT * INTO TABLE gt_vbak FROM vbak FOR ALL ENTRIES IN lt_invoice WHERE vbeln = lt_invoice-vbelv. "#EC CI_NO_TRANSFORM
        SORT gt_vbak BY vbeln.
        SORT lt_invoice BY vbelv.
        DELETE ADJACENT DUPLICATES FROM lt_invoice COMPARING vbelv.
        ls_vbelnf-sign = zonec_signi.
        ls_vbelnf-option = zonec_optioneq.
        LOOP AT lt_invoice INTO ls_invoice.
          ls_vbelnf-low = ls_invoice-vbelv.
          APPEND ls_vbelnf TO lt_vbelnn.
        ENDLOOP.
      ENDIF.
    ENDIF.

    CLEAR lv_norecords.
    lv_norecords = lines( gt_vbak ).
    lv_offset    = 0.
    lv_limit     = 100.

    CHECK lv_norecords > 0.
    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      CASE gs_data_lake-mestyp.
        WHEN go_values->c_kschl_p   "Sales order
          OR go_values->c_kschl_d   "Delivery
          OR go_values->c_kschl_f.  "Invoice
          lv_tab = gs_data_lake-tabname.
          CLEAR: lt_rfc_db_fld[].
          CLEAR gt_vbak[].
          IF NOT lt_vbelnn[] IS INITIAL.
            SELECT *
              INTO TABLE gt_vbak
              FROM vbak WHERE vbeln IN lt_vbelnn[] ORDER BY vbeln ASCENDING.
          ELSEIF NOT lt_erdat[] IS INITIAL.
            SELECT *
              INTO TABLE gt_vbak FROM vbak WHERE erdat IN lt_erdat[] ORDER BY vbeln ASCENDING.
          ENDIF.

          DELETE gt_vbak WHERE vbeln NOT IN lt_vbelnn[].
          DELETE gt_vbak WHERE erdat NOT IN lt_erdat[].
          DELETE gt_vbak WHERE auart NOT IN lt_auart[].

          IF lines( gt_vbak ) = 0.
            gv_error = abap_true.
          ENDIF.

          CHECK gv_error = abap_false.

          IF gs_data_lake-mestyp = go_values->c_kschl_d.   "Delivery
            IF lines( gt_vbak ) > 0.
              SELECT vbelv
                     vbeln
                INTO TABLE lt_delivery
                FROM vbfa
                FOR ALL ENTRIES IN gt_vbak
                WHERE   vbelv = gt_vbak-vbeln
                  AND   vbtyp_n = 'J'
                  AND ( vbtyp_v = 'C' OR vbtyp_v = 'I' )
                .

              SELECT vbelv
                     vbeln
                APPENDING TABLE lt_delivery
                FROM vbfa
                FOR ALL ENTRIES IN gt_vbak
                WHERE   vbelv = gt_vbak-vbeln
                  AND   vbtyp_n = 'T'
                  AND   vbtyp_v = 'H'
                .
            ENDIF.
          ENDIF.
          IF gs_data_lake-mestyp = go_values->c_kschl_f.  "Invoice
            IF lines( gt_vbak ) > 0.
              SELECT vbelv
                     vbeln
                INTO TABLE lt_invoice
                FROM vbfa
                FOR ALL ENTRIES IN gt_vbak
                WHERE   vbelv = gt_vbak-vbeln
                  AND   vbtyp_n = 'M'
                  AND ( vbtyp_v = 'C' OR vbtyp_v = 'I')
                .

              SELECT vbelv
                     vbeln
                INTO TABLE lt_delivery
                FROM vbfa
                FOR ALL ENTRIES IN gt_vbak
                WHERE   vbelv = gt_vbak-vbeln
                  AND   vbtyp_n = 'J'
                  AND ( vbtyp_v = 'C' OR vbtyp_v = 'I')
                  .

              IF sy-subrc = 0.
                SELECT vbelv
                       vbeln                       "#EC CI_NO_TRANSFORM
                  INTO TABLE lt_invoice
                  FROM vbfa
                  FOR ALL ENTRIES IN lt_delivery
                  WHERE vbelv = lt_delivery-vbeln
                    AND vbtyp_n = 'M'
                    AND vbtyp_v = 'J'
                  .
              ENDIF.

* Credit notes
              SELECT vbelv
                     vbeln
                APPENDING TABLE lt_invoice
                FROM vbfa
                FOR ALL ENTRIES IN gt_vbak
                WHERE   vbelv = gt_vbak-vbeln
                  AND ( vbtyp_n = 'R' OR vbtyp_n = 'O' )  "invoice
                  AND ( vbtyp_v = 'H' )
                .

              SELECT vbelv
                     vbeln
                APPENDING TABLE lt_delivery
                FROM vbfa
                FOR ALL ENTRIES IN gt_vbak
                WHERE   vbelv = gt_vbak-vbeln
                  AND   vbtyp_n = 'T'     "delivery
                  AND ( vbtyp_v = 'H' )
                .

              IF sy-subrc = 0.
                SELECT vbelv
                       vbeln                       "#EC CI_NO_TRANSFORM
                  APPENDING TABLE lt_invoice
                  FROM vbfa
                  FOR ALL ENTRIES IN lt_delivery
                  WHERE vbelv = lt_delivery-vbeln
                    AND ( vbtyp_n = 'R' OR vbtyp_n = 'O' )  "invoice
                    AND   vbtyp_v = 'T'"delivery
                  .
              ENDIF.

            ENDIF.
          ENDIF.
      ENDCASE.
    ENDIF.

    lt_vbak_all[] = gt_vbak[].
    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_vbak_all ).
    lv_registros = lv_totall.

    CHECK gv_error = abap_false.

    WHILE lv_registros > 0 .
      lv_totall = lines( lt_vbak_all ).
      lv_registros = lv_totall.

      CLEAR gt_vbak[].
      CLEAR gt_likp[].
      CLEAR gt_vbrk[].

      LOOP AT lt_vbak_all INTO ls_vbak.
        APPEND INITIAL LINE TO gt_vbak ASSIGNING <lfs_vbak>.
        MOVE-CORRESPONDING ls_vbak TO <lfs_vbak>.
        DELETE TABLE lt_vbak_all FROM ls_vbak.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_vbak_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).
        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR :lt_rfc_db_fld[].

        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        lv_lines = lines( gt_vbak ).
        CHECK lv_lines > 0.

        DATA lv_kschl TYPE edi_mestyp.
        lv_kschl = gs_data_lake-mestyp.
        CLEAR <lt_tab>.

        CASE lv_kschl.
          WHEN go_values->c_kschl_p.  "Sales order
            CASE gs_data_lake-priority.
              WHEN zonec_main.
                SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln.
              WHEN zonec_secondary.
                IF gs_data_lake-fldname IS INITIAL.
                  CLEAR :<lt_tab>.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln  .
                  IF gs_data_lake-tabname = 'VBPA'.
                    SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE gt_vbpa FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln AND parvw IN lr_parvws . "#EC CI_NO_TRANSFORM
                    gt_vbpa[] = <lt_tab>.
                  ENDIF.
                ELSE.
                  CLEAR :<lt_tab>.
                  lv_where = ' = gt_vbak-vbeln '.
                  CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                  TRY.
                      SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE (lv_where) .
                    CATCH cx_sy_dynamic_osql_error.
                  ENDTRY.
                  IF gs_data_lake-tabname = 'VBPA'.
                    TRY.
                        SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE (lv_where) AND parvw IN lr_parvws .
                        gt_vbpa[] = <lt_tab>.
                      CATCH cx_sy_dynamic_osql_error.
                    ENDTRY.
                  ENDIF.
                ENDIF.
                IF gs_data_lake-tabname = 'FPLA'.
                  gt_fpla = <lt_tab>.
                ENDIF.

              WHEN zonec_pricing.
                CLEAR :<lt_tab>.
                SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE knumv = gt_vbak-knumv AND kschl IN lr_kschl.
              WHEN zonec_customer.
                CLEAR: <lt_tab>.
                IF lines( gt_vbpa ) > 0.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbpa WHERE kunnr = gt_vbpa-kunnr.
                ENDIF.
              WHEN zonec_address.
                CLEAR: <lt_tab>.
                IF lines( gt_vbpa ) > 0.
                  SELECT (lv_fields) APPENDING CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbpa WHERE addrnumber = gt_vbpa-adrnr.
                ENDIF.
              WHEN zonec_special.
                CLEAR :<lt_tab>.
                IF lines( gt_vbak ) > 0.

                  SELECT
                    vbak~vbeln
                    vbap~posnr
                    vbap~netwr
                    vbap~netpr
                    vbap~brgew
                    vbak~knumv
                    INTO TABLE lt_vbap
                    FROM vbak
                    INNER JOIN vbap
                    ON vbak~vbeln = vbap~vbeln
                    FOR ALL ENTRIES IN gt_vbak
                    WHERE vbak~vbeln = gt_vbak-vbeln.

**get price cond from parameter's table
                  SELECT SINGLE low                     "#EC CI_NOORDER
                    INTO lv_kschl
                    FROM zonta_dl_param
                    WHERE name = 'IVA_PRICE_COND'
                    .

                  DATA: lt_knumv TYPE TABLE OF ty_vbap.
                  lt_knumv[] = lt_vbap[].

                  SORT lt_knumv BY knumv.
                  DELETE ADJACENT DUPLICATES FROM lt_knumv COMPARING knumv.

                  IF lines( lt_knumv ) > 0.

                    SELECT
                      knumv
                      kschl
                      kbetr
                      INTO TABLE lt_price
                      FROM konv "prcd_elements
                      FOR ALL ENTRIES IN lt_knumv
                      WHERE knumv = lt_knumv-knumv
                       AND  kschl = lv_kschl
                      .
                  ENDIF.

                  CLEAR lt_totals_pr.
                  LOOP AT lt_price INTO ls_price.
                    MOVE-CORRESPONDING ls_price TO ls_totals_pr.
                    COLLECT ls_totals_pr INTO lt_totals_pr.
                  ENDLOOP.

                  SORT lt_totals_pr BY knumv.
                  CLEAR lt_totals.
                  LOOP AT lt_vbap INTO ls_vbap.
                    MOVE-CORRESPONDING ls_vbap TO ls_totals.
                    READ TABLE lt_totals_pr INTO ls_totals_pr WITH KEY knumv = ls_vbap-knumv BINARY SEARCH.
                    IF sy-subrc = 0.
                      ls_totals-iva = ls_totals_pr-kbetr.
                    ENDIF.
                    COLLECT ls_totals INTO lt_totals.
                  ENDLOOP.

                  <lt_tab> = lt_totals[].
                ENDIF.
              WHEN zonec_flow.
                CLEAR: <lt_tab>.
                IF lines( gt_vbak ) > 0.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln  .
                ENDIF.
              WHEN zonec_invplan.  " add fpla and fplt
                CLEAR: <lt_tab>.
                IF lines( gt_fpla ) > 0.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_fpla WHERE fplnr = gt_fpla-fplnr.
                ENDIF.
                CLEAR: gt_fpla.
              WHEN zonec_delvbbe.
                DATA: v_posnr TYPE posnr.
                DATA: v_etenr TYPE etenr.
                FIELD-SYMBOLS <ls_lin> TYPE vbbe.
                DATA : i_lin TYPE TABLE OF vbbe.
                DATA : i_vbep TYPE TABLE OF vbep.
                DATA : w_vbep TYPE vbep.
                DATA : w_lin TYPE vbbe.
                SELECT * FROM vbep INTO TABLE i_vbep WHERE vbeln = ls_vbak-vbeln.
                LOOP AT i_vbep INTO w_vbep.
                  SELECT SINGLE posnr etenr
                    INTO (v_posnr, v_etenr)
                    from vbbe
*                    where vbeln = ls_vbap-vbeln
                    where vbeln = w_vbep-vbeln
                      and posnr = w_vbep-posnr
                      and etenr = w_vbep-etenr.
                  IF sy-subrc NE 0.
                    w_lin-mandt = sy-mandt.
                    w_lin-vbeln = w_vbep-vbeln.
                    w_lin-posnr = w_vbep-posnr.
                    w_lin-etenr = w_vbep-etenr.
                    APPEND w_lin TO i_lin.
                  ENDIF.
                ENDLOOP.
                IF  i_lin IS  NOT INITIAL.
                  IF i_parameters-p_alias = abap_true.
                    CALL METHOD zoncl_json_document=>create_with_data_alias
                      EXPORTING
                        data          = i_lin
                        alias         = gt_columns[]
                        table         = gs_data_lake-tabname
                      RECEIVING
                        json_document = json_data.
                  ELSE.
                    json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
                  ENDIF.
                  gv_deletion = 'X'.
                  me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
                  clear gv_deletion.
                ENDIF.
              WHEN OTHERS.
            ENDCASE.

          WHEN go_values->c_kschl_d.  "Outbound delivery
            CASE gs_data_lake-priority.
              WHEN zonec_main.
                CLEAR gv_error_no_data.
                CLEAR: <lt_tab>.
                IF lines( gt_vbak ) > 0.

                  LOOP AT gt_vbak INTO lwa_vbak.
                    lwr_vbeln-sign    =   zonec_signi.
                    lwr_vbeln-option  =   zonec_optioneq.
                    lwr_vbeln-low     =   lwa_vbak-vbeln.
                    APPEND lwr_vbeln TO rl_vbeln.
                  ENDLOOP.

                  lt_delivery_tmp[] = lt_delivery[].
                  DELETE lt_delivery_tmp WHERE vbelv NOT IN rl_vbeln[].

                  IF lines( lt_delivery_tmp ) > 0.
                    SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_delivery_tmp WHERE vbeln = lt_delivery_tmp-vbeln.
                    SELECT * INTO TABLE gt_likp FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_delivery_tmp  WHERE vbeln = lt_delivery_tmp-vbeln.
                  ENDIF.
                ENDIF.

                IF lines( gt_likp ) = 0.
                  gv_error_no_data = abap_true.
                ENDIF.

              WHEN zonec_secondary.
                CLEAR: <lt_tab>.
                IF lines( gt_likp ) = 0.
                  gv_error_no_data = abap_true.
                ELSE.
                  IF gs_data_lake-fldname IS INITIAL.
                    SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE vbeln = gt_likp-vbeln.
                  ELSE.
                    lv_where = ' = gt_likp-vbeln '.
                    CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                    TRY.
                        SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE (lv_where).
                      CATCH cx_sy_dynamic_osql_error.
                    ENDTRY.
                  ENDIF.
                ENDIF.
            ENDCASE.

          WHEN go_values->c_kschl_f.  "Invoice
            CASE gs_data_lake-priority.
              WHEN zonec_main.
                CLEAR: <lt_tab>.
                CLEAR gv_error_no_data.
                IF lines( gt_vbak ) > 0.

                  LOOP AT gt_vbak INTO lwa_vbak.
                    lwr_vbeln-sign    =   zonec_signi.
                    lwr_vbeln-option  =   zonec_optioneq.
                    lwr_vbeln-low     =   lwa_vbak-vbeln.
                    APPEND lwr_vbeln TO rl_vbeln.
                  ENDLOOP.

                  lt_inv_tmp[] = lt_invoice[].
                  DELETE lt_inv_tmp WHERE vbelv NOT IN rl_vbeln[].

                  IF lines( lt_inv_tmp ) = 0.

                    lt_delivery_tmp1[] = lt_delivery[].
                    DELETE lt_delivery_tmp1 WHERE vbelv NOT IN rl_vbeln[].
                    CLEAR rl_vbeln[].

                    LOOP AT gt_vbak INTO lwa_vbak.
                      lwr_vbeln-sign    =   zonec_signi.
                      lwr_vbeln-option  =   zonec_optioneq.
                      lwr_vbeln = lwa_vbak-vbeln.
                    ENDLOOP.

                    lt_inv_tmp[] = lt_invoice[].
                    DELETE lt_inv_tmp WHERE vbelv NOT IN rl_vbeln[].
                  ENDIF.

                  IF lines( lt_inv_tmp ) > 0.
                    SELECT * INTO TABLE gt_vbrk FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_inv_tmp  WHERE vbeln = lt_inv_tmp-vbeln.
                    SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname)  FOR ALL ENTRIES IN lt_inv_tmp  WHERE vbeln = lt_inv_tmp-vbeln .
                  ENDIF.
                ENDIF.

                IF lines( gt_vbrk ) = 0.
                  gv_error_no_data = abap_true.
                ENDIF.

              WHEN zonec_secondary.
                CLEAR: <lt_tab>.
                IF lines( gt_vbrk ) = 0.
                  gv_error_no_data = abap_true.
                ELSE.
                  IF gs_data_lake-fldname IS INITIAL.
                    CLEAR :<lt_tab>.
                    SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln  .
                    IF gs_data_lake-tabname = 'VBPA'.
                      SELECT * INTO CORRESPONDING FIELDS OF TABLE gt_vbpa FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln AND parvw IN lr_parvws. "#EC CI_NO_TRANSFORM
                      gt_vbpa[] = <lt_tab>.
                    ENDIF.
                  ELSE.
                    CLEAR :<lt_tab>.
                    lv_where = ' = gt_vbrk-vbeln '.
                    CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
                    TRY.
                        SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE (lv_where).
                      CATCH cx_sy_dynamic_osql_error.
                    ENDTRY.
                    IF gs_data_lake-tabname = 'VBPA'.
                      TRY.
                          SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE (lv_where) AND parvw IN lr_parvws .
                          gt_vbpa[] = <lt_tab>.
                        CATCH cx_sy_dynamic_osql_error.
                      ENDTRY.
                    ENDIF.
                  ENDIF.
                ENDIF.

            ENDCASE.

          WHEN OTHERS.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.
        SORT gt_kna1 BY kunnr.
        SORT gt_vbpa BY vbeln.

        SORT gt_eventid_data_main BY main_key_val.
        SORT gt_eventid_data_global BY main_key_val.
        SORT lt_invoice BY vbelv.
        SORT lt_delivery BY vbelv.

        LOOP AT gt_vbak INTO ls_vbak.
          IF me->gv_eventid_active = abap_true.

            CASE lv_kschl.
              WHEN go_values->c_kschl_p. "Sales Order
                gs_eventid_data-main_key_val = ls_vbak-vbeln.
                CASE gs_data_lake-priority .
                  WHEN zonec_main
                    OR zonec_secondary
                    OR zonec_special.
                    gs_eventid_data-sec_key_val  = ls_vbak-vbeln.
                    IF gs_data_lake-priority = zonec_main.
                      GET TIME STAMP FIELD lv_time_stamp.
                      CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                      lv_timestamp = lv_time_stamp.
                      gs_eventid_data-timestamp = lv_timestamp.
                    ENDIF.

                    IF gs_data_lake-priority NE zonec_main.
                      READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_vbak-vbeln BINARY SEARCH.
                      gs_eventid_data-timestamp = ls_eventid-timestamp.
                    ENDIF.
                    APPEND gs_eventid_data TO gt_eventid_data.

                  WHEN zonec_customer.
                    DATA: ls_vbpa LIKE LINE OF gt_vbpa,
                          ls_kna1 LIKE LINE OF gt_kna1.
                    LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_vbak-vbeln.
                      READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_vbpa-kunnr BINARY SEARCH.
                      gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
                      me->add_eventid_data( ).
                    ENDLOOP.

                  WHEN zonec_address.
                    LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_vbak-vbeln.
                      gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                      gs_eventid_data-sec_key_val  = ls_vbpa-adrnr.
                      me->add_eventid_data( ).
                    ENDLOOP.
                    READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_vbak-kunnr BINARY SEARCH.
                    IF sy-subrc =  0.
                      gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                      gs_eventid_data-sec_key_val  = ls_kna1-adrnr.
                      me->add_eventid_data( ).
                    ENDIF.

                  WHEN zonec_pricing.
                    gs_eventid_data-sec_key_val  = ls_vbak-knumv.
                    me->add_eventid_data( ).
                ENDCASE.


              WHEN go_values->c_kschl_d. "Delivery

                LOOP AT lt_delivery INTO ls_delivery WHERE vbelv = ls_vbak-vbeln.
                  gs_eventid_data-main_key_val = ls_vbak-vbeln. "ls_delivery-vbeln.
                  CASE gs_data_lake-priority .
                    WHEN zonec_main
                      OR zonec_secondary
                      OR zonec_special.
                      gs_eventid_data-sec_key_val  = ls_delivery-vbeln.
                      IF gs_data_lake-priority = zonec_main.
                        DATA: ls_eventid_global LIKE LINE OF gt_eventid_data_global.
                        READ TABLE gt_eventid_data_global INTO ls_eventid_global WITH KEY main_key_val = ls_vbak-vbeln.
                        IF sy-subrc = 0.
                          lv_timestamp = ls_eventid_global-timestamp.
                          gs_eventid_data-cdobjcl = ls_eventid_global-cdobjcl.
                        ELSE.
                          GET TIME STAMP FIELD lv_time_stamp.
                          CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                          lv_timestamp = lv_time_stamp.
                        ENDIF.
                        gs_eventid_data-timestamp = lv_timestamp.
                      ENDIF.

                      IF gs_data_lake-priority NE zonec_main.
                        READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_vbak-vbeln BINARY SEARCH.
                        gs_eventid_data-timestamp = ls_eventid-timestamp.
                      ENDIF.
                      APPEND gs_eventid_data TO gt_eventid_data.

                    WHEN zonec_customer.
                      LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_delivery-vbeln.
                        READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_vbpa-kunnr BINARY SEARCH.
                        gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
                        me->add_eventid_data( ).
                      ENDLOOP.

                    WHEN zonec_address.
                      LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_delivery-vbeln.
                        gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                        gs_eventid_data-sec_key_val  = ls_vbpa-adrnr.
                        me->add_eventid_data( ).
                      ENDLOOP.
                  ENDCASE.

                ENDLOOP.
              WHEN go_values->c_kschl_f. "Invoice

                LOOP AT lt_delivery INTO ls_delivery WHERE vbelv = ls_vbak-vbeln.
                  LOOP AT  lt_invoice INTO ls_invoice WHERE vbelv = ls_delivery-vbeln.
                    gs_eventid_data-main_key_val = ls_vbak-vbeln. "ls_invoice-vbeln.
                    CASE gs_data_lake-priority .
                      WHEN zonec_main
                        OR zonec_secondary
                        OR zonec_special.
                        gs_eventid_data-sec_key_val  = ls_invoice-vbeln.
                        IF gs_data_lake-priority = zonec_main.
                          READ TABLE gt_eventid_data_global INTO ls_eventid_global WITH KEY main_key_val = ls_vbak-vbeln.
                          IF sy-subrc = 0.
                            lv_timestamp = ls_eventid_global-timestamp.
                            gs_eventid_data-cdobjcl = ls_eventid_global-cdobjcl.
                          ELSE.
                            GET TIME STAMP FIELD lv_time_stamp.
                            CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                            lv_timestamp = lv_time_stamp.
                          ENDIF.
                          gs_eventid_data-timestamp = lv_timestamp.
                        ENDIF.

                        IF gs_data_lake-priority NE zonec_main.
                          READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_vbak-vbeln BINARY SEARCH.
                          gs_eventid_data-timestamp = ls_eventid-timestamp.
                        ENDIF.
                        APPEND gs_eventid_data TO gt_eventid_data.

                      WHEN zonec_customer.
                        LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_invoice-vbeln.
                          READ TABLE gt_kna1 INTO ls_kna1 WITH KEY kunnr = ls_vbpa-kunnr BINARY SEARCH.
                          gs_eventid_data-sec_key_val  = ls_kna1-kunnr.
                          me->add_eventid_data( ).
                        ENDLOOP.

                      WHEN zonec_address.
                        LOOP AT  gt_vbpa INTO ls_vbpa WHERE  vbeln = ls_invoice-vbeln.
                          gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                          gs_eventid_data-sec_key_val  = ls_vbpa-adrnr.
                          me->add_eventid_data( ).
                        ENDLOOP.

                    ENDCASE.
                  ENDLOOP.
                ENDLOOP.
            ENDCASE.
          ENDIF.
          gs_key-key = ls_vbak-vbeln.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
          IF lv_kschl = go_values->c_kschl_p. "Sales order
            gt_eventid_data_global[] = gt_eventid_data_main[].
          ENDIF.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data  = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      CLEAR: gt_eventid_data[], gt_eventid_data_main[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR gt_return[].

    ENDWHILE.
    lv_offset = lv_offset + lv_limit.
    CLEAR: lt_delivery[], lt_invoice[], gt_vbak[], gt_vbpa[], gt_vbrk[], gt_likp[].

    CLEAR: gt_return[], gt_eventid_data_main[].
    e_size    = gv_size.
    e_records = gv_records.
  ENDIF.



ENDMETHOD.                                               "#EC CI_VALPAR


  METHOD send_shipment.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_vttk_all   TYPE STANDARD TABLE OF vttk,
      ls_vttk       TYPE  vttk,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE ZONST_EVENTID_DATA.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_tknum TYPE  zon_trsdsselopt,
          lt_erdat TYPE  zon_trsdsselopt.

    DATA: ls_meta    LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp
      .

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname
        .
      SORT gt_columns BY tabname fldname.
    ENDIF.

    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_tknum.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_tknum[] ).
        WHEN go_values->so_erdat.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_erdat[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_vttk[].

      IF NOT lt_tknum[] IS INITIAL OR NOT lt_erdat[] IS INITIAL.
        SELECT * INTO TABLE gt_vttk FROM vttk  WHERE tknum IN lt_tknum  AND erdat IN lt_erdat[]. "#EC CI_NO_TRANSFORM
      ENDIF.

      IF lines( gt_vttk ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_vttk_all[] = gt_vttk[].
    DATA lv_totall TYPE i.
    lv_totall = lines( lt_vttk_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_vttk_all ).
      lv_registros = lv_totall.

      CLEAR gt_vttk[].
      FIELD-SYMBOLS <lfs_vttk> TYPE vttk.
      LOOP AT lt_vttk_all INTO ls_vttk.
        APPEND INITIAL LINE TO gt_vttk ASSIGNING <lfs_vttk>.
        MOVE-CORRESPONDING ls_vttk TO <lfs_vttk>.
        DELETE TABLE lt_vttk_all FROM ls_vttk.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_vttk_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld.

        LOOP AT gs_metadata-metadata INTO ls_meta.
          APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
          MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
        ENDLOOP.  .
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_vttk ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT * INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vttk WHERE tknum = gt_vttk-tknum.
          WHEN zonec_secondary.
            CLEAR :<lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT * INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vttk WHERE tknum = gt_vttk-tknum.
            ELSE.
              lv_where = ' = gt_vttk-tknum '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT * INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vttk WHERE (lv_where).
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_vttk INTO ls_vttk.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_vttk-tknum.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_vttk-tknum.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_vttk-tknum BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_vttk-tknum.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.


        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.

      ENDLOOP.
      CLEAR: gt_vttk[].
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].


    ENDWHILE.


    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        CLEAR gt_key.
**        LOOP AT gt_vttk INTO ls_vttk.
**          gs_key-key = ls_vttk-tknum.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**    ENDWHILE.
**
**    CLEAR: gt_vttk[].
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_vendor.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_lfa1_all   TYPE STANDARD TABLE OF lfa1,
      ls_lfa1       TYPE lfa1,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.


    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: rl_matnr TYPE RANGE OF matnr.
    DATA: lt_where  TYPE STANDARD TABLE OF zonec_ty_clause
                    WITH DEFAULT KEY.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_lifnr TYPE  zon_trsdsselopt,
          lt_bukrs TYPE  zon_trsdsselopt,
          lt_werks TYPE  zon_trsdsselopt,
          lt_ktokk TYPE  zon_trsdsselopt.


    DATA: lv_counter TYPE i.
    DATA: ls_meta       LIKE LINE OF gs_metadata-metadata.

    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any,
      <ls_rfc>    TYPE rfc_db_fld.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp
        .

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname
        .
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl
      .

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_lifnr.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_lifnr[] ).
        WHEN go_values->so_bukrs.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_bukrs[] ).
        WHEN go_values->so_werks.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_werks[] ).
        WHEN go_values->so_ktokk.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_ktokk[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR lt_rfc_db_fld[].
      CLEAR gt_lfa1[].
      IF NOT lt_bukrs[] IS INITIAL OR NOT lt_lifnr[] IS INITIAL.
        DATA lt_lfb1 TYPE TABLE OF lfb1.
        SELECT lifnr INTO CORRESPONDING FIELDS OF TABLE lt_lfb1 FROM lfb1 WHERE lifnr IN lt_lifnr[] AND bukrs IN lt_bukrs[]   . "#EC CI_NO_TRANSFORM
        IF sy-subrc = 0.
          SELECT * INTO TABLE gt_lfa1 FROM lfa1  FOR ALL ENTRIES IN lt_lfb1 WHERE lifnr = lt_lfb1-lifnr AND ktokk IN lt_ktokk[]
            AND werks IN lt_werks[]  .             "#EC CI_NO_TRANSFORM
        ENDIF.
      ELSE.
        SELECT * INTO TABLE gt_lfa1 FROM lfa1   WHERE lifnr IN lt_lifnr[] AND ktokk IN lt_ktokk[] AND werks IN lt_werks[] . "#EC CI_NO_TRANSFORM
      ENDIF.
      IF lines( gt_lfa1 ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_lfa1_all[] = gt_lfa1[].
    DATA lv_totall TYPE sy-tabix.
    lv_totall = lines( lt_lfa1_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_lfa1_all ).
      lv_registros = lv_totall.

      CLEAR gt_lfa1[].

      FIELD-SYMBOLS <lfs_lfa1> TYPE lfa1.
      LOOP AT lt_lfa1_all INTO ls_lfa1.
        APPEND INITIAL LINE TO gt_lfa1 ASSIGNING <lfs_lfa1>.
        MOVE-CORRESPONDING ls_lfa1 TO <lfs_lfa1>.
        DELETE TABLE lt_lfa1_all FROM ls_lfa1.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_lfa1_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR lt_rfc_db_fld[].

        LOOP AT gs_metadata-metadata INTO ls_meta.
          APPEND INITIAL LINE TO lt_rfc_db_fld ASSIGNING <ls_rfc>.
          MOVE-CORRESPONDING ls_meta TO <ls_rfc>.
        ENDLOOP.
        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_lfa1 ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_lfa1 WHERE lifnr = gt_lfa1-lifnr  .
          WHEN zonec_secondary.
            CLEAR <lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_lfa1 WHERE lifnr = gt_lfa1-lifnr  .
            ELSE.
              lv_where = ' = gt_lfa1-lifnr '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields) INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_lfa1 WHERE (lv_where) .
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
          WHEN zonec_address.
            CLEAR <lt_tab>.
            IF lines( gt_lfa1 ) > 0.
              SELECT (lv_fields)
                INTO CORRESPONDING FIELDS OF TABLE <lt_tab>
                FROM (gs_data_lake-tabname)
                FOR ALL ENTRIES IN gt_lfa1
                WHERE addrnumber = gt_lfa1-adrnr
                .
            ENDIF.
          WHEN OTHERS.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_lfa1 INTO ls_lfa1.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_lfa1-lifnr.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_lfa1-lifnr.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_lfa1-lifnr BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

              WHEN zonec_address.
                gs_eventid_data-sec_key_att = 'ADDRNUMBER'.
                gs_eventid_data-sec_key_val  = ls_lfa1-adrnr.
                me->add_eventid_data( ).
            ENDCASE.
          ENDIF.
          gs_key-key = ls_lfa1-lifnr.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.

        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab> eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.

      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].
      CLEAR gt_lfa1[].

    ENDWHILE.

    e_size    = gv_size.
    e_records = gv_records.


**        CLEAR gt_key[].
**        LOOP AT gt_lfa1 INTO ls_lfa1.
**          gs_key-key = ls_lfa1-lifnr.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**      ENDLOOP.
**      CLEAR gt_lfa1[].
**    ENDWHILE.
**
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_work_center.
    DATA:
      lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
      ls_rfc_db_fld TYPE rfc_db_fld,
      lr_itab       TYPE REF TO data,
      lv_tab        TYPE dd02l-tabname,
      lt_crhd_all   TYPE STANDARD TABLE OF crhd,
      lv_lines      TYPE i,
      lv_max        TYPE i,
      lv_registros  TYPE i,
      lv_size       TYPE zonde_num30,
      lv_key        TYPE string,
      lv_fields     TYPE string,
      lv_response   TYPE string,
      lv_records    TYPE zonde_num30,
      lv_where      TYPE string.

    DATA: lv_time_stamp TYPE timestamp,
          lv_date       TYPE d,
          lv_time       TYPE t,
          lv_tz         TYPE ttzz-tzone,
          lv_timestamp  TYPE string,
          ls_eventid    TYPE zonst_eventid_data.

    lv_tz = sy-tzone.

    DATA: lv_counter TYPE i.

    DATA: ls_opt   TYPE  zon_strsdsselopt,
          lt_objid TYPE  zon_trsdsselopt,
          lt_objty TYPE  zon_trsdsselopt,
          lt_begda TYPE  zon_trsdsselopt.


    FIELD-SYMBOLS:
      <lt_tab>    TYPE table,
      <lv_fldval> TYPE any.

    lv_max = i_conf-no_registros.

    SELECT *
      INTO  TABLE gt_data_lake
      FROM  zonta_data_lake
      WHERE cdobjcl = i_conf-cdobjcl
        AND mestyp  = i_conf-mestyp.

    SORT gt_data_lake BY priority.
    IF lines( gt_data_lake ) > 0.
      SELECT *
        INTO TABLE gt_columns
        FROM zonta_dl_columns
        FOR ALL ENTRIES IN gt_data_lake
        WHERE tabname = gt_data_lake-tabname.
      SORT gt_columns BY tabname fldname.
    ENDIF.
    DATA ls_obj TYPE zonta_obj_dl.
    SELECT SINGLE *                           "#EC CI_ALL_FIELDS_NEEDED
      INTO ls_obj
      FROM zonta_obj_dl
      WHERE cdobjcl = i_conf-cdobjcl.

    LOOP AT i_options INTO ls_opt.
      CASE ls_opt-fieldnm.
        WHEN go_values->so_objty.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_objty[] ).
        WHEN go_values->so_objid.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_objid[] ).
        WHEN go_values->so_begda.
          me->move_corresponding_options( EXPORTING i_opt = ls_opt-options[] IMPORTING e_target = lt_begda[] ).
      ENDCASE.
    ENDLOOP.

    READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
    IF sy-subrc = 0.
      lv_tab = gs_data_lake-tabname.
      CLEAR: lt_rfc_db_fld[].
      CLEAR gt_crhd[].

      SELECT * FROM crhd INTO TABLE gt_crhd  WHERE objty IN lt_objty AND objid  IN lt_objid AND begda IN lt_begda[]. "#EC CI_NO_TRANSFORM
      IF lines( gt_crhd ) = 0.
        gv_error = abap_true.
      ENDIF.
    ENDIF.

    lt_crhd_all[] = gt_crhd[].
    DATA lv_totall  TYPE i.
    lv_totall = lines( lt_crhd_all ).
    lv_registros = lv_totall.
    WHILE lv_registros > 0 .

      CHECK gv_error = abap_false.
      lv_totall = lines( lt_crhd_all ).
      lv_registros = lv_totall.

      CLEAR gt_crhd[].
      DATA ls_crhd LIKE LINE OF lt_crhd_all.
      FIELD-SYMBOLS <lfs_crhd> TYPE crhd.
      LOOP AT lt_crhd_all INTO ls_crhd.
        APPEND INITIAL LINE TO gt_crhd ASSIGNING <lfs_crhd>.
        MOVE-CORRESPONDING ls_crhd TO <lfs_crhd>.
        DELETE TABLE lt_crhd_all FROM ls_crhd.
        lv_counter = lv_counter + 1.
        IF lv_counter = lv_max.
          EXIT.                                         "#EC CI_NOORDER
        ENDIF.
      ENDLOOP.
      lv_counter = 0.
      lv_registros = lines( lt_crhd_all ).

      LOOP AT gt_data_lake INTO gs_data_lake.

        lv_tab = gs_data_lake-tabname.
        me->get_metadata_columns( EXPORTING i_alias = i_parameters-p_alias CHANGING i_out = i_parameters-p_out ).

        CLEAR lr_itab.
        CREATE DATA lr_itab TYPE HANDLE go_tdescr.

        ASSIGN lr_itab->* TO <lt_tab>.
        CLEAR: lt_rfc_db_fld.
        DATA w_meta TYPE zonst_rfc_db_fld.
        DATA w_data TYPE rfc_db_fld.
        LOOP AT gs_metadata-metadata INTO w_meta.
          MOVE-CORRESPONDING w_meta TO w_data.
          APPEND w_data TO lt_rfc_db_fld.
        ENDLOOP.      .
*        MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .

        me->get_fields_clause( EXPORTING i_table = lv_tab CHANGING e_fields = lv_fields ).

        CHECK gv_error = abap_false.

        lv_lines = lines( gt_crhd ).
        CHECK lv_lines > 0.

        CASE gs_data_lake-priority.
          WHEN zonec_main.
            SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_crhd WHERE objid = gt_crhd-objid.
          WHEN zonec_secondary.
            CLEAR :<lt_tab>.
            IF gs_data_lake-fldname IS INITIAL.
              SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_crhd WHERE objid = gt_crhd-objid.
            ELSE.
              lv_where = ' = gt_crhd-objid '.
              CONCATENATE gs_data_lake-fldname lv_where INTO lv_where.
              TRY.
                  SELECT (lv_fields)  INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_crhd WHERE (lv_where).
                CATCH cx_sy_dynamic_osql_error.
              ENDTRY.
            ENDIF.
        ENDCASE.

        CLEAR gt_key[].
        CLEAR gt_key.
        CLEAR gs_eventid_data.
        CLEAR gt_eventid_data[].
        gs_eventid_data-cdobjcl      = i_conf-cdobjcl.
        gs_eventid_data-sec_key_att  = gs_data_lake-fldname.

        SORT gt_eventid_data_main BY main_key_val.
        LOOP AT gt_crhd INTO ls_crhd.
          IF me->gv_eventid_active = abap_true.
            gs_eventid_data-main_key_val = ls_crhd-objid.
            CASE gs_data_lake-priority .
              WHEN zonec_main
                OR zonec_secondary
                OR zonec_special.
                gs_eventid_data-sec_key_val  = ls_crhd-objid.
                IF gs_data_lake-priority = zonec_main.
                  GET TIME STAMP FIELD lv_time_stamp.
                  CONVERT TIME STAMP lv_time_stamp TIME ZONE lv_tz INTO DATE lv_date TIME lv_time.
                  lv_timestamp = lv_time_stamp.
                  gs_eventid_data-timestamp = lv_timestamp.
                ENDIF.

                IF gs_data_lake-priority NE zonec_main.
                  READ TABLE gt_eventid_data_main INTO ls_eventid WITH KEY main_key_val = ls_crhd-objid BINARY SEARCH.
                  gs_eventid_data-timestamp = ls_eventid-timestamp.
                ENDIF.
                APPEND gs_eventid_data TO gt_eventid_data.

            ENDCASE.
          ENDIF.
          gs_key-key = ls_crhd-objid.
          APPEND gs_key TO gt_key.
        ENDLOOP.

        IF gs_data_lake-priority = zonec_main.
          gt_eventid_data_main[] =  gt_eventid_data[].
          SORT gt_eventid_data_main BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
          DELETE ADJACENT DUPLICATES FROM gt_eventid_data_main COMPARING ALL FIELDS.
        ENDIF.

        SORT gt_eventid_data BY cdobjcl main_key_val sec_key_val sec_key_att timestamp.
        DELETE ADJACENT DUPLICATES FROM gt_eventid_data COMPARING ALL FIELDS.



        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
          IF i_parameters-p_alias = abap_true.
            CALL METHOD zoncl_json_document=>create_with_data_alias
              EXPORTING
                data          = <lt_tab>
                alias         = gt_columns[]
                table         = gs_data_lake-tabname
                eventid_data  = gt_eventid_data[]
              RECEIVING
                json_document = json_data.
          ELSE.
            json_data = zoncl_json_document=>create_with_data( data = <lt_tab>  eventid_data = gt_eventid_data[] ).
          ENDIF.
          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
        ENDIF.
      ENDLOOP.
      me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
      CLEAR: gt_return[], gt_eventid_data[], gt_eventid_data_main[].

    ENDWHILE.

    CLEAR: gt_crhd[].
    e_size    = gv_size.
    e_records = gv_records.

**        CLEAR gt_key[].
**        CLEAR gt_key.
**        LOOP AT gt_crhd INTO ls_crhd.
**          gs_key-key = ls_crhd-objid.
**          APPEND gs_key TO gt_key.
**        ENDLOOP.
**
**        IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
**          IF i_parameters-p_alias = abap_true.
**            CALL METHOD zoncl_json_document=>create_with_data_alias
**              EXPORTING
**                data          = <lt_tab>
**                alias         = gt_columns[]
**                table         = gs_data_lake-tabname
**              RECEIVING
**                json_document = json_data.
**          ELSE.
**            json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
**          ENDIF.
**          me->prepare_and_send_json( EXPORTING i_parameters = i_parameters i_conf = i_conf ).
**        ENDIF.
**
**      ENDLOOP.
**    ENDWHILE.
**
**    CLEAR: gt_crhd[].
**    me->save_log( EXPORTING i_conf = i_conf i_log = i_parameters-p_log CHANGING e_return = gt_return[] ).
**    CLEAR gt_return[].
**    e_size    = gv_size.
**    e_records = gv_records.
**
  ENDMETHOD.                                             "#EC CI_VALPAR


  method SET_DELETION_FLAG.
    me->gv_deletion = iv_deletion.
  endmethod.


  METHOD update_slg1_log.
    DATA: li_log_handle TYPE  bal_t_logh,
          ls_log_handle TYPE  balloghndl,
          ls_msg        TYPE  bal_s_msg,
          lv_message    TYPE  string,
          lv_text       TYPE  char128,
          ls_log_extu   TYPE  zonst_log_extu,
          ls_log_ext    LIKE LINE OF it_log_ext.


***Open Log
    CALL FUNCTION 'BAL_LOG_CREATE'
      EXPORTING
        i_s_log                 = is_log
      IMPORTING
        e_log_handle            = ls_log_handle
      EXCEPTIONS
        log_header_inconsistent = 1
        OTHERS                  = 2.

    IF sy-subrc EQ 0.

***Create message
      LOOP AT it_log_ext INTO ls_log_ext.

        CALL FUNCTION 'FORMAT_MESSAGE'  ##FM_SUBRC_OK
          EXPORTING
            id        = ls_log_ext-id
            lang      = sy-langu
            no        = ls_log_ext-number
            v1        = ls_log_ext-message_v1
            v2        = ls_log_ext-message_v2
            v3        = ls_log_ext-message_v3
          IMPORTING
            msg       = lv_message
          EXCEPTIONS
            not_found = 1
            OTHERS    = 2.

        lv_text = lv_message.
        CLEAR ls_msg.
        ls_msg-msgty     = ls_log_ext-type.
        ls_msg-msgid     = ls_log_ext-id.
        ls_msg-msgno     = ls_log_ext-number.
        ls_msg-msgv1     = ls_log_ext-message_v1.
        ls_msg-msgv2     = ls_log_ext-message_v2.
        ls_msg-probclass = 2.

* Add message context
        MOVE-CORRESPONDING ls_log_ext TO ls_log_extu.
        ls_log_extu-comments   = ls_log_ext-message.
        ls_msg-context-value   = ls_log_extu.
        ls_msg-context-tabname = 'ZONST_LOG_EXTU'.


        CALL FUNCTION 'BAL_LOG_MSG_ADD'  ##FM_SUBRC_OK
          EXPORTING
            i_log_handle     = ls_log_handle
            i_s_msg          = ls_msg
          EXCEPTIONS
            log_not_found    = 1
            msg_inconsistent = 2
            log_is_full      = 3
            OTHERS           = 4.

        INSERT ls_log_handle INTO TABLE li_log_handle.
      ENDLOOP.


      CALL FUNCTION 'BAL_DB_SAVE'
        EXPORTING
          i_client         = sy-mandt
          i_save_all       = abap_true
          i_t_log_handle   = li_log_handle
        EXCEPTIONS
          log_not_found    = 1
          save_not_allowed = 2
          numbering_error  = 3
          OTHERS           = 4.

      IF sy-subrc EQ 0.
        CLEAR: li_log_handle[].
      ENDIF.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
