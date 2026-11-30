FUNCTION ZONFM_OC_JSON_DISPLAY.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IV_JSON) TYPE  STRING
*"     VALUE(IV_CAPTION) TYPE  STRING DEFAULT 'JSON Viewer'
*"     VALUE(IV_WIDTH) TYPE  I DEFAULT 700
*"     VALUE(IV_HEIGHT) TYPE  I DEFAULT 500
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
  " Store parameters in function group variables (TOP include)
  gv_json     = iv_json.
  gv_caption  = iv_caption.
  gv_width    = iv_width.
  gv_height   = iv_height.
  gv_pbo_done = abap_false.

  " CALL SCREEN lives here inside the function group — this is valid
  CALL SCREEN 900.


ENDFUNCTION.
