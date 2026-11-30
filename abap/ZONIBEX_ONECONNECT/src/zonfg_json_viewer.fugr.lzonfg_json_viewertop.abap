* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
FUNCTION-POOL zonfg_json_viewer.            "MESSAGE-ID ..

* INCLUDE LZONFG_JSON_VIEWERD...             " Local class definition

DATA go_viewer_ref TYPE REF TO object.

DATA: gv_json     TYPE string,
      gv_caption  TYPE c, "string,
      gv_width    TYPE i,
      gv_height   TYPE i,
      gv_pbo_done TYPE abap_bool,
      go_dialog   TYPE REF TO cl_gui_dialogbox_container,
      go_editor   TYPE REF TO cl_gui_textedit.


CLASS lcl_events DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS: on_close
                FOR EVENT close OF cl_gui_dialogbox_container
      IMPORTING sender.
ENDCLASS.

CLASS lcl_events IMPLEMENTATION.
  METHOD on_close.
    sender->free( ).
    CLEAR go_dialog.
    CLEAR go_editor.
    LEAVE TO SCREEN 0.
  ENDMETHOD.
ENDCLASS.
