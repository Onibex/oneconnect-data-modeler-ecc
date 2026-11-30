* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
****&---------------------------------------------------------------------*
****&  Include           ZONIN_ONI_SO_S
****&---------------------------------------------------------------------*
***
***SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-t01.
***SELECT-OPTIONS:  s_doc FOR vbak-vbeln NO-DISPLAY,
***               s_cus FOR vbak-kunnr NO-DISPLAY,
***               s_dat FOR vbak-audat,
***               s_vko FOR vbak-vkorg NO-DISPLAY,
***               s_aua FOR vbak-auart NO-DISPLAY.
***SELECTION-SCREEN END OF BLOCK b1.
***
***SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE TEXT-t02.
***PARAMETERS: doc_sd RADIOBUTTON GROUP rad  USER-COMMAND frad1 DEFAULT 'X',
***            doc_mm RADIOBUTTON GROUP rad,
***            doc_fi RADIOBUTTON GROUP rad.
***SELECTION-SCREEN END OF BLOCK b2.
