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

REPORT zonre_oni_hist_spl.

INCLUDE zonin_oni_hist_spl_t.
INCLUDE zonin_oni_hist_spl_s.
INCLUDE zonin_oni_hist_spl_f.

INITIALIZATION.
  PERFORM fill_globals.

AT SELECTION-SCREEN OUTPUT.
  PERFORM selectionscreen  .

START-OF-SELECTION.
  PERFORM get_data.
