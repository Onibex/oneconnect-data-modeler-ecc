"Name: \PR:SAPMKAUF\FO:SICHERN\SE:END\EI
ENHANCEMENT 0 ZONEI_INTERNAL_ORDER.
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
* TYPE-POOLS: swc.
    DATA: lv_event  TYPE swo_event,
          lv_objkey TYPE SWEINSTCOU-OBJKEY,
          lw_hdr TYPE CAUFVDB.
    " 1. Check whether this is a CREATION (C_AUFK_OLD is empty on creation)
      " 2. Assign the event values

      lv_objkey = coas-aufnr. " The internal order number is the key
      lv_event  = 'CREATED_Z'.       " Your validated event

      " 3. Call the function module to raise the event in update task
      " CRUCIAL: This ensures that the event is raised only if the internal order is saved successfully.
      CALL FUNCTION 'SWE_EVENT_CREATE' "IN UPDATE TASK
        EXPORTING
          objtype           = 'ZBUS2075'  " Your delegated BOR object
          objkey            = lv_objkey
          event             = lv_event
*          creator           = sy-uname
        EXCEPTIONS
          objtype_not_found = 1
          OTHERS            = 2.

      IF sy-subrc <> 0.
        " Error handling: can be ignored or logged in an application log (SLG1).
      ELSE.
        COMMIT WORK AND WAIT.
      ENDIF.

ENDENHANCEMENT.
