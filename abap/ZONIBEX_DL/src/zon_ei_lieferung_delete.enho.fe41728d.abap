"Name: \FU:LIEFERUNG_WRITE_DOCUMENT\SE:BEGIN\EI
ENHANCEMENT 0 ZON_EI_LIEFERUNG_DELETE.
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.

************************************************************************
***********            One Connect Call                     ************
************************************************************************
**  DATA: lt_changedoc TYPE cdpos_tab,
**        ls_changedoc TYPE cdpos.
**
**  CONSTANTS: lc_d    TYPE c       LENGTH 1 VALUE 'D',
**             lc_lips TYPE tabname  VALUE 'LIPS',
**             lc_likp TYPE tabname  VALUE 'LIKP',
**             lc_vbpa TYPE tabname  VALUE 'VBPA',
**             lc_objc TYPE string   VALUE 'LIEFERUNG'.
**
**  CLEAR lt_changedoc[].
**
**  ls_changedoc-objectid = objectid.
**  ls_changedoc-chngind = lc_d.
**
**  IF upd_lips = lc_d.
**    ls_changedoc-tabname = lc_lips.
**    LOOP AT ylips INTO DATA(ls_lips) WHERE kz = lc_d.
**      ls_changedoc-tabkey = |{ ls_lips-mandt }| & |{ ls_lips-vbeln }| & |{ ls_lips-posnr }|.
**      APPEND ls_changedoc TO lt_changedoc.
**    ENDLOOP.
**  ENDIF.
**
**
**  IF upd_likp = lc_d.
**    ls_changedoc-tabname = lc_likp.
**    ls_changedoc-tabkey = |{ n_likp-mandt }| & |{ n_likp-vbeln }|.
**    APPEND ls_changedoc TO lt_changedoc.
**  ENDIF.
**
**  IF lines( lt_changedoc ) > 0.
**    CALL FUNCTION 'ZONFM_ONE_DELETE_GENERAL'
**      IN BACKGROUND TASK DESTINATION 'NONE'
**      EXPORTING
**        change_doc_object = lc_objc
***       objtype           = objtype
**        objkey            = objectid
**      TABLES
**        deletion_table    = lt_changedoc[].
**  ENDIF.

ENDENHANCEMENT.
