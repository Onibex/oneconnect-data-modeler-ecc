* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONRE_DATALAKE_PAI.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_9000 INPUT.
  CASE sy-ucomm.
    WHEN 'EXIT' OR 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'EXE'.
      case ABAP_TRUE.
        when p_sm59.
          CALL TRANSACTION 'SM59'.
        when p_datal.
          CALL TRANSACTION 'ZONT_DATALAKE_V'.
        when p_tabdl.
          CALL TRANSACTION 'ZONT_DATALAKE_T'.
        when p_konv.
          CALL TRANSACTION 'ZONT_DATALAKE_K'.
     endcase.
*      IF p_sm59 = abap_true.
*        CALL TRANSACTION 'SM59'.
*      ENDIF.
*      IF p_datal = abap_true.
*        CALL TRANSACTION 'ZONT_DATALAKE_V'.
*      ENDIF.
*      IF p_tabdl = abap_true.
*        CALL TRANSACTION 'ZONT_DATALAKE_T'.
*      ENDIF.
*      IF p_konv = abap_true.
*        CALL TRANSACTION 'ZONT_DATALAKE_K'.
*      ENDIF.


  ENDCASE.
ENDMODULE.
