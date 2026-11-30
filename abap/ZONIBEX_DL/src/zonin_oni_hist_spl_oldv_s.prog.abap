* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_HIST_SPL_S
*&---------------------------------------------------------------------*


SELECTION-SCREEN BEGIN OF BLOCK ba WITH FRAME TITLE TEXT-t15.
  PARAMETERS: p_ordec RADIOBUTTON GROUP rada USER-COMMAND proc DEFAULT 'X' MODIF ID all, "Sales
              p_procp RADIOBUTTON GROUP rada MODIF ID all,  "Procure to pay
              p_pplan RADIOBUTTON GROUP rada MODIF ID all,  "Production
              p_finan RADIOBUTTON GROUP rada MODIF ID all,  "Finance
              p_invm  RADIOBUTTON GROUP rada MODIF ID all,  "Inventory Management
              doc_sp  RADIOBUTTON GROUP rada MODIF ID all.  "Special
SELECTION-SCREEN END OF BLOCK ba.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-t14.
  PARAMETERS: p_tran RADIOBUTTON GROUP all USER-COMMAND frad DEFAULT 'X',  "Transactional Data
              p_mast RADIOBUTTON GROUP all.                                "Master data
SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE TEXT-t02.
  PARAMETERS: doc_sco RADIOBUTTON GROUP rad MODIF ID msl USER-COMMAND frad1,
              doc_quo RADIOBUTTON GROUP rad MODIF ID msl,
              doc_sd1 RADIOBUTTON GROUP rad MODIF ID msl DEFAULT 'X',
              doc_tr  RADIOBUTTON GROUP rad MODIF ID msl,
              doc_del RADIOBUTTON GROUP rad MODIF ID msl,
              doc_otr RADIOBUTTON GROUP rad MODIF ID msl,
              doc_fac RADIOBUTTON GROUP rad MODIF ID msl,
              doc_sd  RADIOBUTTON GROUP rad MODIF ID msl,
              doc_mm  RADIOBUTTON GROUP rad MODIF ID com,
              doc_pr  RADIOBUTTON GROUP rad MODIF ID pur,
              doc_pp  RADIOBUTTON GROUP rad MODIF ID ppo.

SELECTION-SCREEN END OF BLOCK b3.



SELECTION-SCREEN BEGIN OF BLOCK b4 WITH FRAME TITLE TEXT-t07.
  PARAMETERS:
    r_matnr RADIOBUTTON GROUP mad USER-COMMAND mada DEFAULT 'X' MODIF ID mas,
    r_kunnr RADIOBUTTON GROUP mad MODIF ID mas,
    r_lifnr RADIOBUTTON GROUP mad MODIF ID mas.
*                  r_saknr  RADIOBUTTON GROUP mad MODIF ID mas.
  SELECT-OPTIONS: s_matnr  FOR mara-matnr MODIF ID mam,
                  s_mtart  FOR mara-mtart MODIF ID mam,
                  s_matkl  FOR mara-matkl MODIF ID mam,
                  s_werks  FOR mard-werks MODIF ID mam,
                  s_lgort  FOR mard-lgort MODIF ID mam,
                  s_kunnr  FOR kna1-kunnr MODIF ID mak,
                  s_vkorg  FOR knvv-vkorg MODIF ID mak,
                  s_vtweg  FOR knvv-vtweg MODIF ID mak,
                  s_spart  FOR knvv-spart MODIF ID mak,
                  s_lifnr  FOR lfa1-lifnr MODIF ID mav,
                  s_bukrs  FOR lfb1-bukrs MODIF ID mav,
                  s_ktokk  FOR lfa1-ktokk MODIF ID mav.
*                  s_saknr  FOR ska1-saknr MODIF ID maf no-DISPLAY.
SELECTION-SCREEN END OF BLOCK b4.

SELECTION-SCREEN BEGIN OF BLOCK b5 WITH FRAME TITLE TEXT-t03.
  PARAMETERS: p_table TYPE zonta_data_lake-tabname MODIF ID spe,
              p_query TYPE string MODIF ID spe.
  SELECTION-SCREEN BEGIN OF LINE.
    SELECTION-SCREEN POSITION 1.
    SELECTION-SCREEN COMMENT 1(79) TEXT-t04 MODIF ID spe.
  SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b5.

SELECTION-SCREEN BEGIN OF BLOCK b6 WITH FRAME TITLE TEXT-t08.
  SELECT-OPTIONS:  s_dat     FOR vbak-audat MODIF ID msl.
  SELECT-OPTIONS:  s_badat   FOR eban-badat MODIF ID pur.
  SELECT-OPTIONS:  s_erdat   FOR ekko-bedat MODIF ID com.

  SELECT-OPTIONS:  s_vbeln   FOR vbak-vbeln MODIF ID sal,
                   s_auart   FOR vbak-auart MODIF ID sal,
                   s_vbeln2  FOR vbrk-vbeln MODIF ID sas.

  SELECT-OPTIONS:  s_tknum   FOR vttk-tknum MODIF ID tr.

  SELECT-OPTIONS:  s_vbelnf  FOR vbrk-vbeln MODIF ID fac,
                   s_fkart   FOR vbrk-fkart MODIF ID fac.
  SELECT-OPTIONS:  s_vbelnd  FOR likp-vbeln MODIF ID del,
                   s_lfart   FOR likp-lfart MODIF ID del.

* Purchase orders
  SELECT-OPTIONS:  s_ebeln   FOR ekko-ebeln MODIF ID com,
                   s_bsart   FOR ekko-bsart MODIF ID com.
  SELECT-OPTIONS:  s_banfn   FOR eban-banfn MODIF ID pur,
                   s_bsartp  FOR eban-bsart MODIF ID pur.

* Production Orders
  SELECT-OPTIONS:  s_aufnr   FOR afko-aufnr MODIF ID pp,
                   s_gltrp   FOR afko-gltrp MODIF ID pp,
                   s_gstrp   FOR afko-gstrp MODIF ID pp,
                   s_ftrms   FOR afko-ftrms MODIF ID pp,
                   s_gltrs   FOR afko-gltrs MODIF ID pp,
                   s_gstrs   FOR afko-gstrs MODIF ID pp,
                   s_gstri   FOR afko-gstri MODIF ID pp,
                   s_getri   FOR afko-getri MODIF ID pp.

  SELECT-OPTIONS:  s_mjahr  FOR mseg-mjahr MODIF ID min,
                   s_mblnr  FOR mseg-mblnr MODIF ID min.
SELECTION-SCREEN END OF BLOCK b6.

SELECTION-SCREEN BEGIN OF BLOCK b7 WITH FRAME TITLE TEXT-t09.
  PARAMETERS: p_string RADIOBUTTON GROUP 99,
              p_saptyp RADIOBUTTON GROUP 99 DEFAULT 'X'.
  SELECTION-SCREEN SKIP 1.
  PARAMETERS: p_field RADIOBUTTON GROUP 98 DEFAULT 'X',
              p_alias RADIOBUTTON GROUP 98.

SELECTION-SCREEN END OF BLOCK b7.

SELECTION-SCREEN BEGIN OF BLOCK b8 WITH FRAME TITLE TEXT-t16.
  PARAMETERS: p_loga RADIOBUTTON GROUP log DEFAULT 'X',
              p_loge RADIOBUTTON GROUP log,
              p_logn RADIOBUTTON GROUP log.

SELECTION-SCREEN END OF BLOCK b8.


SELECTION-SCREEN BEGIN OF BLOCK b9 WITH FRAME TITLE TEXT-t17.
  PARAMETERS: p_dest TYPE rfcdest.
SELECTION-SCREEN END OF BLOCK b9.
