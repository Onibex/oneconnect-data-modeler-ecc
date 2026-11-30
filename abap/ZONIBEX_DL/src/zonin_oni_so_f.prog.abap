* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
****&---------------------------------------------------------------------*
****&  Include           ZONIN_ONI_SO_EXPORT_F01
****&---------------------------------------------------------------------*
****&---------------------------------------------------------------------*
****&      Form  CREATE_TEXT
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM create_text .
***  DATA: w_nast TYPE nast,
***        w_vbak TYPE vbak,
***        w_likp TYPE likp,
***        w_vbrk TYPE vbrk,
***        i_vbfa TYPE TABLE OF vbfa,
***        w_vbfa TYPE vbfa,
***        i_vbf2 TYPE TABLE OF vbfa,
***        w_vbf2 TYPE vbfa,
***        v_ret  TYPE sy-subrc.
***
***
***  LOOP AT i_doc INTO w_doc.
***    CLEAR: i_vbfa, i_vbf2, w_nast.
***    w_nast-parnr = w_doc-kunnr.
***    w_nast-kappl  =  'V1'.
***    w_nast-objky  =  w_doc-document.
***    w_nast-kschl  =  'ZOEC'.
***    w_nast-spras  =  'E'.
***    w_nast-parvw  =  'AG'.
***    w_nast-erdat  =  sy-datum.
***    w_nast-eruhr  =  sy-uzeit.
***    w_nast-nacha  = 'A'.
***    w_nast-anzal  = '0'.
***    w_nast-vsztp  = '4'.
***    w_nast-manue  = 'X'.
***    w_nast-vstat  = '1'.
***
***    CALL FUNCTION 'WFMC_MESSAGE_SINGLE'
***      EXPORTING
***        pi_nast  = w_nast
***      IMPORTING
***        pe_rcode = v_ret.
***
***    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
***      EXPORTING
***        wait = 'X'.
***
***    CLEAR i_vbfa.
***    SELECT *
***      INTO TABLE i_vbfa
***      FROM vbfa
***      WHERE vbelv = w_doc-document
***        AND ( vbtyp_v = 'C' OR vbtyp_v = 'I' )
***        AND vbtyp_n = 'J'.
***    IF sy-subrc = 0.
***      SORT i_vbfa BY vbeln.
***      DELETE ADJACENT DUPLICATES FROM i_vbfa COMPARING vbeln.
***      LOOP AT i_vbfa INTO w_vbfa.
***        SELECT SINGLE *
***          INTO w_likp
***          FROM likp
***          WHERE vbeln = w_vbfa-vbeln.
***        IF sy-subrc = 0 AND w_likp-wadat_ist NE '00000000'.
***          w_nast-parnr = w_doc-kunnr.
***          w_nast-kappl  =  'V2'.
***          w_nast-objky  =  w_vbfa-vbeln.
***          w_nast-kschl  =  'ZDEC'.
***          w_nast-spras  =  'E'.
***          w_nast-parvw  =  'AG'.
***          w_nast-erdat  =  sy-datum.
***          w_nast-eruhr  =  sy-uzeit.
***          w_nast-nacha  = 'A'.
***          w_nast-anzal  = '0'.
***          w_nast-vsztp  = '4'.
***          w_nast-manue  = 'X'.
***          w_nast-vstat  = '1'.
***          CALL FUNCTION 'WFMC_MESSAGE_SINGLE'
***            EXPORTING
***              pi_nast  = w_nast
***            IMPORTING
***              pe_rcode = v_ret.
***
***          CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
***            EXPORTING
***              wait = 'X'.
***          CLEAR i_vbf2.
***          SELECT *
***            INTO TABLE i_vbf2
***            FROM vbfa
***            WHERE vbelv = w_vbfa-vbeln
***              AND vbtyp_v = 'J'
***              AND vbtyp_n = 'M'.
***          IF sy-subrc = 0.
***            SORT i_vbf2 BY vbeln.
***            DELETE ADJACENT DUPLICATES FROM i_vbf2 COMPARING vbeln.
***            LOOP AT i_vbf2 INTO w_vbf2.
***              SELECT SINGLE *
***                INTO w_vbrk
***                FROM vbrk
***                WHERE vbeln = w_vbf2-vbeln.
***              IF sy-subrc = 0 AND w_vbrk-fksto IS INITIAL.
***                w_nast-parnr = w_doc-kunnr.
***                w_nast-kappl  =  'V3'.
***                w_nast-objky  =  w_vbf2-vbeln.
***                w_nast-kschl  =  'ZIEC'.
***                w_nast-spras  =  'E'.
***                w_nast-parvw  =  'RE'.
***                w_nast-erdat  =  sy-datum.
***                w_nast-eruhr  =  sy-uzeit.
***                w_nast-nacha  = 'A'.
***                w_nast-anzal  = '0'.
***                w_nast-vsztp  = '4'.
***                w_nast-manue  = 'X'.
***                w_nast-vstat  = '1'.
***                CALL FUNCTION 'WFMC_MESSAGE_SINGLE'
***                  EXPORTING
***                    pi_nast  = w_nast
***                  IMPORTING
***                    pe_rcode = v_ret.
***
***                CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
***                  EXPORTING
***                    wait = 'X'.
***              ENDIF.
***            ENDLOOP.
***          ENDIF.
***        ENDIF.
***      ENDLOOP.
***    ENDIF.
***  ENDLOOP.
***
***ENDFORM.                    " CREATE_TEXT
****&---------------------------------------------------------------------*
****&      Form  GET_DATA
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_data_file.
***
***  DATA: li_intern TYPE TABLE OF alsmex_tabline,
***        lw_intern TYPE alsmex_tabline.
***
***  IF f_name IS NOT INITIAL.
***
***    CALL FUNCTION 'ZALSM_EXCEL_TO_INTERNAL_TABLE'
***      EXPORTING
***        filename                = f_name
***        i_begin_col             = 1
***        i_begin_row             = 1
***        i_end_col               = 3
***        i_end_row               = 65000
***      TABLES
***        intern                  = it_intern
***      EXCEPTIONS
***        inconsistent_parameters = 1
***        upload_ole              = 2
***        OTHERS                  = 3.
***    IF sy-subrc <> 0.
***      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
***              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
***    ENDIF.
***
***    LOOP AT it_intern INTO wa_intern.
***      CASE wa_intern-col.
***        WHEN 1.
***          CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
***            EXPORTING
***              input  = wa_intern-value
***            IMPORTING
***              output = w_input-document.
***      ENDCASE.
***      AT END OF row.
***        APPEND w_input TO i_input.
***        CLEAR w_input.
***      ENDAT.
***    ENDLOOP.
***  ENDIF.
***ENDFORM.                    " GET_DATA
****&---------------------------------------------------------------------*
****&      Form  GET_DATA
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_data .
***
***  DATA:lt_so TYPE  zon_trsdsselopt,
***       ls_so TYPE rsdsselopt.
****S_DAT[]
***
***
***  MOVE-CORRESPONDING s_dat[] TO lt_so  .
***  IF doc_sd  EQ abap_true.
***    DELETE  gt_data_lake WHERE mestyp NE c_kschl_p AND mestyp NE c_kschl_f AND mestyp NE c_kschl_d.
***    SORT gt_data_lake BY cdobjcl mestyp.
***    DELETE ADJACENT DUPLICATES FROM gt_data_lake COMPARING cdobjcl mestyp.
***
***    LOOP AT gt_data_lake INTO gs_data_lake.
***      gv_objeto = gs_data_lake-cdobjcl.
***      gv_mestyp = gs_data_lake-mestyp.
***
***      CALL METHOD gr_dl->get_metadata_idoc
***        EXPORTING
***          i_objeto = gv_objeto
***          i_kschl  = gv_mestyp
***          i_so     = lt_so
***        RECEIVING
***          r_json   = gv_json.
***      IF gv_json IS NOT INITIAL.
****        WAIT UP TO 5 SECONDS.
***        PERFORM send_json .
***      ENDIF.
***    ENDLOOP.
***  ENDIF.
***
***ENDFORM.                    " GET_DATA
****&---------------------------------------------------------------------*
****&      Form  INITIALIZATION
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM initialization .
****C_KSCHL_P
**** gv_OBJETO
***  REFRESH :gt_data_lake.
***  CLEAR:gs_data_lake.
***
***  SELECT *
***    FROM zonta_data_lake
***    INTO TABLE gt_data_lake.
***
***  IF sy-subrc EQ 0.
***    IF doc_sd  EQ abap_true.
***      DELETE  gt_data_lake WHERE mestyp NE c_kschl_p AND mestyp NE c_kschl_f AND mestyp NE c_kschl_d.
***      IF gt_data_lake IS NOT INITIAL.
***        READ TABLE gt_data_lake  INTO gs_data_lake INDEX 1.
***        IF sy-subrc EQ 0.
***          gv_objeto = gs_data_lake-cdobjcl.
***          gv_mestyp = gs_data_lake-mestyp.
***        ENDIF.
***      ENDIF.
****      PARAMETERS: doc_sd RADIOBUTTON GROUP rad  USER-COMMAND frad1 DEFAULT 'X',
****            doc_mm RADIOBUTTON GROUP rad,
****            doc_fi RADIOBUTTON GROUP rad.
***    ENDIF.
***  ENDIF.
***ENDFORM.
****&---------------------------------------------------------------------*
****&      Form  SELECTIONSCREEN
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM selectionscreen .
***
***
***ENDFORM.
****&---------------------------------------------------------------------*
****&      Form  SEND_JSON
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM send_json .
***  CLEAR:lv_string.
***
***
***  SELECT SINGLE  low
***      FROM tvarvc
***      INTO lv_string
***      WHERE name EQ c_url_kafka.
***  IF sy-subrc EQ 0.
***    cl_http_client=>create_by_url(
***  EXPORTING
***  url = lv_string
***  IMPORTING
***  client = lo_http_client
***  EXCEPTIONS
***  argument_not_found = 1
***  plugin_not_active = 2
***  internal_error = 3
***  OTHERS = 4 ).
***
***    DATA lv_payload_x TYPE xstring.
***    CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
***      EXPORTING
***        text   = gv_json
***      IMPORTING
***        buffer = lv_payload_x.
***
***    DATA(lv_size) = xstrlen( lv_payload_x ).
***    WRITE: / 'Size' , lv_size.
***
***    lo_http_client->request->set_method( 'POST' ).
***
***
***    lo_http_client->request->set_content_type( 'application/json' ).
***
***
***    lo_http_client->request->set_data( lv_payload_x ).
***
****COMMIT WORK .
****WAIT UP TO 5 SECONDS.
**** Sending the request
***
***    lo_http_client->send(
***    EXCEPTIONS
***    http_communication_failure = 1
***    http_invalid_state = 2 ).
***
**** Receiving the response
***
***    lo_http_client->receive(
***    EXCEPTIONS
***    http_communication_failure = 1
***    http_invalid_state = 2
***    http_processing_failed = 3 ).
***    COMMIT WORK .
***
**** Check the response. Hopefully you get back a JSON response.
***
***    lv_response = lo_http_client->response->get_cdata( ).
***    CALL METHOD lo_http_client->close.
****  IF lv_response CS 'successfully'.
***    WRITE :lv_response .
***  ENDIF.
****COMMIT WORK .
***
****ENDIF.
***
***ENDFORM.
