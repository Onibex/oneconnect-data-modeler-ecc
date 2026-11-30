* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_OC_SYNCH_METADATA
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_oc_synch_metadata.

INCLUDE zonin_oc_synch_metadata_top.
INCLUDE zonin_oc_synch_metadata_forms.

****INITIALIZATION.
****  DATA: lt_excl TYPE TABLE OF sy-ucomm.
****    APPEND 'SAVE'  TO lt_excl.   " Save variant
****    APPEND 'SJOB'  TO lt_excl.   " Run in background
****    APPEND 'BACK'  TO lt_excl.   " Back
****    APPEND 'EXIT'  TO lt_excl.   " Salir
****    APPEND 'GETV'  TO lt_excl.   " Get variant
****
****    CALL FUNCTION 'RS_SET_SELSCREEN_STATUS'
****      EXPORTING
****        p_status  = '%_SCREEN'
****        p_program = sy-repid
****      TABLES
****        p_exclude = lt_excl.

AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF screen-name = 'P_DEST'.
      IF p_send = abap_true.
        screen-input = 1.
      ELSE.
        screen-input = 0.
      ENDIF.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_dom-low.
  PERFORM f4_domain USING 'LOW'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_dom-high.
  PERFORM f4_domain USING 'HIGH'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_ent-low.
  PERFORM f4_entity USING 'LOW'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_ent-high.
  PERFORM f4_entity USING 'HIGH'.



START-OF-SELECTION.

  PERFORM do_selection_process.

END-OF-SELECTION.
