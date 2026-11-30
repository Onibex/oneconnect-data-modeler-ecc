* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_HIST_SPL_HR_T
*&---------------------------------------------------------------------*

CONSTANTS: c_e   TYPE c           VALUE 'E',
           c_a   TYPE c           VALUE 'A',
           c_n   TYPE c           VALUE 'N',
           c_x   TYPE c           VALUE 'X',
           c_s   TYPE c           VALUE 'S',
           c_t   TYPE c           VALUE 'T',
           c_pa  type c LENGTH 2  value 'PA',
           c_hrp type c LENGTH 3  value 'HRP'.


TABLES: rp50g,
        t778t,
        t582a,
        t778u,
        pa0001,
        hrp1001.
