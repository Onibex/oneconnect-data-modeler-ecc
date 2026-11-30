* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_OUTPUT_RELEASE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_output_release.
TYPES : BEGIN OF ty_nast,
          objky TYPE na_objkey,
          kschl TYPE kschl,
        END OF ty_nast,
        BEGIN OF ty_so,
          vbeln TYPE vbeln,
        END OF ty_so.
RANGES: s_kappl FOR nase-kappl,
        s_objky FOR nast-objky,
        s_kschl FOR nase-kschl.

DATA: i_nast   TYPE TABLE OF ty_nast,
      w_nast   TYPE ty_nast,
      i_so     TYPE TABLE OF ty_so,
      i_so_o   TYPE TABLE OF ty_so,
      w_so     TYPE ty_so,
      i_vbak   TYPE TABLE OF vbak,
      w_vbak   TYPE vbak,
      i_vbap   TYPE TABLE OF vbap,
      w_vbap   TYPE vbap,
      i_vbep   TYPE TABLE OF vbep,
      w_vbep   TYPE vbep,
      i_vbuk   TYPE TABLE OF vbuk,
      w_vbuk   TYPE vbuk,
      ws_kappl LIKE LINE OF s_kappl,
      ws_objky LIKE LINE OF s_objky,
      ws_kschl LIKE LINE OF s_kschl.

ws_kschl-sign    = 'I'.
ws_kschl-option  = 'EQ'.
ws_kschl-low     = 'ZPDL'.
APPEND ws_kschl TO s_kschl.
ws_kschl-low     = 'ZDDL'.
APPEND ws_kschl TO s_kschl.
ws_kschl-low     = 'ZFDL'.
APPEND ws_kschl TO s_kschl.

ws_kappl-sign    = 'I'.
ws_kappl-option  = 'EQ'.
ws_kappl-low     = 'V1'.
APPEND ws_kappl TO s_kappl.
ws_kappl-low     = 'V2'.
APPEND ws_kappl TO s_kappl.
ws_kappl-low     = 'V3'.
APPEND ws_kappl TO s_kappl.


**GET PENDING OUTPUTS
SELECT objky kschl
  INTO TABLE i_nast
  FROM nast
  WHERE kappl in s_kappl
    AND kschl IN s_kschl
    AND ( spras = 'E' OR spras = 'S' )
    AND vstat = '0'.
IF sy-subrc = 0.
  CLEAR: s_kappl, s_objky, s_kschl.
  ws_kappl-sign    = 'I'.
  ws_kappl-option  = 'EQ'.
  ws_kappl-low     = 'V1'.
  APPEND ws_kappl TO s_kappl.
  ws_kschl-sign    = 'I'.
  ws_kschl-option  = 'EQ'.
  ws_kschl-low     = 'ZPDL'.
  APPEND ws_kschl TO s_kschl.

  LOOP AT i_nast INTO w_nast WHERE kschl = 'ZPDL'.
    ws_objky-sign    = 'I'.
    ws_objky-option  = 'EQ'.
    ws_objky-low     = w_nast-objky.
    APPEND ws_objky TO s_objky.
  ENDLOOP.
**RELEASE OUTPUTS
  SUBMIT rsnast00 "USING SELECTION-SCREEN 1000
             WITH s_kappl IN s_kappl
             WITH s_objky IN s_objky
             WITH s_kschl IN s_kschl
             AND RETURN.


  CLEAR: s_kappl, s_objky, s_kschl.
  ws_kappl-sign    = 'I'.
  ws_kappl-option  = 'EQ'.
  ws_kappl-low     = 'V2'.
  APPEND ws_kappl TO s_kappl.
  ws_kschl-sign    = 'I'.
  ws_kschl-option  = 'EQ'.
  ws_kschl-low     = 'ZDDL'.
  APPEND ws_kschl TO s_kschl.

  LOOP AT i_nast INTO w_nast WHERE kschl = 'ZDDL'.
    ws_objky-sign    = 'I'.
    ws_objky-option  = 'EQ'.
    ws_objky-low     = w_nast-objky.
    APPEND ws_objky TO s_objky.
  ENDLOOP.
**RELEASE OUTPUTS
  SUBMIT rsnast00 "USING SELECTION-SCREEN 1000
             WITH s_kappl IN s_kappl
             WITH s_objky IN s_objky
             WITH s_kschl IN s_kschl
             AND RETURN.
  CLEAR: s_kappl, s_objky, s_kschl.
  ws_kappl-sign    = 'I'.
  ws_kappl-option  = 'EQ'.
  ws_kappl-low     = 'V3'.
  APPEND ws_kappl TO s_kappl.
  ws_kschl-sign    = 'I'.
  ws_kschl-option  = 'EQ'.
  ws_kschl-low     = 'ZFDL'.
  APPEND ws_kschl TO s_kschl.

  LOOP AT i_nast INTO w_nast WHERE kschl = 'ZFDL'.
    ws_objky-sign    = 'I'.
    ws_objky-option  = 'EQ'.
    ws_objky-low     = w_nast-objky.
    APPEND ws_objky TO s_objky.
  ENDLOOP.
**RELEASE OUTPUTS
  SUBMIT rsnast00 "USING SELECTION-SCREEN 1000
             WITH s_kappl IN s_kappl
             WITH s_objky IN s_objky
             WITH s_kschl IN s_kschl
             AND RETURN.
ENDIF.
