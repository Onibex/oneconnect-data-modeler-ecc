* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_ONEC_FILLT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_onec_fillt.



perform fill_main_customizing.
perform fill_business_proc_customizing.
perform fill_cust.
perform fill_alias.

INCLUDE zonin_onec_fillt_f01.
