* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONIN_ONEC_CUSTOMIZING_MODULE.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  CREATE_DROPDOWN_CDOBJCL  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE CREATE_DROPDOWN_CDOBJCL INPUT.
types: BEGIN OF st_vrm,
    key(40)  type c,
    text(80) type c,
  end of st_vrm.

    DATA lt_obj_dl TYPE STANDARD TABLE OF st_vrm."zonta_obj_dl.
    SELECT CDOBJCL as key TEXT  as text
      INTO CORRESPONDING FIELDS OF TABLE lt_obj_dl
       FROM zonta_obj_dl.


CALL FUNCTION 'VRM_SET_VALUES'
  EXPORTING
    ID                    = 'CDOBJCL'
    VALUES                = lt_obj_dl
 EXCEPTIONS
   ID_ILLEGAL_NAME       = 1
   OTHERS                = 2
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.
*
*    CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
*         EXPORTING
*              retfield        = 'CDOBJCL'
*              value_org       = 'S'
*         TABLES
*              value_tab       = lt_obj_dl
*         EXCEPTIONS
*              parameter_error = 1
*              no_values_found = 2
*              OTHERS          = 3.
*    IF sy-subrc <> 0.
*
*    ENDIF.
ENDMODULE.
