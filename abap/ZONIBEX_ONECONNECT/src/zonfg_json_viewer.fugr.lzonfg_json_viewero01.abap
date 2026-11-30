* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE LZONFG_JSON_VIEWERO01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  PBO_JSON  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE pbo_json OUTPUT.

  SET PF-STATUS ''.
  SET TITLEBAR ''.

  IF gv_pbo_done = abap_false.

    CREATE OBJECT go_dialog
      EXPORTING
        width    = gv_width
        height   = gv_height
        top      = 100
        left     = 100
        caption  = gv_caption
        lifetime = cntl_lifetime_dynpro.

    SET HANDLER lcl_events=>on_close FOR go_dialog.

    CREATE OBJECT go_editor
      EXPORTING parent = go_dialog.

    go_editor->set_textstream( text = gv_json ).
    go_editor->set_readonly_mode( readonly_mode = 1 ).

    cl_gui_cfw=>flush( ).

    gv_pbo_done = abap_true.
  ENDIF.

ENDMODULE.
