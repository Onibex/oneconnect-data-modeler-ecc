* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_SO_EXPORT_F01
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .

  DATA:lt_so     TYPE  zon_trsdsselopt,
       lt_vbeln  TYPE  zon_trsdsselopt,
       lt_auart  TYPE  zon_trsdsselopt,
       lt_matnr  TYPE  zon_trsdsselopt,
       lt_kunnr  TYPE  zon_trsdsselopt,
       lt_ebeln  TYPE  zon_trsdsselopt,
       lt_bsart  TYPE  zon_trsdsselopt,
       lt_banfn  TYPE  zon_trsdsselopt,
       lt_saknr  TYPE  zon_trsdsselopt,
       lt_vbelnd TYPE  zon_trsdsselopt,
       lt_vbelnf TYPE  zon_trsdsselopt,
       lt_fkart  TYPE  zon_trsdsselopt,
       lt_lfart  TYPE  zon_trsdsselopt,
       lt_aufnr  TYPE  zon_trsdsselopt,
       ls_par    TYPE  zonst_parameters,
       lt_opt    TYPE  zon_ttrsdsselopt,
       ls_opt    TYPE  zon_strsdsselopt,
       ls_tmp    TYPE  zon_trsdsselopt,
       lv_error  TYPE  c.



  CLEAR v_out.
  IF p_string IS NOT INITIAL.
    v_out = 'S'.
  ELSE.
    v_out = 'T'.
  ENDIF.

  DATA wa_sop LIKE LINE OF s_erdat.
  IF doc_mm = c_x.
    REFRESH lt_so.
    LOOP AT s_erdat INTO wa_sop.
      APPEND wa_sop TO lt_so.
    ENDLOOP.
*    MOVE-CORRESPONDING s_erdat  TO lt_so.
  ELSEIF doc_pr = c_x.
    REFRESH lt_so.
    LOOP AT s_badat INTO wa_sop.
      APPEND wa_sop TO lt_so.
    ENDLOOP.
*    MOVE-CORRESPONDING s_badat[]  TO lt_so.
  ELSE.
    LOOP AT s_dat INTO wa_sop.
      APPEND wa_sop TO lt_so.
    ENDLOOP.
*    MOVE-CORRESPONDING s_dat[]    TO lt_so.
  ENDIF.

  LOOP AT s_vbeln INTO wa_sop.
    APPEND wa_sop TO lt_vbeln.
  ENDLOOP.
*  MOVE-CORRESPONDING s_vbeln[]  TO lt_vbeln.
  LOOP AT s_auart INTO wa_sop.
    APPEND wa_sop TO lt_auart.
  ENDLOOP.
*  MOVE-CORRESPONDING s_auart[]  TO lt_auart.
  LOOP AT s_vbeln INTO wa_sop.
    APPEND wa_sop TO lt_vbeln.
  ENDLOOP.

  IF s_vbelnf IS INITIAL.
    LOOP AT s_vbeln2 INTO wa_sop.
      APPEND wa_sop TO lt_vbelnf.
    ENDLOOP.
*    MOVE-CORRESPONDING s_vbeln2[] TO lt_vbelnf.
  ELSE.
    LOOP AT s_vbelnf INTO wa_sop.
      APPEND wa_sop TO lt_vbelnf.
    ENDLOOP.
*    MOVE-CORRESPONDING s_vbelnf[] TO lt_vbelnf.
  ENDIF.
    LOOP AT s_fkart into wa_sop.
      APPEND wa_sop to lt_fkart.
    ENDLOOP.
*  MOVE-CORRESPONDING s_fkart[]  TO lt_fkart.
    LOOP AT s_vbelnd into wa_sop.
      APPEND wa_sop to lt_vbelnd.
    ENDLOOP.
*  MOVE-CORRESPONDING s_vbelnd[] TO lt_vbelnd.
    LOOP AT s_lfart into wa_sop.
      APPEND wa_sop to lt_lfart.
    ENDLOOP.
*  MOVE-CORRESPONDING s_lfart[]  TO lt_lfart.
    LOOP AT s_ebeln into wa_sop.
      APPEND wa_sop to lt_ebeln.
    ENDLOOP.
*  MOVE-CORRESPONDING s_ebeln[]  TO lt_ebeln.
    LOOP AT s_bsart into wa_sop.
      APPEND wa_sop to lt_bsart.
    ENDLOOP.
*  MOVE-CORRESPONDING s_bsart[]  TO lt_bsart.
    LOOP AT s_banfn into wa_sop.
      APPEND wa_sop to lt_banfn.
    ENDLOOP.
*  MOVE-CORRESPONDING s_banfn[]  TO lt_banfn.
    LOOP AT s_bsartp into wa_sop.
      APPEND wa_sop to lt_bsart.
    ENDLOOP.
*  MOVE-CORRESPONDING s_bsartp[] TO lt_bsart.
    LOOP AT s_matnr into wa_sop.
      APPEND wa_sop to lt_matnr.
    ENDLOOP.
*  MOVE-CORRESPONDING s_matnr[]  TO lt_matnr.
    LOOP AT s_kunnr into wa_sop.
      APPEND wa_sop to lt_kunnr.
    ENDLOOP.
*  MOVE-CORRESPONDING s_kunnr[]  TO lt_kunnr.
*  MOVE-CORRESPONDING s_saknr[]  TO lt_saknr.
    LOOP AT s_aufnr into wa_sop.
      APPEND wa_sop to lt_aufnr.
    ENDLOOP.
*  MOVE-CORRESPONDING s_aufnr[]  TO lt_aufnr.

  IF p_mast = c_x.
    CLEAR doc_sp.
    CLEAR doc_sd.
    CLEAR p_tran.
  ELSEIF doc_sp = c_x.
    CLEAR p_mast.
    CLEAR doc_sd.
    CLEAR p_tran.
  ELSEIF  p_ordec  = c_x.
    CLEAR doc_mm.
    CLEAR doc_pr.
  ELSEIF  doc_mm = c_x OR doc_pr = c_x.
    CLEAR p_mast.
    CLEAR doc_sd.
    CLEAR doc_sd1.
  ELSEIF p_pplan = c_x.
    CLEAR p_mast.
    CLEAR doc_sd.
    CLEAR doc_sd1.
  ELSEIF p_invm = c_x.
    CLEAR p_mast.
    CLEAR doc_mm.
    CLEAR doc_sd.
    CLEAR doc_sd1.
  ELSEIF doc_tr = c_x.
    CLEAR p_mast.
    CLEAR doc_sd.
    CLEAR doc_sd1.
  ENDIF.


  ls_par-p_ordec  = p_ordec.
  ls_par-p_procp  = p_procp.
  ls_par-p_pplan  = p_pplan.
  ls_par-p_finan  = p_finan.
  ls_par-p_invm   = p_invm.
  ls_par-doc_sp   = doc_sp.
  ls_par-p_tran   = p_tran.
  ls_par-p_mast   = p_mast.
  ls_par-doc_sco  = doc_sco.
  ls_par-doc_quo  = doc_quo.
  ls_par-doc_tr   = doc_tr.
  ls_par-doc_sd1  = doc_sd1.
  ls_par-doc_del  = doc_del.
  ls_par-doc_otr  = doc_otr.
  ls_par-doc_fac  = doc_fac.
  ls_par-doc_sd   = doc_sd.
  ls_par-doc_mm   = doc_mm.
  ls_par-doc_pr   = doc_pr.
  ls_par-doc_tr   = doc_tr.
  ls_par-p_alias  = p_alias.

  REFRESH lt_opt[].
  IF r_matnr = abap_true.
    ls_par-p_objeto = zoncl_oneconnect_values=>object_material.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'MTART'.
    LOOP AT s_mtart into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_mtart[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'MATKL'.
    LOOP AT s_matkl into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_matkl[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'LGORT'.
    LOOP AT s_lgort into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_lgort[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'WERKS'.
    LOOP AT s_werks into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_werks[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

  ELSEIF r_kunnr = abap_true.
    ls_par-p_objeto = zoncl_oneconnect_values=>object_customer.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'VKORG'.
    LOOP AT s_vkorg into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_vkorg[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'VTWEG'.
    LOOP AT s_vtweg into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_vtweg[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'SPART'.
    LOOP AT s_spart into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_spart[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

  ELSEIF r_lifnr = abap_true.
    ls_par-p_objeto = zoncl_oneconnect_values=>object_vendor.
    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'LIFNR'.
    LOOP AT s_lifnr into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_lifnr[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'BUKRS'.
    LOOP AT s_bukrs into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_bukrs[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'KTOKK'.
    LOOP AT s_ktokk into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_ktokk[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.
  ENDIF.

  IF p_invm = abap_true.
    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'MBLNR'.
    LOOP AT s_mblnr into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
**    MOVE-CORRESPONDING s_mblnr[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'MJAHR'.
    LOOP AT s_mjahr into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_mjahr[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

  ELSEIF   p_pplan = c_x.
    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'GLTRP'.
    LOOP AT s_gltrp into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_gltrp[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'GSTRP'.
    LOOP AT s_gstrp into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_gstrp[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'FTRMS'.
    LOOP AT s_ftrms into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_ftrms[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'GLTRS'.
    LOOP AT s_gltrs into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_gltrs[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'GSTRS'.
    LOOP AT s_gstrs into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_gstrs[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'GSTRI'.
    LOOP AT s_gstri into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_gstri[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'GETRI'.
    LOOP AT s_getri into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_getri[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.
  ELSEIF doc_tr = abap_true.
    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'ERDATS'.
    LOOP AT s_dat into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_dat[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

    CLEAR ls_opt.
    REFRESH ls_tmp[].
    ls_opt-fieldnm = 'TKNUM'.
    LOOP AT s_tknum into wa_sop.
      APPEND wa_sop to ls_tmp.
    ENDLOOP.
*    MOVE-CORRESPONDING s_tknum[] TO ls_tmp[].
    ls_opt-options = ls_tmp[].
    APPEND ls_opt TO lt_opt.

  ENDIF.


  IF p_loge = abap_true.
    lv_error = c_e.
  ELSEIF p_loga = abap_true.
    lv_error = c_a.
  ELSEIF p_logn = abap_true.
    lv_error = c_n.
  ENDIF.

  CALL FUNCTION 'ZONFM_ONE_CONNECT_OLDV'
    EXPORTING
      i_out        = v_out
      i_query      = p_query
      i_table      = p_table
      i_parameters = ls_par
      i_log        = lv_error
      i_dest       = p_dest
      i_options    = lt_opt[]
    TABLES
      t_so         = lt_so[]
      t_vbeln      = lt_vbeln[]
      t_auart      = lt_auart[]
      t_vbelnf     = lt_vbelnf[]
      t_fkart      = lt_fkart[]
      t_vbelnd     = lt_vbelnd[]
      t_lfart      = lt_lfart[]
      t_matnr      = lt_matnr[]
      t_saknr      = lt_saknr[]
      t_kunnr      = lt_kunnr[]
      t_ebeln      = lt_ebeln[]
      t_bsart      = lt_bsart[]
      t_banfn      = lt_banfn[]
      t_aufnr      = lt_aufnr[].

ENDFORM.                    " GET_DATA

*&---------------------------------------------------------------------*
*&      Form  SELECTIONSCREEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM selectionscreen .

  LOOP AT SCREEN.


    IF screen-group1 = 'SAL' AND  p_ordec = abap_true AND ( doc_sd1 = abap_true OR doc_sd = abap_true ).
      screen-active = '1'.
    ELSEIF screen-group1 = 'SAL' AND p_tran = abap_true AND p_ordec = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'MSL' AND  p_ordec = abap_true .
      screen-active = '1'.
    ELSEIF screen-group1 = 'MSL' AND p_tran = abap_true AND p_ordec = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'SAL' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

*    IF screen-group1 = 'ALL' AND doc_sp = abap_true.
*      screen-active = '0'.
*    ELSEIF screen-group1 = 'ALL' AND doc_sp = abap_false.
*      screen-active = '1'.
*    ENDIF.
    IF screen-group1 = 'SPE' AND doc_sp = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'SPE' AND doc_sp = abap_false.
      screen-active = '0'.
    ENDIF.


    IF screen-group1 = 'MAS' AND p_mast = abap_true.
      screen-active = '1'.
      IF ( screen-name = 'R_KUNNR' AND p_ordec = abap_true )
      OR ( screen-name = 'R_LIFNR' AND p_procp = abap_true ).
        screen-active = '1'.
      ELSEIF ( screen-name = 'R_KUNNR' AND p_ordec = abap_false )
          OR ( screen-name = 'R_LIFNR' AND p_procp = abap_false ).
        screen-active = '0'.
        screen-invisible = '1'.
      ENDIF.
    ELSEIF screen-group1 = 'MAS' AND p_mast = abap_false.
      screen-active = '0'.
    ENDIF.
    IF p_mast = abap_true AND ( screen-group1 = 'SAL' OR screen-group1 = 'MSL' OR  screen-group1 = 'SPE' ).
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'MAM' AND p_mast = abap_true AND r_matnr = abap_true.
      screen-active = '1'.
    ELSEIF ( screen-group1 = 'MAM' AND p_mast = abap_false ) OR ( screen-group1 = 'MAM' AND r_matnr  = abap_false ).
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'MAK' AND p_mast = abap_true AND r_kunnr = abap_true AND p_ordec = abap_true.
      screen-active = '1'.
    ELSEIF ( screen-group1 = 'MAK' AND p_mast = abap_false ) OR ( screen-group1 = 'MAK' AND r_kunnr = abap_false ).
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'MAV' AND p_mast = abap_true AND r_lifnr = abap_true AND p_procp = abap_true.
      screen-active = '1'.
    ELSEIF ( screen-group1 = 'MAV' AND p_mast = abap_false ) OR ( screen-group1 = 'MAV' AND r_lifnr = abap_false ).
      screen-active = '0'.
    ENDIF.

*    IF screen-group1 = 'MAF' AND p_mast = abap_true AND r_saknr = abap_true.
*      screen-active = '1'.
*    ELSEIF ( screen-group1 = 'MAF' AND p_mast = abap_false ) OR ( screen-group1 = 'MAF' AND r_saknr = abap_false ).
*      screen-active = '0'.
*    ENDIF.

    IF screen-group1 = 'SAL' AND p_ordec = abap_true .
      screen-active = '1'.
    ELSEIF screen-group1 = 'SAL' AND p_tran = abap_true AND p_ordec = abap_false .
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'SAL' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'SAS' AND doc_sd = abap_true .
      screen-active = '1'.
    ELSEIF screen-group1 = 'SAS' AND doc_sd = abap_false.
      screen-active = '0'.
    ENDIF.

*
    IF screen-group1 = 'COM' AND doc_mm = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'COM' AND p_tran = abap_true AND doc_mm = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'COM' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

* Procure to pay
    IF screen-group1 = 'COM' AND p_procp = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'COM' AND p_procp = abap_false.
      screen-active = '0'.
    ENDIF.


    IF screen-group1 = 'PUR' AND doc_pr = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'PUR' AND p_tran = abap_true AND doc_pr = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'PUR' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'DEL' AND doc_del = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'DEL' AND p_tran = abap_true AND doc_del = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'DEL' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'TR' AND doc_tr = abap_true AND p_ordec = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'TR' AND p_tran = abap_true AND doc_tr = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'TR' AND doc_tr = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'DEL' AND doc_del = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'DEL' AND p_tran = abap_true AND doc_del = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'DEL' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'FAC' AND doc_fac = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'FAC' AND p_tran = abap_true AND doc_fac = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'FAC' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'MIN' AND p_invm = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'MIN' AND p_tran = abap_true AND p_invm = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'MIN' AND p_tran = abap_false.
      screen-active = '0'.
    ENDIF.

    IF ( screen-name CS 'S_DAT-LOW'  AND doc_pr = abap_true )
    OR ( screen-name CS 'S_DAT-HIGH' AND doc_pr = abap_true ).
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'PP' AND p_pplan = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'PP' AND p_pplan = abap_false.
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'PPO' AND p_pplan = abap_true.
      screen-active = '1'.
    ELSEIF screen-group1 = 'PPO' AND p_pplan = abap_false.
      screen-active = '0'.
    ENDIF.

    IF  screen-group1 = 'SAL'  AND
    ( doc_sco = abap_true OR   doc_quo  = abap_true OR  doc_del = abap_true OR    doc_otr = abap_true OR   doc_fac = abap_true  OR doc_tr = abap_true ).
      screen-active = '0'.
    ENDIF.

    IF screen-group1 = 'SAS' AND doc_sd = abap_false.
      screen-active = '0'.
    ENDIF.
    IF screen-group1 = 'DEL' AND doc_del = abap_false.
      screen-active = '0'.
    ENDIF.


    IF screen-active = '0'.
      screen-invisible = '1'.
    ENDIF.

    MODIFY SCREEN.


  ENDLOOP.
ENDFORM.                    "selectionscreen

*&---------------------------------------------------------------------*
*&      Form  GET_OBJECTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_objects CHANGING p_objeto TYPE zonta_obj_dl-cdobjcl.

  DATA:
    lt_values TYPE STANDARD TABLE OF zonta_obj_dl,
    lt_return TYPE STANDARD TABLE OF ddshretval.

  SELECT *                                              "#EC CI_NOWHERE
    FROM zonta_obj_dl
    INTO TABLE lt_values
    WHERE type = zoncl_oneconnect_values=>type_master_data. "#EC CI_ALL_FIELDS_NEEDED

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'CDOBJCL'
      value_org       = 'S'
    TABLES
      value_tab       = lt_values
      return_tab      = lt_return
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  data ls_return like LINE OF lt_return.
  READ TABLE lt_return INTO ls_return INDEX 1.
  p_objeto = ls_return-fieldval.
ENDFORM.                    "get_objects
