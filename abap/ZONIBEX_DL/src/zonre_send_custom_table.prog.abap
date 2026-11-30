* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZTEST_INTERNALTABLE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*


REPORT zonre_send_custom_table.

DATA: lv_size                  TYPE zonde_num30,
      lv_records               TYPE zonde_num30,
      total_size_sent          TYPE string,
      total_number_of_requests TYPE string,
      lr_itab                  TYPE REF TO data,
      lv_tab                   TYPE dd02l-tabname,
      lt_where                 TYPE STANDARD TABLE OF zonec_ty_clause  WITH DEFAULT KEY,
      ls_where                 TYPE zonec_ty_clause,
      lt_fieldcat              TYPE lvc_t_fcat,
      lt_fieldcat_all          TYPE lvc_t_fcat,
      lt_columns               TYPE STANDARD TABLE OF zonta_dl_columns,
      ls_columns               TYPE zonta_dl_columns,
      ls_fieldcat              TYPE lvc_s_fcat.

FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

PARAMETERS: p_table TYPE zonta_dl_columns-tabname,
            p_query TYPE string,
            p_dest  TYPE rfcdest.

CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
  EXPORTING
    i_structure_name       = p_table
  CHANGING
    ct_fieldcat            = lt_fieldcat[]
  EXCEPTIONS
    inconsistent_interface = 1
    program_error          = 2
    OTHERS                 = 3.

select *
  into table lt_columns
  from zonta_dl_columns
  where tabname = p_table.


SORT lt_fieldcat BY no_out.
DELETE lt_fieldcat WHERE no_out = abap_true.
SORT lt_fieldcat BY col_pos.

lt_fieldcat_all[] = lt_fieldcat[].


CALL METHOD cl_alv_table_create=>create_dynamic_table
  EXPORTING
    it_fieldcatalog = lt_fieldcat[]
  IMPORTING
    ep_table        = lr_itab.
ASSIGN lr_itab->* TO <lt_tab>.

ls_where-line = p_query.
APPEND ls_where TO lt_where.
lv_tab = p_table.

TRY.
    DATA: lo_dyn_sql TYPE REF TO cx_sy_dynamic_osql_semantics.
    SELECT * INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (lv_tab) WHERE (lt_where)  .
  CATCH cx_sy_dynamic_osql_error.
    MESSAGE `Wrong WHERE condition!` TYPE 'I'.
ENDTRY.


IF lines( <lt_tab> ) > 0.
  CALL FUNCTION 'ZONFM_SEND_CUSTOMTABLE_OC'
    EXPORTING
      i_dest    = p_dest
      i_tabname = p_table
      i_table   = <lt_tab>
    IMPORTING
      e_size    = lv_size
      e_records = lv_records.

  SHIFT lv_size    LEFT DELETING LEADING '0'.
  SHIFT lv_records LEFT DELETING LEADING '0'.
  total_size_sent = lv_size.
  total_number_of_requests = lv_records.

  SKIP 2.
  WRITE : / 'Total Size Sent',          30 total_size_sent.
  WRITE : / 'Total Number of requests', 30 total_number_of_requests.
  SKIP.
  SKIP.
  WRITE /: '**********Please validate complete log in ZONT_HIST_DL transaction code**********'.

ENDIF.

***REPORT zonre_send_custom_table.
***
***DATA: lv_size                  TYPE zonde_num30,
***      lv_records               TYPE zonde_num30,
***      total_size_sent          TYPE string,
***      total_number_of_requests TYPE string,
***      lr_itab                  TYPE REF TO data,
***      lv_tab                   TYPE dd02l-tabname,
***      lt_where                 TYPE STANDARD TABLE OF zonec_ty_clause  WITH DEFAULT KEY,
***      ls_where                 TYPE zonec_ty_clause,
***      lt_fieldcat              TYPE lvc_t_fcat,
***      lt_fieldcat_all          TYPE lvc_t_fcat,
***      lt_columns               TYPE STANDARD TABLE OF zonta_dl_columns,
***      ls_columns               TYPE zonta_dl_columns,
***      ls_fieldcat              TYPE lvc_s_fcat.
***
***FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.
***
***PARAMETERS: p_table TYPE zonta_dl_columns-tabname,
***            p_query TYPE string,
***            p_dest  TYPE rfcdest.
***
***CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
***  EXPORTING
***    i_structure_name       = p_table
***  CHANGING
***    ct_fieldcat            = lt_fieldcat[]
***  EXCEPTIONS
***    inconsistent_interface = 1
***    program_error          = 2
***    OTHERS                 = 3.
***
***SORT lt_fieldcat BY no_out.
***DELETE lt_fieldcat WHERE no_out = abap_true.
***SORT lt_fieldcat BY col_pos.
***
***lt_fieldcat_all[] = lt_fieldcat[].
***
***
***CALL METHOD cl_alv_table_create=>create_dynamic_table
***  EXPORTING
***    it_fieldcatalog = lt_fieldcat[]
***  IMPORTING
***    ep_table        = lr_itab.
***ASSIGN lr_itab->* TO <lt_tab>.
***
***ls_where-line = p_query.
***APPEND ls_where TO lt_where.
***lv_tab = p_table.
***
***TRY.
***    DATA: lo_dyn_sql TYPE REF TO cx_sy_dynamic_osql_semantics.
***    SELECT * INTO CORRESPONDING FIELDS OF TABLE <lt_tab> FROM (lv_tab) WHERE (lt_where)  .
***  CATCH cx_sy_dynamic_osql_error.
***    MESSAGE `Wrong WHERE condition!` TYPE 'I'.
***ENDTRY.
***
***
***IF lines( <lt_tab> ) > 0.
***  CALL FUNCTION 'ZONFM_SEND_CUSTOMTABLE_OC'
***    EXPORTING
***      i_dest    = p_dest
***      i_tabname = p_table
***      i_table   = <lt_tab>
***    IMPORTING
***      e_size    = lv_size
***      e_records = lv_records.
***
***  SHIFT lv_size    LEFT DELETING LEADING '0'.
***  SHIFT lv_records LEFT DELETING LEADING '0'.
***  total_size_sent = lv_size.
***  total_number_of_requests = lv_records.
***
***  SKIP 2.
***  WRITE : / 'Total Size Sent',          30 total_size_sent.
***  WRITE : / 'Total Number of requests', 30 total_number_of_requests.
***  SKIP.
***  SKIP.
***  WRITE /: '**********Please validate complete log in ZONT_HIST_DL transaction code**********'.
***
***ENDIF.
