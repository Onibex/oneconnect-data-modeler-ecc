* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report  ZONRE_ONI_DISP_LONG_LOG
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zonre_oni_disp_long_log LINE-SIZE 1020.

TABLES: zonta_log_ext,
        zonta_log_con.

TYPES: BEGIN OF st_log,
    process	        TYPE zonde_proceso,
    execution_date  TYPE erdat,
    execution_time  TYPE uzeit,
    cdobjcl	        TYPE cdobjectcl,
    mestyp          TYPE edi_mestyp,
    tabname         TYPE 	tabname,
    key_val	        TYPE zonde_key,
    type            TYPE   bapi_mtype,
    id              TYPE symsgid,
    mess_number	    TYPE symsgno,
    start_con_time  TYPE zonde_start_con,
    end_con_time    TYPE zonde_end_con,
    return_code	    TYPE i,
  response          TYPE zonta_log_ext-response,

END OF st_log.

DATA: gt_log TYPE STANDARD TABLE OF st_log,
      ls_log TYPE st_log.

SELECT-OPTIONS:
    s_proc    FOR zonta_log_ext-process,
    s_edate   FOR zonta_log_ext-execution_date,
    s_etime   FOR zonta_log_ext-execution_time,
    s_cdobj  	FOR zonta_log_ext-cdobjcl,
    s_mestyp  FOR zonta_log_ext-mestyp,
    s_tabn    FOR zonta_log_ext-tabname,
    s_keyval  FOR zonta_log_ext-key_val.


SELECT a~process
      a~execution_date
      a~execution_time
      a~cdobjcl
      a~mestyp
      a~tabname
      a~key_val
      a~type
      a~id
      a~mess_number
      a~return_code
      b~start_con_time
      b~end_con_time
  a~response
  INTO CORRESPONDING FIELDS OF TABLE gt_log
  FROM zonta_log_ext AS a
  INNER JOIN zonta_log_con AS b
  ON a~process = b~process
 AND a~execution_date = b~execution_date
 AND a~execution_time = b~execution_time
 AND a~cdobjcl = b~cdobjcl
 AND a~mestyp = b~mestyp
  WHERE a~process IN s_proc
    AND a~execution_date IN s_edate
    AND a~execution_time IN s_etime
    AND a~cdobjcl IN s_cdobj
    AND a~mestyp IN s_mestyp
    AND a~tabname IN s_tabn
    AND a~key_val IN s_keyval .


WRITE: /    'Process'(t01),
         15 'Ex.Date'(t02),
         28 'Type'(t03),
         34 'RetCode'(t04),
         48 'StartCon.'(t05),
         58 'EndCon.'(t06),
         68 'Response'(t07).

LOOP AT gt_log INTO ls_log.
  WRITE: / ls_log-process,
           15 ls_log-execution_date,
           28 ls_log-type,
           34 ls_log-return_code,
           48 ls_log-start_con_time,
           58 ls_log-end_con_time,
           68 ls_log-response.
ENDLOOP.
*DATA:
*    lo_alv     TYPE REF TO cl_salv_table.
*
*DATA: lo_col_tab TYPE REF TO cl_salv_columns_table,
*      lo_column  TYPE REF TO cl_salv_column.

*cl_salv_table=>factory(
*  IMPORTING
*     r_salv_table = lo_alv
*  CHANGING
*     t_table = gt_log ).
*
*
*
*lo_col_tab = lo_alv->get_columns( ).
*lo_column  = lo_col_tab->get_column( 'RESPONSE' ).
*lo_column->set_output_length('200').
*
*lo_alv->display( ).
