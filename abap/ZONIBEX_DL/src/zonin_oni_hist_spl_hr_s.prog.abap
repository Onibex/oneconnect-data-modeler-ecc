* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_HIST_SPL_HR_S
*&---------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK b5 WITH FRAME TITLE text-t05.
PARAMETERS: p_pers RADIOBUTTON GROUP rada USER-COMMAND proc MODIF ID all, "per Structure
            p_orgs  RADIOBUTTON GROUP rada DEFAULT 'X' MODIF ID all. "orgsonnel
SELECTION-SCREEN END OF BLOCK b5.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-t01.
*Personnel structure
SELECT-OPTIONS:
                s_begda  FOR pa0001-begda MODIF ID all,
                s_endda  FOR rp50g-endda MODIF ID all,
                s_infty  FOR t778t-infty MODIF ID per,
                s_subty  FOR T778U-subty MODIF ID per,
                s_PERNR  FOR pa0001-PERNR MODIF ID per.
*                s_werks  FOR pa0001-werks MODIF ID per,
*                s_brtrl  FOR pa0001-btrtl MODIF ID per.
*                s_orgsg  FOR pa0001-orgsg MODIF ID per,
*                s_orgsk  FOR pa0001-orgsk MODIF ID per.

* Org structure
SELECT-OPTIONS:
                s_inftyp  FOR t582a-infty MODIF ID org,
                s_subtyp  FOR T778U-subty MODIF ID org,
                s_otype FOR hrp1001-otype MODIF ID org,
                s_objid FOR hrp1001-objid MODIF ID org,
                s_plvar FOR hrp1001-plvar MODIF ID org.
*                s_rsign FOR hrp1001-rsign MODIF ID org,
*                s_relat FOR hrp1001-relat MODIF ID org,
*                s_istat FOR hrp1001-istat MODIF ID org,
*                s_priox FOR hrp1001-priox MODIF ID org.
SELECTION-SCREEN END OF BLOCK b1.


SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-t02.
PARAMETERS: p_string RADIOBUTTON GROUP 99 MODIF ID all,
            p_saptyp RADIOBUTTON GROUP 99 DEFAULT 'X' MODIF ID all.
SELECTION-SCREEN SKIP 1.
PARAMETERS: p_field RADIOBUTTON GROUP 98 MODIF ID all,
            p_alias RADIOBUTTON GROUP 98 DEFAULT 'X' MODIF ID all.
SELECTION-SCREEN END OF BLOCK b2.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE text-t03.
PARAMETERS: p_loga RADIOBUTTON GROUP log DEFAULT 'X' MODIF ID all,
            p_loge RADIOBUTTON GROUP log MODIF ID all,
            p_logn RADIOBUTTON GROUP log MODIF ID all.

SELECTION-SCREEN END OF BLOCK b3.


SELECTION-SCREEN BEGIN OF BLOCK b4 WITH FRAME TITLE text-t04.
PARAMETERS: p_dest TYPE rfcdest MODIF ID all.
SELECTION-SCREEN END OF BLOCK b4.
