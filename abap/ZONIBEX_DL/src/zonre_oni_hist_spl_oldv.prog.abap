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
*&        Agosto 2022                                                  *
*&---------------------------------------------------------------------*

REPORT zonre_oni_hist_spl_oldv.

INCLUDE ZONIN_ONI_HIST_SPL_OLDV_T.
*INCLUDE zonin_oni_hist_spl_t.
INCLUDE ZONIN_ONI_HIST_SPL_OLDV_S.
*INCLUDE zonin_oni_hist_spl_s.
INCLUDE ZONIN_ONI_HIST_SPL_OLDV_F.
*INCLUDE zonin_oni_hist_spl_f.

INITIALIZATION.

AT SELECTION-SCREEN OUTPUT.

  PERFORM selectionscreen  .

START-OF-SELECTION.
  PERFORM get_data.
