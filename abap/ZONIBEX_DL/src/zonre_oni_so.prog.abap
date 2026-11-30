* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report  ZONRE_ONI_SO_EXPORT
*&         Order History Report                                        *
*&                                                                     *
*&---------------------------------------------------------------------*
*&        ONIBEX                                                       *
*&---------------------------------------------------------------------*

REPORT zonre_oni_so.


***INCLUDE: zonin_oni_so_t,
***         zonin_oni_so_s,
***         zonin_oni_so_f.
****include zonin_oni_so_export_f01.
***
***INITIALIZATION.
***  PERFORM initialization.
***
***AT SELECTION-SCREEN OUTPUT.
***
***  PERFORM selectionscreen  .
***
***START-OF-SELECTION.
***  PERFORM get_data.
***
****  PERFORM create_text.
