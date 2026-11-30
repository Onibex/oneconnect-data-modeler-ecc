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
REPORT zonre_send_custom_table2.

DATA: lt_opt TYPE zon_ttrsdsselopt,
      ls_par type zonst_parameters.


PARAMETERS: p_table TYPE zonta_dl_columns-tabname,
            p_query TYPE string,
            p_dest  TYPE rfcdest.


ls_par-p_out   = 'T'.
ls_par-p_table = p_table.
ls_par-p_log   = 'A'.
ls_par-p_dest  = p_dest.
ls_par-p_alias = 'X'.
ls_par-proceso = 'ANY'.

* Call main function to do the whole procedure
CALL FUNCTION 'ZONFM_ONE_CONNECT'
  EXPORTING
    i_query      = p_query
    i_parameters = ls_par
    i_options    = lt_opt[].
