FUNCTION zonfm_onec_del_any.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(CHANGEDOCUMENT_HEADER) LIKE  CDHDR STRUCTURE  CDHDR
*"     VALUE(OBJECTTYPE) LIKE  SWOTOBJID-OBJTYPE
*"     VALUE(OBJECTKEY) LIKE  SWOTOBJID-OBJKEY
*"  EXPORTING
*"     VALUE(OBJECTKEY) LIKE  SWOTOBJID-OBJKEY
*"  TABLES
*"      CHANGEDOCUMENT_POSITION STRUCTURE  CDPOS
*"  EXCEPTIONS
*"      NOT_FOUND
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.


************************************************************************
***********            One Connect Call                     ************
************************************************************************

  CALL FUNCTION 'ZONFM_ONE_DELETE_GENERAL'
    IN BACKGROUND TASK DESTINATION 'NONE'
    EXPORTING
      change_doc_object = changedocument_header-objectclas
      objtype           = objecttype
      objkey            = objectkey
    TABLES
      deletion_table    = changedocument_position[].

ENDFUNCTION.
