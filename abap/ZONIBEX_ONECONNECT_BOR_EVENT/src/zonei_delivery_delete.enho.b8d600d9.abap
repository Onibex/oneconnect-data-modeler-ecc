"Name: \PR:SAPMV50A\FO:USEREXIT_DELETE_DOCUMENT\SE:END\EI
ENHANCEMENT 0 ZONEI_DELIVERY_DELETE.
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*ONECONNECT ONIBEX TRIGGER BUS2032
  DATA :
    lv_dest  TYPE rfcdest,
    lv_alias TYPE char1,
    lv_field TYPE char1,
    lv_class TYPE REF TO zoncl_fetch_data,
    lv_vbeln TYPE vbeln,
    lr_vbeln TYPE zontt_vbelnr,
    lw_vbeln TYPE zonst_vbelnr.

  LOOP AT xlips INTO DATA(w_lips).
    lw_vbeln-sign = 'I'.
    lw_vbeln-option = 'EQ'.
    lw_vbeln-low = w_lips-vgbel.
    APPEND lw_vbeln TO lr_vbeln.
  ENDLOOP.

  SORT lr_vbeln BY low.
  DELETE ADJACENT DUPLICATES FROM lr_vbeln COMPARING low.
  CALL FUNCTION 'ZONFM_BUS2032_FROM_LIKP'
   IN UPDATE TASK
   EXPORTING
     FROMDEL               = 'X'
     DOCUMENTS             = lr_vbeln.

ENDENHANCEMENT.
