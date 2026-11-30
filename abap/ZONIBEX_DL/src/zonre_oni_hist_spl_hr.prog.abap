* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report  ZONRE_ONI_HIST_SPL                                          *
*&  Main program to extract transactional and historical sets of data  *
*&  to be sent to Kafka                                                *
*&                                                                     *
*&
*&---------------------------------------------------------------------*
*&        ONIBEX                                                       *
*&---------------------------------------------------------------------*
REPORT ZONRE_ONI_HIST_SPL_HR.

INCLUDE ZONIN_ONI_HIST_SPL_HR_T.
INCLUDE ZONIN_ONI_HIST_SPL_HR_S.
INCLUDE ZONIN_ONI_HIST_SPL_HR_F.

INITIALIZATION.

AT SELECTION-SCREEN OUTPUT.
  PERFORM selectionscreen  .
*
START-OF-SELECTION.
  PERFORM get_data.
