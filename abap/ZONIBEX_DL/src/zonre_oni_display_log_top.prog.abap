* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include  ZONRE_ONI_DISPLAY_LOG_TOP
*&---------------------------------------------------------------------*


TABLES: zonst_log_ext,
        zonst_log_ext_alv.

DATA: gt_log        TYPE STANDARD TABLE OF zonst_log_ext_alv,
      gv_numc(10)   TYPE n,
      gt_key        TYPE zon_trsdsselopt,
      gt_header     TYPE balhdr_t,
      gt_aux        TYPE balhdr_t,
      gt_log_handle TYPE bal_t_logh,
      gt_msg_handle TYPE bal_t_msgh,
      gt_lock       TYPE balhdr_t.

DATA: ls_key type RSDSSELOPT.

FIELD-SYMBOLS: <fs_key>  like line of gt_key.


CONSTANTS: c_i      TYPE char1  VALUE 'I',
           c_eq     TYPE char2  VALUE 'EQ',
           c_x      TYPE char1  VALUE 'X',
           c_green  TYPE icon_d VALUE '@08@',
           c_yellow TYPE icon_d VALUE '@09@',
           c_red    TYPE icon_d VALUE '@0A@',
           c_w      TYPE c      VALUE 'W',
           c_e      TYPE c      VALUE 'E',
           c_s      TYPE c      VALUE 'S'.
