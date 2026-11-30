* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_IM_ONBA_LE_SHIPMENT definition
  public
  final
  create public .

public section.

  interfaces IF_EX_BADI_LE_SHIPMENT .
protected section.
private section.
ENDCLASS.



CLASS ZONCL_IM_ONBA_LE_SHIPMENT IMPLEMENTATION.


  METHOD if_ex_badi_le_shipment~at_save.
************************************************************************
***********            One Connect Call                     ************
************************************************************************
    DATA: lt_changedoc TYPE cdpos_tab,
          ls_changedoc TYPE cdpos,
          lv_objectid  TYPE cdobjectv.

    CONSTANTS: lc_d    TYPE c       LENGTH 1 VALUE 'D',
               lc_vttk TYPE tabname  VALUE 'VTTK',
               lc_vttp TYPE tabname  VALUE 'VTTP',
               lc_objc TYPE string   VALUE 'TRANSPORT'.

    CLEAR lt_changedoc[].

    DATA: lt_vttk TYPE cxshipment-old_vttk,
          lt_vttp TYPE cxshipment-old_vttp.

    lt_vttk = im_shipments_at_save-old_vttk.
    lt_vttp = im_shipments_at_save-old_vttp.

    DELETE lt_vttk WHERE updkz NE lc_d.
    DELETE lt_vttp WHERE updkz NE lc_d.

    DATA: ls_vttk LIKE LINE OF lt_vttk,
          ls_vttp LIKE LINE OF lt_vttp.

    LOOP AT lt_vttk INTO ls_vttk.
      CLEAR ls_changedoc.
      lv_objectid = ls_changedoc-objectid = ls_vttk-tknum.
      ls_changedoc-chngind = lc_d.
      ls_changedoc-tabname = lc_vttk.
      CONCATENATE ls_vttk-mandt ls_vttk-tknum INTO ls_changedoc-tabkey.
      APPEND ls_changedoc TO lt_changedoc.
    ENDLOOP.

    LOOP AT lt_vttp INTO ls_vttp.
      CLEAR ls_changedoc.
      lv_objectid = ls_changedoc-objectid = ls_vttp-tknum.
      ls_changedoc-chngind = lc_d.
      ls_changedoc-tabname = lc_vttp.
      CONCATENATE ls_vttp-mandt ls_vttp-tknum ls_vttp-tpnum INTO ls_changedoc-tabkey.
      APPEND ls_changedoc TO lt_changedoc.
    ENDLOOP.






    IF lines( lt_changedoc ) > 0.
      CALL FUNCTION 'ZONFM_ONE_DELETE_GENERAL'
        IN BACKGROUND TASK DESTINATION 'NONE'
        EXPORTING
          change_doc_object = lc_objc
          objkey            = lv_objectid
        TABLES
          deletion_table    = lt_changedoc[].
    ENDIF.

  ENDMETHOD.


  method IF_EX_BADI_LE_SHIPMENT~BEFORE_UPDATE.
  endmethod.


  method IF_EX_BADI_LE_SHIPMENT~IN_UPDATE.
  endmethod.
ENDCLASS.
