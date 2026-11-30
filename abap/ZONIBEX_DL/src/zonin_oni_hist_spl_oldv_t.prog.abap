* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_HIST_SPL_T
*&---------------------------------------------------------------------*

CONSTANTS: c_e         TYPE c           VALUE 'E',
           c_a         TYPE c           VALUE 'A',
           c_n         TYPE c           VALUE 'N',
           c_x         TYPE c           VALUE 'X'.

TABLES: vbak,
        mara,
        mard,
        kna1,
        knvv,
        ska1,
        ekko,
        eban,
        vbrk,
        likp,
        afko,
        lfa1,
        lfb1,
        but000,
        mseg,
        vttk.

DATA:  v_out    TYPE c.
