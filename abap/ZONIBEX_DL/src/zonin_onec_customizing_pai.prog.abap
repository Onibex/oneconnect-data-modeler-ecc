* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONIN_ONEC_CUSTOMIZING_PAI.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_commnd_0100 INPUT.
  gv_code = sy-ucomm.

  CASE gv_code.
    WHEN 'BACK' OR 'EXIT'.
      LEAVE PROGRAM.
    WHEN 'FIELDSB'.
      call screen 200.
    WHEN 'TABLESB'.
      perform call_table_join.

  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.

  gv_code = sy-ucomm.

  CASE gv_code.
    WHEN 'BACK' OR 'EXIT'.
      LEAVE TO SCREEN 100.

  ENDCASE.
ENDMODULE.
