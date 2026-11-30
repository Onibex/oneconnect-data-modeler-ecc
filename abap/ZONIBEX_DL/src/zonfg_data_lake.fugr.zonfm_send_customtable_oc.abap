FUNCTION zonfm_send_customtable_oc.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_DEST) TYPE  RFCDEST OPTIONAL
*"     REFERENCE(I_TABNAME) TYPE  TABNAME OPTIONAL
*"     REFERENCE(I_TABLE) TYPE  TABLE OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SIZE) TYPE  ZONDE_NUM30
*"     REFERENCE(E_RECORDS) TYPE  ZONDE_NUM30
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.

  CONSTANTS: lc_x TYPE c VALUE 'X',
             lc_t TYPE c VALUE 'T'.

  DATA: lo_process TYPE REF TO zoncl_oneconnect_process,
        lo_values  TYPE REF TO zoncl_oneconnect_values,
        ls_par     TYPE zonst_parameters,
        lv_size    TYPE zonde_num30,
        lv_records TYPE zonde_num30.


  CREATE OBJECT lo_process.
  CREATE OBJECT lo_values.

  DATA ls_cust_dl type zonta_cust_dl.
  SELECT SINGLE *                                       "#EC CI_NOORDER
    INTO ls_cust_dl
    FROM zonta_cust_dl
    WHERE proceso = lo_values->process_any.

  ls_par-p_alias = lc_x.
  ls_par-p_out   = lc_t.
  ls_par-p_table = i_tabname.
  ls_par-p_dest  = i_dest.
  ls_par-proceso = lo_values->process_any.


  CALL METHOD lo_process->send_internal_table
    EXPORTING
      i_parameters = ls_par
      i_conf       = ls_cust_dl
      i_table      = i_table[]
    IMPORTING
      e_size       = lv_size
      e_records    = lv_records.

  SHIFT lv_size     LEFT DELETING LEADING '0'.
  SHIFT lv_records  LEFT DELETING LEADING '0'.

  e_size    = lv_size.
  e_records = lv_records.
ENDFUNCTION.
