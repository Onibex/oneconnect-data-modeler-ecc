* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report  ZONRE_DELETE_LOGS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT zonre_delete_logs.

PARAMETERS:
lv_log TYPE i.
*lv_log TYPE t5a4a-dlydy,
*lv_mont TYPE t5a4a-dlymo,
*lv_year TYPE t5a4a-dlyyr.


START-OF-SELECTION.
  PERFORM delete_log.
*&---------------------------------------------------------------------*
*&      Form  DELETE_LOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM delete_log .
  DATA: lv_daten   TYPE p0001-begda,
        lv_date    TYPE p0001-begda.
  DATA: lt_log TYPE STANDARD TABLE OF zonta_log_ext,
        lt_logcon TYPE STANDARD TABLE OF zonta_log_con,
        lv_lines TYPE i,
        lv_lines2 TYPE i.

  lv_date = sy-datum - lv_log.

*  CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
*    EXPORTING
*      date      = lv_date
*      days      = lv_log
*      months    = lv_mont
*      signum    = '-'
*      years      = lv_year
*    IMPORTING
*      calc_date = lv_daten.

  SELECT * FROM zonta_log_ext
    INTO TABLE lt_log WHERE execution_date < lv_date .
  DESCRIBE TABLE lt_log LINES lv_lines.

  SELECT * FROM zonta_log_con INTO TABLE lt_logcon WHERE execution_date < lv_date.
  DESCRIBE TABLE lt_logcon LINES lv_lines2.

  DELETE FROM zonta_log_ext WHERE execution_date < lv_date.
  DELETE FROM zonta_log_con WHERE execution_date < lv_date.

  WRITE: 'Se eliminaron un total de ' .
  WRITE: lv_lines .
  WRITE: 'registros de la tabla ZONTA_LOG_EXT'.
  SKIP.

  WRITE 'Se eliminaron un total de '.
  WRITE lv_lines2.
  WRITE 'registros de la tabla ZONTA_LOG_CON'.


ENDFORM.                    " DELETE_LOG
