* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_ONE_FILL_ALIAS
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_one_fill_alias.


INCLUDE zonin_one_fill_alias_top.
INCLUDE zonin_one_fill_alias_sel.
INCLUDE zonin_one_fill_alias_form.

AT SELECTION-SCREEN OUTPUT.

  PERFORM selectionscreen  .

START-OF-SELECTION.
  PERFORM get_data.
  IF p_test = abap_false.
    PERFORM update_data.
  ENDIF.
  PERFORM display.
