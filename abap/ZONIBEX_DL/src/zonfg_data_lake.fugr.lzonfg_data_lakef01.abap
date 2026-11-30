* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
****----------------------------------------------------------------------*
******INCLUDE LZONFG_DATA_LAKEF01.
****----------------------------------------------------------------------*
****&---------------------------------------------------------------------*
****&      Form  GET_DATA_OLD
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_data_old  TABLES t_so
***                   USING i_objeto i_documento  i_kschl i_date_i i_date_f .
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        ls_element    TYPE  string,
***        lv_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lr_itab_en    TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lv_tab_en     TYPE dd02l-tabname,
***        lv_lines      TYPE sy-tabix,
***        lv_tabix      TYPE sy-tabix,
***        lt_entries    TYPE TABLE OF string,
***        lv_where      TYPE c LENGTH 50,
***        lt_datas      TYPE  TABLE OF zonst_data,
****        ls_datas      TYPE  zonst_datam,
***        ls_datas      TYPE  zonst_data,
***        json_doc      TYPE REF TO zoncl_json_document.
****        lv_knumv      TYPE knumv.
****  CREATE OBJECT zoncl_json_documen.
***  FIELD-SYMBOLS:
***    <campo>     TYPE any,
***    <lt_tab>    TYPE table,
***    <ls_tab>    TYPE any,
***    <lt_tab_en> TYPE table,
***    <ls_line>   TYPE any,
***    <lv_fldval> TYPE any.
***  lv_tab = gs_data_lake-tabname.
***  CREATE DATA lr_itab TYPE STANDARD TABLE OF (lv_tab)
***                       WITH NON-UNIQUE DEFAULT KEY.
***
***  ASSIGN lr_itab->* TO <lt_tab>.
***
***  REFRESH :lt_rfc_db_fld,lt_data.
***
***  CLEAR:lv_lines ,lv_tabix,ls_data,lv_where.
***
***  lt_rfc_db_fld[]  =  gs_metadata-metadata[]  .
***
***  DESCRIBE TABLE lt_rfc_db_fld LINES lv_lines.
***
***
***
***  CASE i_kschl.
***    WHEN c_kschl_p." if they are orders
****- if they are the conditions of
***      IF gs_metadata-table EQ lv_tab AND
***         i_documento  IS NOT INITIAL AND
***         gv_knumv IS INITIAL.
****    CONCATENATE: 'VBELN EQ'  i_documento INTO lv_where SEPARATED BY space.
****    LV_WHERE = 'VBELN EQ 0060000029'.
***        REFRESH :<lt_tab>.
***        SELECT *
***          FROM (lv_tab)
***          INTO TABLE <lt_tab>
****      WHERE (lv_where).
***            WHERE vbeln  EQ i_documento .
****- get the document condition number
***        IF lv_tab EQ c_tvbak .
***          READ TABLE <lt_tab>  ASSIGNING <ls_tab> INDEX 1.
***          IF sy-subrc EQ 0.
***            UNASSIGN <lv_fldval>.
***            ASSIGN COMPONENT c_knumv OF STRUCTURE <ls_tab> TO <lv_fldval>.
***            IF <lv_fldval> IS ASSIGNED.
***              gv_knumv = <lv_fldval>.
***            ELSE.
***              CLEAR:gv_knumv.
***            ENDIF.
***          ENDIF.
***        ENDIF.
***      ELSE." t_so[] IS NOT INITIAL.
***        IF  t_so[] IS NOT INITIAL.
***          IF gs_metadata-table EQ c_tvbak .
***            SELECT * FROM (lv_tab)
***                INTO TABLE <lt_tab>
***                WHERE erdat IN  t_so.
***            IF sy-subrc EQ 0.
***              gt_vbak = <lt_tab>.
***            ENDIF.
***          ELSEIF gs_metadata-table EQ c_tvbap.
***            REFRESH :<lt_tab>.
***
***            SELECT *
***             FROM (lv_tab)
***            INTO TABLE <lt_tab>
***            FOR ALL ENTRIES IN gt_vbak
***            WHERE vbeln EQ gt_vbak-vbeln.
***          ELSEIF gs_metadata-table EQ c_tkonv.
****            CLEAR:lv_tab_en.
****            lv_tab_en = c_tvbak.
****            CREATE DATA lr_itab_en TYPE STANDARD TABLE OF (lv_tab_en)
****                     WITH NON-UNIQUE DEFAULT KEY.
****
****            ASSIGN lr_itab_en->* TO <lt_tab_en>.
****
***
***            REFRESH :<lt_tab>.
***
***            SELECT *
***             FROM (lv_tab)
***            INTO TABLE <lt_tab>
***            FOR ALL ENTRIES IN gt_vbak
***            WHERE knumv EQ gt_vbak-knumv.
***          ENDIF.
***        ENDIF.
***      ENDIF.
***      IF gv_knumv IS NOT INITIAL AND
***         lv_tab EQ c_tkonv .
***        SELECT * FROM (lv_tab)
***              INTO TABLE <lt_tab>
***              WHERE knumv  EQ gv_knumv .
***        IF sy-subrc NE 0.
***          CLEAR:gs_metadata-metadata.
***        ENDIF.
***        CLEAR:gv_knumv.
***      ENDIF.
***    WHEN OTHERS.
***
***  ENDCASE.
***
***
***
***  json_doc = zoncl_json_document=>create_with_data( <lt_tab> ).
***  ls_datas-data   = json_doc->get_json( ).
***  APPEND ls_datas-data TO gs_metadata-data[].
***  IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***    APPEND gs_metadata TO gt_metadata.
***    CLEAR:gs_metadata.
***  ENDIF.
***
***
***ENDFORM.                    "get_data_old
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_OLD
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_old  TABLES t_so
***                       USING i_objeto
***                             i_documento
***                             i_kschl
***                             i_date_i
***                             i_date_f
***                             i_out TYPE c.
***  DATA: lv_tabname TYPE dd02l-tabname.
***  REFRESH :gt_data_lake,gt_metadata.
***  CLEAR:gv_knumv ,gv_lines,gv_tabix,lv_tabname.
***
***  IF i_kschl IS INITIAL.
***    SELECT *
***      FROM zonta_data_lake
***      INTO TABLE gt_data_lake
***      WHERE cdobjcl EQ i_objeto.
***  ELSE.
***    SELECT *
***      FROM zonta_data_lake
***      INTO TABLE gt_data_lake
***      WHERE cdobjcl EQ i_objeto AND
***            mestyp EQ i_kschl.
***  ENDIF.
***  IF gt_data_lake IS NOT INITIAL.
***    SORT gt_data_lake DESCENDING.
***    DESCRIBE TABLE gt_data_lake LINES gv_lines.
***    IF gv_lines IS NOT INITIAL.
***      DO  gv_lines TIMES.
***        gv_tabix = gv_tabix + 1.
***        CASE i_kschl.
***          WHEN c_kschl_p." if they are orders
***            IF gv_tabix EQ 1.
***              lv_tabname = c_tvbak.
***            ELSEIF  gv_tabix EQ 2.
***              lv_tabname = c_tkonv.
***            ELSEIF  gv_tabix EQ 3.
***              lv_tabname = c_tvbap.
***            ENDIF.
***            READ TABLE gt_data_lake INTO gs_data_lake WITH  KEY tabname =  lv_tabname.
***            IF sy-subrc EQ 0.
***              PERFORM rfc_read_table USING i_out .
***              IF gs_metadata-metadata IS NOT INITIAL.
***                PERFORM get_data TABLES t_so
***                                 USING i_objeto i_documento i_kschl i_date_i i_date_f .
***              ENDIF.
***            ENDIF.
***          WHEN OTHERS.
***        ENDCASE.
***      ENDDO.
***    ENDIF.
***  ENDIF.
***ENDFORM.                    "get_metadata_old
****&---------------------------------------------------------------------*
****&      Form  RFC_READ_TABLE
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM rfc_read_table USING i_out .
***  CONSTANTS: c_comilla TYPE c VALUE '"',
***             c_sign1   TYPE c VALUE '¿',
***             c_sign2   TYPE c VALUE '?'.
***
***  DATA :lt_options   TYPE TABLE OF   zonst_rfc_db_fld,
***        lt_fields    TYPE TABLE OF  zonst_rfc_db_fld,
***        ls_fields    TYPE  zonst_rfc_db_fld,
***        lt_data      TYPE TABLE OF  tab512,
***        ls_data      TYPE  tab512,
***        lt_dfies_tab TYPE TABLE OF   dfies,
***        ls_dfies_tab TYPE  dfies,
***        lt_fieldsn   TYPE STANDARD TABLE OF dbfield,
***        ls_fieldsn   TYPE dbfield.
***
***  DATA: p_alias TYPE boolean.
***  p_alias = abap_false.
***
***  REFRESH : lt_options,lt_fields, lt_data, lt_fieldsn.
***  CLEAR:ls_data,gs_metadata, ls_fieldsn.
***
***  SORT gt_metadata_all BY table.
***  DATA ls_metadata_all LIKE LINE OF gt_metadata_all.
***  READ TABLE gt_metadata_all INTO ls_metadata_all WITH KEY table = gs_data_lake-tabname.
***  IF sy-subrc NE 0.
***    CALL FUNCTION 'DDIF_FIELDINFO_GET'
***      EXPORTING
***        tabname        = gs_data_lake-tabname
***        langu          = sy-langu
***      TABLES
***        dfies_tab      = lt_dfies_tab
***      EXCEPTIONS
***        not_found      = 1
***        internal_error = 2
***        OTHERS         = 3.
***    IF sy-subrc <> 0.
***    ELSE.
***      SORT lt_fieldsn BY name.
***      LOOP AT  lt_dfies_tab INTO ls_dfies_tab .
***        MOVE-CORRESPONDING ls_dfies_tab  TO ls_fields.
***        ls_fields-length =  ls_dfies_tab-leng.
*****change for mapping the data type to string or SAP type
***        IF i_out IS INITIAL.
***          i_out = 'S'.
***        ENDIF.
****string type
***        IF i_out = 'S'.
***          ls_fields-type =  ls_dfies_tab-datatype.
****SAP type
***        ELSE.
***          ls_fields-type =  ls_dfies_tab-inttype.
****          ENDIF.
****        ENDIF.
***        ENDIF.
***        REPLACE ALL OCCURRENCES OF c_comilla IN ls_fields-fieldtext WITH space.
***        REPLACE ALL OCCURRENCES OF c_sign1  IN ls_fields-fieldtext WITH space.
***        REPLACE ALL OCCURRENCES OF c_sign2  IN ls_fields-fieldtext WITH space.
***
***        APPEND ls_fields TO lt_fields.
***        CLEAR:ls_fields .
***      ENDLOOP.
***    ENDIF.
***
***    IF p_alias = abap_true.
***      gs_metadata-table = gs_data_lake-tabname.
***      gs_metadata-metadata =  lt_fields.
***      APPEND gs_metadata TO gt_metadata_all.
***    ELSE.
***      gs_metadata-table = gs_data_lake-tabname.
***      gs_metadata-metadata =  lt_fields.
***      APPEND gs_metadata TO gt_metadata_all.
***
***    ENDIF.
***  ELSE.
***    gs_metadata-table = gs_data_lake-tabname.
***    gs_metadata-metadata =  ls_metadata_all-metadata.
***  ENDIF.
***
***ENDFORM.                    "rfc_read_table
****&---------------------------------------------------------------------*
****&      Form  MESSAGE_PREPARE
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****      -->P_LS_SEG_STATUS  text
****      -->P_C_MSG_ID  text
****      <--P_LS_SEG_TYPE  text
****----------------------------------------------------------------------*
***FORM message_prepare  USING    ls_seg_status
***                               c_msg_id
***                      CHANGING ls_seg_type.
***  DATA: vl_msgnr TYPE t100-msgnr,
***        vl_arbgb TYPE t100-arbgb.
***
***  CLEAR:vl_msgnr,vl_arbgb.
***  vl_arbgb = c_msg_id.
***  vl_msgnr = c_msg_id.
***  CALL FUNCTION 'MESSAGE_PREPARE'
***    EXPORTING
***      language               = sy-langu
***      msg_id                 = c_msg_id
***      msg_no                 = vl_msgnr
****     MSG_VAR1               = ' '
****     MSG_VAR2               = ' '
****     MSG_VAR3               = ' '
****     MSG_VAR4               = ' '
***    IMPORTING
****     msg_text               = vl_MSG_TEXT
***      msg_text               = ls_seg_type
***    EXCEPTIONS
***      function_not_completed = 1
***      message_not_found      = 2
***      OTHERS                 = 3.
***  IF sy-subrc <> 0.
**** Implement suitable error handling here
***  ELSE.
****      ls_seg_type = vl_MSG_TEXT .
***  ENDIF.
***
***
***ENDFORM.                    "message_prepare
****&---------------------------------------------------------------------*
****&      Form  SEND_JSON
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****      -->P_LV_JSON  text
****      <--P_LV_RESPONSE  text
****----------------------------------------------------------------------*
***FORM send_json  USING    lv_json
***                         lv_payload_x
***                CHANGING lv_response.
***
***  CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
***    EXPORTING
***      text   = lv_json
***    IMPORTING
***      buffer = lv_payload_x.
***
***  lo_http_client->request->set_method( 'POST' ).
***  lo_http_client->request->set_content_type( 'application/json' ).
***  lo_http_client->request->set_data( lv_payload_x ).
****----- Sending the request
***
***  lo_http_client->send( EXCEPTIONS http_communication_failure = 1
***                                   http_invalid_state         = 2 ).
***
****----- Receiving the response
***
***  lo_http_client->receive( EXCEPTIONS http_communication_failure = 1
***                                      http_invalid_state         = 2
***                                      http_processing_failed     = 3 ).
***
****-----  Check the response. Hopefully you get back a JSON response.
***  lv_response = lo_http_client->response->get_cdata( ).
***
****      WRITE :lv_response .
***
***ENDFORM.                    "send_json
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_MASTER
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****      -->P_T_SO  text
****      <--P_R_JSON  text
****----------------------------------------------------------------------*
***FORM get_metadata_master TABLES  t_objeto USING i_out.
***
***
***  REFRESH :gt_data_lake,gt_metadata..
***
***  SELECT *
***    FROM zonta_data_lake
***    INTO TABLE gt_data_lake
***    WHERE cdobjcl IN t_objeto .
***
***  IF gt_data_lake IS NOT INITIAL.
***    SORT gt_data_lake DESCENDING.
***    LOOP AT gt_data_lake INTO gs_data_lake.
***      PERFORM rfc_read_table USING i_out.
***      IF gs_metadata-metadata IS NOT INITIAL.
***        PERFORM get_data_master  .
***
***      ENDIF.
***    ENDLOOP.
***  ENDIF.
***ENDFORM.                    "get_metadata_master
****&---------------------------------------------------------------------*
****&      Form  GET_DATA_MASTER
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_data_master .
***  DATA:lv_tab   TYPE dd02l-tabname,
***       lr_itab  TYPE REF TO data,
***       ls_datas TYPE  zonst_data,
***       json_doc TYPE REF TO zoncl_json_document.
***
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table.
***  CLEAR:lv_tab.
***
***  lv_tab = gs_data_lake-tabname.
***  CREATE DATA lr_itab TYPE STANDARD TABLE OF (lv_tab)
***                       WITH NON-UNIQUE DEFAULT KEY.
***
***  ASSIGN lr_itab->* TO <lt_tab>.
***
***  REFRESH :<lt_tab>.
***
***  SELECT * FROM (lv_tab)
***                  INTO TABLE <lt_tab>.
***  IF sy-subrc EQ 0.
***    json_doc         = zoncl_json_document=>create_with_data( <lt_tab> ).
***    ls_datas-data   = json_doc->get_json( ).
***    APPEND ls_datas-data TO gs_metadata-data[].
***    IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***      APPEND gs_metadata TO gt_metadata.
***      CLEAR:gs_metadata.
***    ENDIF.
***  ENDIF.
***ENDFORM.                    "get_data_master
****&---------------------------------------------------------------------*
****&      Form  GET_JSON
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****      <--P_R_JSON  text
****----------------------------------------------------------------------*
***FORM get_json  CHANGING r_json.
***  DATA:i_metadata_aux TYPE zontt_metadata,
***       json_doc       TYPE REF TO zoncl_json_document,
***       v_json         TYPE string,
***       vl_str1        TYPE string,
***       vl_str2        TYPE string,
***       vl_str3        TYPE string,
***       vl_str4        TYPE string,
***       vl_tabix       TYPE sy-tabix,
***       vl_lines       TYPE sy-tabix,
***       ls_metadata    TYPE  zonst_metadata.
***
***  REFRESH :i_metadata_aux.
***  i_metadata_aux = gt_metadata.
***
***  CLEAR:ls_metadata.
***
***  LOOP AT gt_metadata INTO ls_metadata.
***    CLEAR:ls_metadata-data.
***    MODIFY gt_metadata FROM ls_metadata INDEX sy-tabix TRANSPORTING data.
***  ENDLOOP.
***
***  json_doc = zoncl_json_document=>create_with_data( gt_metadata ).
***  v_json   = json_doc->get_json( ).
***
***  REPLACE ALL OCCURRENCES OF '\' IN v_json WITH space.
***
***  REPLACE  '"[' IN v_json WITH space.
***  REPLACE  ']"' IN v_json WITH space.
***
***  CLEAR:vl_str1, vl_str2,  vl_str3,vl_tabix,vl_lines.
***  DESCRIBE TABLE i_metadata_aux LINES vl_lines.
***
***  DO  vl_lines TIMES.
***    CLEAR:vl_str1, vl_str2.
***    vl_tabix = vl_tabix + 1.
***    IF vl_tabix EQ 1.
***      SPLIT v_json AT ',"" : []' INTO: vl_str1 vl_str2.
***    ELSE.
***      SPLIT vl_str4 AT ',"" : []' INTO: vl_str1 vl_str2.
***    ENDIF.
***
***    CLEAR:ls_metadata,vl_str3,vl_str4.
***    READ TABLE  i_metadata_aux INTO ls_metadata INDEX vl_tabix.
***    IF sy-subrc EQ 0.
***      CLEAR:vl_str3.
***      READ TABLE ls_metadata-data INTO vl_str3 INDEX 1.
***      IF sy-subrc EQ 0.
***        REPLACE   '{ "itab"' IN  vl_str3 WITH space.
***        REPLACE   '}] }' IN  vl_str3 WITH '}]'.
***        CONCATENATE :vl_str1 ', "data"' vl_str3  vl_str2 INTO vl_str4.
***      ENDIF.
***    ENDIF.
***  ENDDO.
***  TRANSLATE vl_str4 TO LOWER CASE.
***
***  r_json = vl_str4 .
***
***
***ENDFORM.                    "get_json
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata  TABLES t_so
***                   USING i_objeto i_documento i_kschl i_date_i i_date_f .
***  DATA: lv_tabname TYPE dd02l-tabname.
***  DATA i_out TYPE c.
***  REFRESH :gt_data_lake,gt_metadata.
***  CLEAR:gv_knumv ,gv_lines,gv_tabix,lv_tabname.
***
***  IF i_kschl IS INITIAL.
***    SELECT *
***      FROM zonta_data_lake
***      INTO TABLE gt_data_lake
***      WHERE cdobjcl EQ i_objeto.
***  ELSE.
***    SELECT *
***      FROM zonta_data_lake
***      INTO TABLE gt_data_lake
***      WHERE cdobjcl EQ i_objeto AND
***            mestyp EQ i_kschl.
***  ENDIF.
***
***  SORT gt_data_lake BY priority fldname.
***  LOOP AT gt_data_lake INTO gs_data_lake.
***    PERFORM rfc_read_table USING i_out.
***    IF gs_metadata-metadata IS NOT INITIAL.
***      PERFORM get_data TABLES t_so
***                       USING i_objeto i_documento i_kschl i_date_i i_date_f .
***      IF gv_error_no_data = abap_true.
***        CLEAR gs_metadata.
***        EXIT.
***      ENDIF.
***    ENDIF.
***  ENDLOOP.
***
***ENDFORM.                    "get_metadata
***
****&---------------------------------------------------------------------*
****&      Form  GET_DATA
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_data  TABLES t_so TYPE zon_trsdsselopt
***               USING i_objeto i_documento  i_kschl i_date_i i_date_f .
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        ls_datas      TYPE  zonst_data,
***        json_doc      TYPE REF TO zoncl_json_document,
***        ls_so         TYPE rsdsselopt.
***
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  lv_tab = gs_data_lake-tabname.
***  CREATE DATA lr_itab TYPE STANDARD TABLE OF (lv_tab)
***                       WITH NON-UNIQUE DEFAULT KEY.
***
***  ASSIGN lr_itab->* TO <lt_tab>.
***  REFRESH :lt_rfc_db_fld,lt_data.
***  CLEAR: ls_data.
***  DATA w_meta TYPE zonst_rfc_db_fld.
***  DATA w_data TYPE rfc_db_fld.
***  LOOP AT gs_metadata-metadata INTO w_meta.
***    MOVE-CORRESPONDING w_meta TO w_data.
***    APPEND w_data TO lt_rfc_db_fld.
***  ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***
***  CASE i_kschl.
***    WHEN c_kschl_p.  "Sales order
***********************************+ SALES
***      CASE gs_data_lake-priority.
***        WHEN c_main.
***          IF t_so[] IS INITIAL.
***            PERFORM get_select_clause TABLES lt_where USING gs_data_lake-tabname gs_data_lake-fldname i_documento ' ' .
***          ELSE.
***            READ TABLE t_so INTO ls_so INDEX 1.
***            PERFORM get_select_clause TABLES lt_where USING gs_data_lake-tabname 'ERDAT' ls_so-low ls_so-high .
***          ENDIF.
***          REFRESH :<lt_tab>.
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  WHERE (lt_where).
***          gt_vbak = <lt_tab>.
***          IF lines( gt_vbak ) = 0.
***            gv_error_no_data = abap_true.
***          ENDIF.
***        WHEN c_secondary.
***          REFRESH :<lt_tab>.
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln.
***          IF gs_data_lake-tabname = 'VBPA'.
***            gt_vbpa = <lt_tab>.
***          ENDIF.
***        WHEN c_pricing.
***          REFRESH :<lt_tab>.
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_vbak WHERE knumv = gt_vbak-knumv.
***        WHEN c_customer.
***          REFRESH :<lt_tab>.
***          IF lines( gt_vbpa ) > 0.
***            SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_vbpa WHERE kunnr = gt_vbpa-kunnr.
***            gt_kna1 = <lt_tab>.
***          ENDIF.
***        WHEN c_address.
***          REFRESH :<lt_tab>.
***          IF lines( gt_kna1 ) > 0.
***            SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_kna1 WHERE addrnumber = gt_kna1-adrnr.
***          ENDIF.
***        WHEN c_flow.
***          REFRESH :<lt_tab>.
***          IF lines( gt_vbak ) > 0.
***            SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_vbak WHERE vbelv = gt_vbak-vbeln.
***          ENDIF.
***      ENDCASE.
***********************************+ SALES
***
***********************************+ DELIVERY
***    WHEN c_kschl_d.  "Outbound delivery
***      CASE gs_data_lake-priority.
***        WHEN c_main.
***          IF t_so[] IS INITIAL.
***            PERFORM get_select_clause TABLES lt_where USING gs_data_lake-tabname gs_data_lake-fldname i_documento ' ' .
***          ELSE.
***            READ TABLE t_so INTO ls_so INDEX 1.
***            PERFORM get_select_clause TABLES lt_where USING gs_data_lake-tabname 'ERDAT' ls_so-low ls_so-high .
***          ENDIF.
***          REFRESH :<lt_tab>.
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  WHERE (lt_where).
***          gt_likp = <lt_tab>.
***          IF lines( gt_likp ) = 0.
***            gv_error_no_data = abap_true.
***          ENDIF.
***        WHEN c_secondary.
***          REFRESH :<lt_tab>.
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_likp WHERE vbeln = gt_likp-vbeln.
***      ENDCASE.
***********************************+ DELIVERY
***
***********************************+ INVOICE
***
***    WHEN c_kschl_f.  "Invoice
***      CASE gs_data_lake-priority.
***        WHEN c_main.
***          IF t_so[] IS INITIAL.
***            PERFORM get_select_clause TABLES lt_where USING gs_data_lake-tabname gs_data_lake-fldname i_documento ' ' .
***          ELSE.
***            READ TABLE t_so INTO ls_so INDEX 1.
***            PERFORM get_select_clause TABLES lt_where USING gs_data_lake-tabname 'ERDAT' ls_so-low ls_so-high .
***          ENDIF.
***          REFRESH :<lt_tab>.
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  WHERE (lt_where).
***          gt_vbrk = <lt_tab>.
***          IF lines( gt_vbrk ) = 0.
***            gv_error_no_data = abap_true.
***          ENDIF.
***        WHEN c_secondary.
***          REFRESH :<lt_tab>.
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln.
***      ENDCASE.
***********************************+ INVOICE
***
***    WHEN OTHERS.
***
***
***  ENDCASE.
***
***  IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***    json_doc = zoncl_json_document=>create_with_data( <lt_tab> ).
***    ls_datas-data   = json_doc->get_json( ).
***    APPEND ls_datas-data TO gs_metadata-data[].
***    IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***      APPEND gs_metadata TO gt_metadata.
***      CLEAR:gs_metadata.
***    ENDIF.
***  ENDIF.
***
***ENDFORM.                    "get_data
***
****&---------------------------------------------------------------------*
****&      Form  GET_SELECT_CLAUSE
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****      -->P_GS_METADATA_TABLE  text
****      -->P_GS_METADATA_FLDNAME  text
****      -->P_I_DOCUMENTO  text
****      <--P_LT_CLAUSE  text
****----------------------------------------------------------------------*
***FORM get_select_clause  TABLES   p_lt_clause
***                        USING    p_table
***                                 p_field
***                                 p_low
***                                 p_high.
***
***
***  DATA : BEGIN OF lt_condtab OCCURS 0.
***          INCLUDE STRUCTURE hrcond.
***  DATA : END   OF lt_condtab.
***
***
***  lt_condtab-field = p_field.
***  IF p_high IS INITIAL.
***    lt_condtab-opera = 'EQ'.
***  ELSE.
***    lt_condtab-opera = 'BT'.
***  ENDIF.
***  lt_condtab-low  = p_low.
***  lt_condtab-high = p_high.
***  APPEND  lt_condtab.
***  CLEAR  lt_condtab.
***
***  CALL FUNCTION 'RH_DYNAMIC_WHERE_BUILD'
***    EXPORTING
***      dbtable         = space " can be empty
***    TABLES
***      condtab         = lt_condtab
***      where_clause    = p_lt_clause
***    EXCEPTIONS
***      empty_condtab   = 01
***      no_db_field     = 02
***      unknown_db      = 03
***      wrong_condition = 04.
***ENDFORM.                    "get_select_clause
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SPL
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_spl  TABLES t_so
***                       USING i_obj i_documento i_kschl i_date_i i_date_f .
***
***  DATA: lv_tabname TYPE dd02l-tabname.
***  REFRESH :gt_data_lake,gt_metadata.
***  CLEAR:gv_knumv ,gv_lines,gv_tabix,lv_tabname.
***
***  gs_data_lake = i_obj.
***  DATA i_out TYPE c.
***  PERFORM rfc_read_table USING i_out.
***  IF gs_metadata-metadata IS NOT INITIAL.
***    PERFORM get_data TABLES t_so
***                     USING gs_data_lake-cdobjcl i_documento gs_data_lake-mestyp i_date_i i_date_f .
***    IF gv_error_no_data = abap_true.
***      CLEAR gs_metadata.
***      EXIT.
***    ENDIF.
***  ENDIF.
***
***
***ENDFORM.                    "get_metadata_spl
***
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_ONE_TABLE
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_one_table  USING i_table
***                                   i_query
***                                   i_conf    TYPE zonta_cust_dl
***                                   i_out     TYPE c
***                                   i_log     TYPE c
***                                   i_dest    TYPE rfcdest
***                                   i_alias   TYPE boolean
***                          CHANGING e_size    TYPE zonde_num30
***                                   e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lr_itab_all   TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string.
***
***  DATA: lt_where TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY,
***        ls_where TYPE ty_clause.
***
***  DATA: lv_counter TYPE i.
***  FIELD-SYMBOLS:
***    <lt_tab>     TYPE table,
***    <lt_tab_all> TYPE table,
***    <lv_fldval>  TYPE any.
***
***  lv_max = i_conf-no_registros.
***  ls_where = i_query.
***
***  lv_tab = i_table.
***  gs_data_lake-tabname = lv_tab.
***
***  SELECT *
***    INTO TABLE gt_columns
***    FROM zonta_dl_columns
***    WHERE tabname = i_table.
***  SORT gt_columns BY tabname fldname.
***
***  PERFORM get_metadata_columns USING i_out i_alias.
***  CLEAR lr_itab.
***  CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***  CREATE DATA lr_itab_all TYPE HANDLE go_tdescr.
***
***  ASSIGN lr_itab->* TO <lt_tab>.
***  REFRESH :lt_rfc_db_fld,lt_data.
***  CLEAR: ls_data.
***
***  DATA w_meta TYPE zonst_rfc_db_fld.
***  DATA w_data TYPE rfc_db_fld.
***  LOOP AT gs_metadata-metadata INTO w_meta.
***    MOVE-CORRESPONDING w_meta TO w_data.
***    APPEND w_data TO lt_rfc_db_fld.
***  ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***  PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***  ls_where-line = i_query.
***  APPEND ls_where TO lt_where.
***
***  SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab>  FROM (lv_tab) WHERE (lt_where)  .
***
***  ASSIGN lr_itab_all->* TO <lt_tab_all>.
***  <lt_tab_all> = <lt_tab>.
***
***  DESCRIBE TABLE <lt_tab_all> LINES data(lv_totall).
***  lv_registros = lv_totall.
***  WHILE lv_registros > 0 .
***
***    CHECK gv_error = abap_false.
***    DESCRIBE TABLE <lt_tab_all> LINES lv_totall.
***    lv_registros = lv_totall.
***
***    REFRESH <lt_tab>.
***    LOOP AT <lt_tab_all> ASSIGNING <lv_fldval>.
***      APPEND INITIAL LINE TO <lt_tab> ASSIGNING field-symbol(<lfs_tab>).
***      MOVE-CORRESPONDING <lv_fldval> TO <lfs_tab>.
***      DELETE TABLE <lt_tab_all> FROM <lv_fldval>.
***      lv_counter = lv_counter + 1.
***      IF lv_counter = lv_max.
***        EXIT.
***      ENDIF.
***    ENDLOOP.
***    lv_counter = 0.
***    DESCRIBE TABLE <lt_tab_all> LINES lv_registros.
***    IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***      IF i_alias = abap_true.
***        CALL METHOD zoncl_json_document=>create_with_data_alias
***          EXPORTING
***            data          = <lt_tab>
***            alias         = gt_columns[]
***            table         = gs_data_lake-tabname
***          RECEIVING
***            json_document = json_data.
***      ELSE.
***        json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***      ENDIF.
***      ls_datas-data   = json_data->get_json( ).
***      IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***        APPEND gs_metadata TO gt_metadata.
***        CLEAR  gs_data.
***        APPEND ls_datas-data TO gs_data-data[].
***        APPEND gs_data TO gt_data.
***      ENDIF.
***    ENDIF.
***
**** Send the json
***    IF lines( gt_data ) > 0.
***      json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
***      json_doc->reformat_data( EXPORTING i_change = gv_change CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
***      lv_size = json_doc->get_json_size( ).
***      IF lv_size > 9000000.
***        WRITE: / 'JSON SIZE EXCEED - NOT SENT', lv_size.
***      ELSE.
***        FORMAT COLOR 3.
***        CLEAR lv_key.
****        json_doc->send_json( ).
***        json_doc->send_json_http_con( EXPORTING i_dest = i_dest IMPORTING e_size = lv_size ).
***      ENDIF.
***    ENDIF.
***
***    CLEAR gs_metadata-data.
***    REFRESH gt_metadata[].
***    REFRESH gt_data[].
***    FREE json_data.
***    FREE json_doc.
***
***  ENDWHILE.
***
***  CLEAR gs_metadata.
***  REFRESH gt_metadata[].
***
***ENDFORM.                    "get_metadata_one_table
***
****&---------------------------------------------------------------------*
****&      Form  GET_DATA_ONE_TABLE
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_data_one_table  TABLES t_so TYPE zon_trsdsselopt
***                         USING i_table i_query i_documento i_date_i i_date_f .
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        ls_datas      TYPE  zonst_data,
***        json_doc      TYPE REF TO zoncl_json_document.
***
***  DATA: lt_where TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY,
***        ls_where TYPE ty_clause.
***
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  lv_tab = gs_data_lake-tabname.
***  CREATE DATA lr_itab TYPE STANDARD TABLE OF (lv_tab)
***                       WITH NON-UNIQUE DEFAULT KEY.
***
***  ASSIGN lr_itab->* TO <lt_tab>.
***  REFRESH :lt_rfc_db_fld,lt_data.
***  CLEAR: ls_data.
***
***  DATA w_meta TYPE zonst_rfc_db_fld.
***  DATA w_data TYPE rfc_db_fld.
***  LOOP AT gs_metadata-metadata INTO w_meta.
***    MOVE-CORRESPONDING w_meta TO w_data.
***    APPEND w_data TO lt_rfc_db_fld.
***  ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***
***  ls_where-line = i_query.
***  APPEND ls_where TO lt_where.
***
***  SELECT *  FROM (lv_tab) INTO TABLE <lt_tab>  WHERE (lt_where).
***  IF <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***    json_doc = zoncl_json_document=>create_with_data( <lt_tab> ).
***    ls_datas-data   = json_doc->get_json( ).
***    APPEND ls_datas-data TO gs_metadata-data[].
***    IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***      APPEND gs_metadata TO gt_metadata.
***      CLEAR:gs_metadata.
***    ENDIF.
***  ENDIF.
***
***ENDFORM.                    "get_data_one_table
***
***
***
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_MASTER_DATA
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_master_data TABLES t_so      TYPE zon_trsdsselopt
***                                     t_matnr   TYPE zon_trsdsselopt
***                                     t_kunnr   TYPE zon_trsdsselopt
***                                     t_saknr   TYPE zon_trsdsselopt
***                                     t_options TYPE zon_ttrsdsselopt
***                              USING  i_obj     TYPE zonta_data_lake
***                                     i_conf    TYPE zonta_cust_dl
***                                     i_out     TYPE c
***                                     i_log     TYPE c
***                                     i_dest    TYPE rfcdest
***                                     i_alias   TYPE boolean
***                            CHANGING e_size    TYPE zonde_num30
***                                     e_records TYPE zonde_num30.
***
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_mara_all   TYPE STANDARD TABLE OF mara,
***        lt_kna1_all   TYPE STANDARD TABLE OF kna1,
***        lt_lfa1_all   TYPE STANDARD TABLE OF lfa1,
***        lt_ska1_all   TYPE STANDARD TABLE OF ska1,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lt_return     TYPE zontt_bapiret2_t,
***        ls_return     TYPE zonst_bapiret2,
***        lv_response   TYPE string,
***        lv_records    TYPE zonde_num30.
***
***  DATA: rl_matnr TYPE RANGE OF matnr,
***        rl_kunnr TYPE RANGE OF kunnr,
***        rl_saknr TYPE RANGE OF saknr.
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***
***  DATA: ls_opt   TYPE  zon_strsdsselopt,
***        lt_vtweg TYPE  zon_trsdsselopt,
***        lt_vkorg TYPE  zon_trsdsselopt,
***        lt_spart TYPE  zon_trsdsselopt,
***        lt_mtart TYPE  zon_trsdsselopt,
***        lt_matkl TYPE  zon_trsdsselopt,
***        lt_lgort TYPE  zon_trsdsselopt,
***        lt_werks TYPE  zon_trsdsselopt,
***        lt_bukrs TYPE  zon_trsdsselopt,
***        lt_lifnr TYPE  zon_trsdsselopt,
***        lt_ktokk TYPE  zon_trsdsselopt.
***
***  DATA: lv_counter TYPE i.
***
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  lv_max = i_conf-no_registros.
***
***
***  SELECT *
***    INTO  TABLE gt_data_lake
***    FROM  zonta_data_lake
***    WHERE cdobjcl = i_conf-cdobjcl
***      AND mestyp  = i_conf-mestyp.
***
***  SORT gt_data_lake BY priority.
***  IF lines( gt_data_lake ) > 0.
***    SELECT *
***      INTO TABLE gt_columns
***      FROM zonta_dl_columns
***      FOR ALL ENTRIES IN gt_data_lake
***      WHERE tabname = gt_data_lake-tabname.
***    SORT gt_columns BY tabname fldname.
***  ENDIF.
***
***  SELECT SINGLE *
***    INTO data(ls_obj)
***    FROM zonta_obj_dl
***    WHERE cdobjcl = i_conf-cdobjcl.
***
***  LOOP AT t_options INTO ls_opt.
***    CASE ls_opt-fieldnm.
***      WHEN 'VKORG'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_vkorg[].
***      WHEN 'VTWEG'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_vtweg[].
***      WHEN 'SPART'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_spart[].
***      WHEN 'MTART'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_mtart[].
***      WHEN 'MATKL'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_matkl[].
***      WHEN 'LGORT'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_lgort[].
***      WHEN 'WERKS'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_werks[].
***      WHEN 'LIFNR'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_lifnr[].
***      WHEN 'BUKRS'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_bukrs[].
***      WHEN 'KTOKK'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_ktokk[].
***    ENDCASE.
***  ENDLOOP.
***
***
***  READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
***  IF sy-subrc = 0.
***    CASE ls_obj-text.
***      WHEN c_material. "material
***        lv_tab = gs_data_lake-tabname.
***        REFRESH :lt_rfc_db_fld,lt_data.
***        CLEAR: ls_data.
***        REFRESH gt_mara[].
***        IF NOT lt_lgort[] IS INITIAL OR NOT lt_werks[] IS INITIAL .
***          SELECT matnr FROM mard INTO TABLE data(lt_mard)  WHERE matnr IN t_matnr AND lgort IN lt_lgort[] AND werks IN lt_werks[].
***          IF sy-subrc = 0.
***            SELECT *  FROM mara INTO TABLE gt_mara FOR ALL ENTRIES IN lt_mard  WHERE matnr = lt_mard-matnr AND mtart IN lt_mtart[] AND matkl IN lt_matkl[].
***          ENDIF.
***        ELSE.
***          SELECT *  FROM mara INTO TABLE gt_mara  WHERE matnr IN t_matnr AND mtart IN lt_mtart[] AND matkl IN lt_matkl[].
***        ENDIF.
***        IF lines( gt_mara ) = 0.
***          gv_error = abap_true.
***        ENDIF.
***
***      WHEN c_cliente. "Client
***        lv_tab = gs_data_lake-tabname.
***        REFRESH :lt_rfc_db_fld,lt_data.
***        CLEAR: ls_data.
***        REFRESH gt_kna1[].
***        IF NOT lt_vkorg[] IS INITIAL OR NOT lt_vtweg[] IS INITIAL OR NOT lt_spart[] IS INITIAL.
***          SELECT kunnr  FROM knvv INTO TABLE data(lt_knvv)  WHERE kunnr IN t_kunnr AND vtweg IN lt_vtweg[] AND vkorg IN lt_vkorg[] AND spart IN lt_spart[].
***          IF sy-subrc = 0.
***            SELECT *  FROM kna1 INTO TABLE gt_kna1 FOR ALL ENTRIES IN lt_knvv WHERE kunnr = lt_knvv-kunnr.
***          ENDIF.
***        ELSE.
***          SELECT *  FROM kna1 INTO TABLE gt_kna1  WHERE kunnr IN t_kunnr.
***        ENDIF.
***        IF lines( gt_kna1 ) = 0.
***          gv_error = abap_true.
***        ENDIF.
***
***      WHEN c_vendorr. "Vendor
***        lv_tab = gs_data_lake-tabname.
***        REFRESH :lt_rfc_db_fld,lt_data.
***        CLEAR: ls_data.
***        REFRESH gt_lfa1[].
***        IF NOT lt_bukrs[] IS INITIAL .
***          SELECT lifnr  FROM lfb1 INTO TABLE data(lt_lfb1)  WHERE lifnr IN lt_lifnr[] AND bukrs IN lt_bukrs[].
***          IF sy-subrc = 0.
***            SELECT *  FROM lfa1 INTO TABLE gt_lfa1 FOR ALL ENTRIES IN lt_lfb1 WHERE lifnr = lt_lfb1-lifnr AND ktokk IN lt_ktokk[].
***          ENDIF.
***        ELSE.
***          SELECT *  FROM lfa1 INTO TABLE gt_lfa1  WHERE lifnr IN lt_lifnr[] AND ktokk IN lt_ktokk[].
***        ENDIF.
***        IF lines( gt_lfa1 ) = 0.
***          gv_error = abap_true.
***        ENDIF.
***
***      WHEN c_cuentas. "Finance
***        lv_tab = gs_data_lake-tabname.
***        REFRESH :lt_rfc_db_fld,lt_data.
***        CLEAR: ls_data.
***        REFRESH gt_ska1[].
***        SELECT *  FROM ska1 INTO TABLE gt_ska1  WHERE saknr IN t_saknr. "#EC CI_GENBUFF.
***        IF lines( gt_ska1 ) = 0.
***          gv_error = abap_true.
***        ENDIF.
***    ENDCASE.
***  ENDIF.
***
***  CASE ls_obj-text.
***    WHEN c_material. "material
***      lt_mara_all[] = gt_mara[].
***      DESCRIBE TABLE lt_mara_all LINES data(lv_totall).
***      lv_registros = lv_totall.
***      WHILE lv_registros > 0 .
***
***        CHECK gv_error = abap_false.
***        DESCRIBE TABLE lt_mara_all LINES lv_totall.
***        lv_registros = lv_totall.
***
***        REFRESH gt_mara[].
***
***        LOOP AT lt_mara_all INTO data(ls_mara).
***          APPEND INITIAL LINE TO gt_mara ASSIGNING field-symbol(<lfs_mara>).
***          MOVE-CORRESPONDING ls_mara TO <lfs_mara>.
***          DELETE TABLE lt_mara_all FROM ls_mara.
***          lv_counter = lv_counter + 1.
***          IF lv_counter = lv_max.
***            EXIT.
***          ENDIF.
***        ENDLOOP.
***        lv_counter = 0.
***        DESCRIBE TABLE lt_mara_all LINES lv_registros.
***
***        LOOP AT gt_data_lake INTO gs_data_lake.
***
***          lv_tab = gs_data_lake-tabname.
***          PERFORM get_metadata_columns USING i_out i_alias.
***          CLEAR lr_itab.
***          CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***          ASSIGN lr_itab->* TO <lt_tab>.
***          REFRESH :lt_rfc_db_fld,lt_data.
***          CLEAR: ls_data.
***
***          DATA w_meta TYPE zonst_rfc_db_fld.
***          DATA w_data TYPE rfc_db_fld.
***          LOOP AT gs_metadata-metadata INTO w_meta.
***            MOVE-CORRESPONDING w_meta TO w_data.
***            APPEND w_data TO lt_rfc_db_fld.
***          ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***          PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***          CHECK gv_error = abap_false.
***
***          DESCRIBE TABLE gt_mara LINES lv_lines.
***          CHECK lv_lines > 0.
***
****          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr.
***          SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_mara WHERE matnr = gt_mara-matnr .
***
***          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***            IF i_alias = abap_true.
***              CALL METHOD zoncl_json_document=>create_with_data_alias
***                EXPORTING
***                  data          = <lt_tab>
***                  alias         = gt_columns[]
***                  table         = gs_data_lake-tabname
***                RECEIVING
***                  json_document = json_data.
***            ELSE.
***              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***            ENDIF.
***            ls_datas-data   = json_data->get_json( ).
***            IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***              APPEND gs_metadata TO gt_metadata.
***              CLEAR  gs_data.
***              APPEND ls_datas-data TO gs_data-data[].
***              APPEND gs_data TO gt_data.
***            ENDIF.
***          ENDIF.
***
**** Send the json
***          REFRESH gt_key.
***          LOOP AT gt_mara INTO ls_mara.
***            gs_key-key = ls_mara-matnr.
***            APPEND gs_key TO gt_key.
***          ENDLOOP.
***          CLEAR: lv_size, lv_records.
***          PERFORM send_json_with_log USING i_conf i_dest i_alias
***                                  CHANGING lv_size lv_records.
***
***          gv_size    = gv_size + lv_size.
***          gv_records = gv_records + lv_records.
***          CLEAR gs_metadata.
***          REFRESH gt_metadata[].
***          REFRESH gt_data[].
***          FREE json_data.
***          FREE json_doc.
****          DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
***        ENDLOOP.
***        REFRESH: gt_mara[].
***
***      ENDWHILE.
***
***
***      PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***      REFRESH gt_return.
***
***    WHEN c_cliente.
***
***      lt_kna1_all[] = gt_kna1[].
***      DESCRIBE TABLE lt_kna1_all LINES lv_totall.
***      lv_registros = lv_totall.
***      WHILE lv_registros > 0 .
***
***        CHECK gv_error = abap_false.
***        DESCRIBE TABLE lt_kna1_all LINES lv_totall.
***        lv_registros = lv_totall.
***
***        REFRESH gt_kna1[].
***
***        LOOP AT lt_kna1_all INTO data(ls_kna1).
***          APPEND INITIAL LINE TO gt_kna1 ASSIGNING field-symbol(<lfs_kna1>).
***          MOVE-CORRESPONDING ls_kna1 TO <lfs_kna1>.
***          DELETE TABLE lt_kna1_all FROM ls_kna1.
***          lv_counter = lv_counter + 1.
***          IF lv_counter = lv_max.
***            EXIT.
***          ENDIF.
***        ENDLOOP.
***        lv_counter = 0.
***        DESCRIBE TABLE lt_kna1_all LINES lv_registros.
***
***        LOOP AT gt_data_lake INTO gs_data_lake.
***
***          lv_tab = gs_data_lake-tabname.
***          PERFORM get_metadata_columns USING i_out i_alias.
***          CLEAR lr_itab.
***          CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***          ASSIGN lr_itab->* TO <lt_tab>.
***          REFRESH :lt_rfc_db_fld,lt_data.
***          CLEAR: ls_data.
***
***          DATA w_meta TYPE zonst_rfc_db_fld.
***          DATA w_data TYPE rfc_db_fld.
***          LOOP AT gs_metadata-metadata INTO w_meta.
***            MOVE-CORRESPONDING w_meta TO w_data.
***            APPEND w_data TO lt_rfc_db_fld.
***          ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***          PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***          CHECK gv_error = abap_false.
***
***          DESCRIBE TABLE gt_kna1 LINES lv_lines.
***          CHECK lv_lines > 0.
***
***          CASE gs_data_lake-priority.
***            WHEN c_main OR c_secondary.
***              SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE kunnr = gt_kna1-kunnr .
***            WHEN c_address.
***              REFRESH :<lt_tab>.
***              IF lines( gt_kna1 ) > 0.
***                SELECT (lv_fields) FROM (gs_data_lake-tabname) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FOR ALL ENTRIES IN gt_kna1 WHERE addrnumber = gt_kna1-adrnr.
***              ENDIF.
***
***            WHEN OTHERS.
***          ENDCASE.
***
***          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***            IF i_alias = abap_true.
***              CALL METHOD zoncl_json_document=>create_with_data_alias
***                EXPORTING
***                  data          = <lt_tab>
***                  alias         = gt_columns[]
***                  table         = gs_data_lake-tabname
***                RECEIVING
***                  json_document = json_data.
***            ELSE.
***              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***            ENDIF.
***            ls_datas-data   = json_data->get_json( ).
***            IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***              APPEND gs_metadata TO gt_metadata.
***              CLEAR  gs_data.
***              APPEND ls_datas-data TO gs_data-data[].
***              APPEND gs_data TO gt_data.
***            ENDIF.
***          ENDIF.
***
**** Send the json
***          REFRESH gt_key.
***          LOOP AT gt_kna1 INTO ls_kna1.
***            gs_key-key = ls_kna1-kunnr.
***            APPEND gs_key TO gt_key.
***          ENDLOOP.
***          CLEAR: lv_size, lv_records.
***          PERFORM send_json_with_log USING i_conf i_dest i_alias
***                                  CHANGING lv_size lv_records.
***
***          gv_size    = gv_size + lv_size.
***          gv_records = gv_records + lv_records.
***
***          CLEAR gs_metadata.
***          REFRESH gt_metadata[].
***          REFRESH gt_data[].
***          FREE json_data.
***          FREE json_doc.
****          DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
***        ENDLOOP.
***        REFRESH: gt_kna1[].
***
***      ENDWHILE.
***
***
***      PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***      REFRESH gt_return.
***
***    WHEN c_vendorr.
***
***      lt_lfa1_all[] = gt_lfa1[].
***      DESCRIBE TABLE lt_lfa1_all LINES lv_totall.
***      lv_registros = lv_totall.
***      WHILE lv_registros > 0 .
***
***        CHECK gv_error = abap_false.
***        DESCRIBE TABLE lt_lfa1_all LINES lv_totall.
***        lv_registros = lv_totall.
***
***        REFRESH gt_lfa1[].
***
***        LOOP AT lt_lfa1_all INTO data(ls_lfa1).
***          APPEND INITIAL LINE TO gt_lfa1 ASSIGNING field-symbol(<lfs_lfa1>).
***          MOVE-CORRESPONDING ls_lfa1 TO <lfs_lfa1>.
***          DELETE TABLE lt_lfa1_all FROM ls_lfa1.
***          lv_counter = lv_counter + 1.
***          IF lv_counter = lv_max.
***            EXIT.
***          ENDIF.
***        ENDLOOP.
***        lv_counter = 0.
***        DESCRIBE TABLE lt_lfa1_all LINES lv_registros.
***
***        LOOP AT gt_data_lake INTO gs_data_lake.
***
***          lv_tab = gs_data_lake-tabname.
***          PERFORM get_metadata_columns USING i_out i_alias.
***          CLEAR lr_itab.
***          CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***          ASSIGN lr_itab->* TO <lt_tab>.
***          REFRESH :lt_rfc_db_fld,lt_data.
***          CLEAR: ls_data.
***
***          DATA w_meta TYPE zonst_rfc_db_fld.
***          DATA w_data TYPE rfc_db_fld.
***          LOOP AT gs_metadata-metadata INTO w_meta.
***            MOVE-CORRESPONDING w_meta TO w_data.
***            APPEND w_data TO lt_rfc_db_fld.
***          ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***          PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***          CHECK gv_error = abap_false.
***
***          DESCRIBE TABLE gt_lfa1 LINES lv_lines.
***          CHECK lv_lines > 0.
***
***          CASE gs_data_lake-priority.
***            WHEN c_main OR c_secondary.
***              SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_lfa1 WHERE lifnr = gt_lfa1-lifnr .
***            WHEN c_address.
***              REFRESH :<lt_tab>.
***              IF lines( gt_lfa1 ) > 0.
***                SELECT (lv_fields) FROM (gs_data_lake-tabname) INTO CORRESPONDING FIELDS OF TABLE <lt_tab>  FOR ALL ENTRIES IN gt_lfa1 WHERE addrnumber = gt_lfa1-adrnr.
***              ENDIF.
***
***            WHEN OTHERS.
***          ENDCASE.
***
***          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***            IF i_alias = abap_true.
***              CALL METHOD zoncl_json_document=>create_with_data_alias
***                EXPORTING
***                  data          = <lt_tab>
***                  alias         = gt_columns[]
***                  table         = gs_data_lake-tabname
***                RECEIVING
***                  json_document = json_data.
***            ELSE.
***              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***            ENDIF.
***            ls_datas-data   = json_data->get_json( ).
***            IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***              APPEND gs_metadata TO gt_metadata.
***              CLEAR  gs_data.
***              APPEND ls_datas-data TO gs_data-data[].
***              APPEND gs_data TO gt_data.
***            ENDIF.
***          ENDIF.
***
**** Send the json
***          REFRESH gt_key.
***          LOOP AT gt_lfa1 INTO ls_lfa1.
***            gs_key-key = ls_lfa1-lifnr.
***            APPEND gs_key TO gt_key.
***          ENDLOOP.
***          CLEAR: lv_size, lv_records.
***          PERFORM send_json_with_log USING i_conf i_dest i_alias
***                                  CHANGING lv_size lv_records.
***
***          gv_size    = gv_size + lv_size.
***          gv_records = gv_records + lv_records.
***
***          CLEAR gs_metadata.
***          REFRESH gt_metadata[].
***          REFRESH gt_data[].
***          FREE json_data.
***          FREE json_doc.
****          DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
***        ENDLOOP.
***        REFRESH: gt_lfa1[].
***
***      ENDWHILE.
***
***
***      PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***      REFRESH gt_return.
***
***    WHEN c_cuentas.
***
***      lt_ska1_all[] = gt_ska1[].
***      DESCRIBE TABLE lt_ska1_all LINES lv_totall.
***      lv_registros = lv_totall.
***      WHILE lv_registros > 0 .
***
***        CHECK gv_error = abap_false.
***        DESCRIBE TABLE lt_ska1_all LINES lv_totall.
***        lv_registros = lv_totall.
***
***        REFRESH gt_ska1[].
***
***        LOOP AT lt_ska1_all INTO data(ls_ska1).
***          APPEND INITIAL LINE TO gt_ska1 ASSIGNING field-symbol(<lfs_ska1>).
***          MOVE-CORRESPONDING ls_ska1 TO <lfs_ska1>.
***          DELETE TABLE lt_ska1_all FROM ls_ska1.
***          lv_counter = lv_counter + 1.
***          IF lv_counter = lv_max.
***            EXIT.
***          ENDIF.
***        ENDLOOP.
***        lv_counter = 0.
***        DESCRIBE TABLE lt_ska1_all LINES lv_registros.
***
***        LOOP AT gt_data_lake INTO gs_data_lake.
***
***          lv_tab = gs_data_lake-tabname.
***          CREATE DATA lr_itab TYPE STANDARD TABLE OF (lv_tab)
***                               WITH NON-UNIQUE DEFAULT KEY.
***
***          ASSIGN lr_itab->* TO <lt_tab>.
***          REFRESH :lt_rfc_db_fld,lt_data.
***          CLEAR: ls_data.
***
***          PERFORM rfc_read_table USING i_out .
***          IF gs_metadata-metadata IS INITIAL.
***            gv_error = abap_true.
***          ENDIF.
***
***          CHECK gv_error = abap_false.
***
***          DATA w_meta TYPE zonst_rfc_db_fld.
***          DATA w_data TYPE rfc_db_fld.
***          LOOP AT gs_metadata-metadata INTO w_meta.
***            MOVE-CORRESPONDING w_meta TO w_data.
***            APPEND w_data TO lt_rfc_db_fld.
***          ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***
***          DESCRIBE TABLE gt_ska1 LINES lv_lines.
***          CHECK lv_lines > 0.
***
***          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_ska1 WHERE saknr = gt_ska1-saknr.
***          IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***            IF i_alias = abap_true.
***              CALL METHOD zoncl_json_document=>create_with_data_alias
***                EXPORTING
***                  data          = <lt_tab>
***                  alias         = gt_columns[]
***                  table         = gs_data_lake-tabname
***                RECEIVING
***                  json_document = json_data.
***            ELSE.
***              json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***            ENDIF.
***            ls_datas-data   = json_data->get_json( ).
***            IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***              APPEND gs_metadata TO gt_metadata.
***              CLEAR  gs_data.
***              APPEND ls_datas-data TO gs_data-data[].
***              APPEND gs_data TO gt_data.
***            ENDIF.
***          ENDIF.
***
**** Send the json
***          REFRESH gt_key.
***          LOOP AT gt_ska1 INTO ls_ska1.
***            gs_key-key = ls_ska1-saknr.
***            APPEND gs_key TO gt_key.
***          ENDLOOP.
***          CLEAR: lv_size, lv_records.
***          PERFORM send_json_with_log USING i_conf i_dest i_alias
***                                  CHANGING lv_size lv_records.
***
***          gv_size    = gv_size + lv_size.
***          gv_records = gv_records + lv_records.
***
***          CLEAR gs_metadata.
***          REFRESH gt_metadata[].
***          REFRESH gt_data[].
***          FREE json_data.
***          FREE json_doc.
****          DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
***        ENDLOOP.
***        REFRESH: gt_ska1[].
***      ENDWHILE.
***
***      PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***      REFRESH gt_return.
***
***      e_size = gv_size.
***      e_records = gv_records.
****      CLEAR: gv_size, gv_records.
***  ENDCASE.
***ENDFORM.                    "get_metadata_master_data
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SIZE_COM
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_size_com  TABLES t_so      TYPE zon_trsdsselopt
***                                   t_ebeln   TYPE zon_trsdsselopt
***                                   t_bsart   TYPE zon_trsdsselopt
***                             USING i_obj     TYPE zonta_data_lake
***                                   i_kschl
***                                   i_conf    TYPE zonta_cust_dl
***                                   i_out     TYPE c
***                                   i_log     TYPE c
***                                   i_dest    TYPE rfcdest
***                                   i_alias   TYPE boolean
***                          CHANGING e_size    TYPE zonde_num30
***                                   e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_ekko_all   TYPE STANDARD TABLE OF ekko,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lt_return     TYPE zontt_bapiret2_t,
***        ls_return     TYPE zonst_bapiret2,
***        lv_response   TYPE string,
***        lv_return     TYPE string,
***        lv_records    TYPE zonde_num30.
***
***  DATA: rl_ebeln TYPE RANGE OF ebeln.
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  lv_max = i_conf-no_registros.
***
***  SELECT *
***    INTO  TABLE gt_data_lake
***    FROM  zonta_data_lake
***    WHERE cdobjcl = i_conf-cdobjcl
***      AND mestyp  = i_conf-mestyp.
***
***  SORT gt_data_lake BY priority.
***  IF lines( gt_data_lake ) > 0.
***    SELECT *
***      INTO TABLE gt_columns
***      FROM zonta_dl_columns
***      FOR ALL ENTRIES IN gt_data_lake
***      WHERE tabname = gt_data_lake-tabname.
***    SORT gt_columns BY tabname fldname.
***  ENDIF.
***
***  DATA: lv_counter TYPE i.
***
***  READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
***  IF sy-subrc = 0.
***    CASE gs_data_lake-mestyp.
***      WHEN c_kschl_c.   "Compras
***
***        lv_tab = gs_data_lake-tabname.
***        REFRESH :lt_rfc_db_fld,lt_data.
***        CLEAR: ls_data.
***        REFRESH gt_ekko[].
***        IF NOT t_ebeln[] IS INITIAL.
***          SELECT *  FROM ekko INTO TABLE gt_ekko  WHERE ebeln IN t_ebeln.
***        ELSEIF NOT t_so[] IS INITIAL.
***          SELECT *  FROM ekko INTO TABLE gt_ekko  WHERE aedat IN t_so.
***        ENDIF.
***
***        DELETE gt_ekko WHERE ebeln NOT IN t_ebeln[].
***        DELETE gt_ekko WHERE aedat NOT IN t_so[].
***        DELETE gt_ekko WHERE bsart NOT IN t_bsart[].
***
***        IF lines( gt_ekko ) = 0.
***          gv_error = abap_true.
***        ENDIF.
***
***    ENDCASE.
***  ENDIF.
***
***  lt_ekko_all[] = gt_ekko[].
***  DESCRIBE TABLE lt_ekko_all LINES data(lv_totall).
***  lv_registros = lv_totall.
***  WHILE lv_registros > 0 .
***
***    CHECK gv_error = abap_false.
***    DESCRIBE TABLE lt_ekko_all LINES lv_totall.
***    lv_registros = lv_totall.
***
***    REFRESH gt_ekko[].
***
***    LOOP AT lt_ekko_all INTO data(ls_ekko).
***      APPEND INITIAL LINE TO gt_ekko ASSIGNING field-symbol(<lfs_ekko>).
***      MOVE-CORRESPONDING ls_ekko TO <lfs_ekko>.
***      DELETE TABLE lt_ekko_all FROM ls_ekko.
***      lv_counter = lv_counter + 1.
***      IF lv_counter = lv_max.
***        EXIT.
***      ENDIF.
***    ENDLOOP.
***    lv_counter = 0.
***    DESCRIBE TABLE lt_ekko_all LINES lv_registros.
***
***    LOOP AT gt_data_lake INTO gs_data_lake.
***
***      lv_tab = gs_data_lake-tabname.
***      PERFORM get_metadata_columns USING i_out i_alias.
***      CLEAR lr_itab.
***      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***      ASSIGN lr_itab->* TO <lt_tab>.
***      REFRESH :lt_rfc_db_fld,lt_data.
***      CLEAR: ls_data.
***
***      DATA w_meta TYPE zonst_rfc_db_fld.
***      DATA w_data TYPE rfc_db_fld.
***      LOOP AT gs_metadata-metadata INTO w_meta.
***        MOVE-CORRESPONDING w_meta TO w_data.
***        APPEND w_data TO lt_rfc_db_fld.
***      ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***      PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***      CHECK gv_error = abap_false.
***
***      DESCRIBE TABLE gt_ekko LINES lv_lines.
***      CHECK lv_lines > 0.
***
***      data(lv_kschl) = gs_data_lake-mestyp.
***      REFRESH <lt_tab>.
***
***      CASE lv_kschl.
***        WHEN c_kschl_c.  "Compras
***********************************+ Compras
***          CASE gs_data_lake-priority.
***            WHEN c_main.
****              <lt_tab> = gt_ekko[].
***              SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE ebeln = gt_ekko-ebeln .
***            WHEN c_secondary.
***              REFRESH :<lt_tab>.
***              SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_ekko WHERE ebeln = gt_ekko-ebeln .
***            WHEN c_pricing.
***              REFRESH :<lt_tab>.
***            WHEN c_customer.
***              REFRESH :<lt_tab>.
***            WHEN c_address.
***              REFRESH :<lt_tab>.
***            WHEN c_flow.
***
***          ENDCASE.
***********************************+ COMPRAS
***        WHEN OTHERS.
***      ENDCASE.
***
***
***      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***        IF i_alias = abap_true.
***          CALL METHOD zoncl_json_document=>create_with_data_alias
***            EXPORTING
***              data          = <lt_tab>
***              alias         = gt_columns[]
***              table         = gs_data_lake-tabname
***            RECEIVING
***              json_document = json_data.
***        ELSE.
***          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***        ENDIF.
***        ls_datas-data   = json_data->get_json( ).
***        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***          APPEND gs_metadata TO gt_metadata.
***          CLEAR  gs_data.
***          APPEND ls_datas-data TO gs_data-data[].
***          APPEND gs_data TO gt_data.
***        ENDIF.
***      ENDIF.
***
**** Send the json
***      REFRESH gt_key.
***      LOOP AT gt_ekko INTO ls_ekko.
***        gs_key-key = ls_ekko-ebeln.
***        APPEND gs_key TO gt_key.
***      ENDLOOP.
***      CLEAR: lv_size, lv_records.
***      PERFORM send_json_with_log USING i_conf i_dest i_alias
***                              CHANGING lv_size lv_records.
***
***      gv_size    = gv_size + lv_size.
***      gv_records = gv_records + lv_records.
***      CLEAR gs_metadata.
***      REFRESH gt_metadata[].
***      REFRESH gt_data[].
***      FREE json_data.
***      FREE json_doc.
****          DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
****      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
****        IF i_alias = abap_true.
****          CALL METHOD zoncl_json_document=>create_with_data_alias
****            EXPORTING
****              data          = <lt_tab>
****              alias         = gt_columns[]
****              table         = gs_data_lake-tabname
****            RECEIVING
****              json_document = json_data.
****        ELSE.
****          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
****        ENDIF.
****        ls_datas-data   = json_data->get_json( ).
****        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
****          APPEND gs_metadata TO gt_metadata.
****          CLEAR  gs_data.
****          APPEND ls_datas-data TO gs_data-data[].
****          APPEND gs_data TO gt_data.
****        ENDIF.
****      ENDIF.
****
***** Send the json
****      IF lines( gt_data ) = 0.
****        LOOP AT gt_ekko INTO ls_ekko.
****          ls_return-type   = c_warning.
****          ls_return-id     = c_zon_cl_dl.
****          ls_return-number = '001'.
****          ls_return-message_v1 = gs_data_lake-tabname.
****          ls_return-message_v2 = ls_ekko-ebeln.
****          APPEND ls_return TO lt_return.
****        ENDLOOP.
****      ELSE.
****        json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
****        IF gs_data_lake-synch = '-' OR
****           gs_data_lake-last_update > gs_data_lake-last_synch.
****          gv_change = 'X'.
****          gs_data_lake-last_synch = sy-datum.
****          gs_data_lake-synch = 'X'.
****        ELSE.
****          CLEAR gv_change.
****        ENDIF.
****
****        json_doc->reformat_data( EXPORTING i_change = gv_change CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
****        lv_size = json_doc->get_json_size( ).
****        IF lv_size > 9000000.
****          WRITE: / 'JSON SIZE EXCEED - NOT SENT', lv_size.
****        ELSE.
****          FORMAT COLOR 3.
****          CLEAR lv_key.
****          LOOP AT gt_ekko INTO ls_ekko.
****            CONCATENATE lv_key ls_ekko-ebeln INTO lv_key SEPARATED BY space.
****          ENDLOOP.
****          WRITE: / 'Table: ', gs_data_lake-tabname, 'Documents: ', lv_key.
****
****          CALL METHOD json_doc->send_json_http_con
****            EXPORTING
****              i_dest     = i_dest
****            IMPORTING
****              e_return   = lv_return
****            RECEIVING
****              e_response = lv_response.
****
****          LOOP AT gt_ekko INTO ls_ekko.
****            IF lv_response CS 'errorCode":0'.
****              ls_return-type   = c_succ.
****              ls_return-id     = c_zon_cl_dl.
****              ls_return-number = '002'.
****            ELSE.
****              ls_return-type   = c_error.
****              ls_return-id     = c_zon_cl_dl.
****              ls_return-number = '000'.
****              ls_return-message = lv_response.
****            ENDIF.
****            ls_return-message_v1 = gs_data_lake-tabname.
****            ls_return-message_v2 = ls_ekko-ebeln.
****            APPEND ls_return TO lt_return.
****          ENDLOOP.
****
****          IF gv_change = 'X'.
****            UPDATE zonta_data_lake FROM gs_data_lake.
****            COMMIT WORK.
****          ENDIF.
****        ENDIF.
****      ENDIF.
****
****
****      CLEAR gs_metadata.
****      REFRESH gt_metadata[].
****      REFRESH gt_data[].
****      FREE json_data.
****      FREE json_doc.
***    ENDLOOP.
***
***  ENDWHILE.
***
***  PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***  REFRESH gt_return.
***  e_size = gv_size.
***  e_records = gv_records.
****    CLEAR: gv_size, gv_records.
***ENDFORM.  "get_metadata_size_com
***
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SIZE_PR
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_size_pr   TABLES t_so      TYPE zon_trsdsselopt
***                                   t_banfn   TYPE zon_trsdsselopt
***                                   t_bsart   TYPE zon_trsdsselopt
***                             USING i_obj     TYPE zonta_data_lake
***                                   i_kschl
***                                   i_conf    TYPE zonta_cust_dl
***                                   i_out     TYPE c
***                                   i_log     TYPE c
***                                   i_dest    TYPE rfcdest
***                                   i_alias   TYPE boolean
***                          CHANGING e_size    TYPE zonde_num30
***                                   e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_eban_all   TYPE STANDARD TABLE OF eban,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lt_return     TYPE zontt_bapiret2_t,
***        ls_return     TYPE zonst_bapiret2,
***        lv_response   TYPE string,
***        lv_return     TYPE string.
***
***  DATA: rl_ebeln TYPE RANGE OF ebeln.
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  lv_max = i_conf-no_registros.
***
***  SELECT *
***    INTO  TABLE gt_data_lake
***    FROM  zonta_data_lake
***    WHERE cdobjcl = i_conf-cdobjcl
***      AND mestyp  = i_conf-mestyp.
***
***  SORT gt_data_lake BY priority.
***  IF lines( gt_data_lake ) > 0.
***    SELECT *
***      INTO TABLE gt_columns
***      FROM zonta_dl_columns
***      FOR ALL ENTRIES IN gt_data_lake
***      WHERE tabname = gt_data_lake-tabname.
***    SORT gt_columns BY tabname fldname.
***  ENDIF.
***
***  DATA: lv_counter TYPE i.
***
***  READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
***  IF sy-subrc = 0.
***    lv_tab = gs_data_lake-tabname.
***    REFRESH :lt_rfc_db_fld,lt_data.
***    CLEAR: ls_data.
***    REFRESH gt_eban[].
***    IF NOT t_banfn[] IS INITIAL.
***      SELECT *  FROM eban INTO TABLE gt_eban  WHERE banfn IN t_banfn.
***    ELSEIF NOT t_so[] IS INITIAL.
***      SELECT *  FROM eban INTO TABLE gt_eban  WHERE badat IN t_so.
***    ENDIF.
***
***    DELETE gt_eban WHERE banfn NOT IN t_banfn[].
***    DELETE gt_eban WHERE badat NOT IN t_so[].
***    DELETE gt_eban WHERE bsart NOT IN t_bsart[].
***
***    IF lines( gt_eban ) = 0.
***      gv_error = abap_true.
***    ENDIF.
***
***  ENDIF.
***
***  lt_eban_all[] = gt_eban[].
***  DESCRIBE TABLE lt_eban_all LINES data(lv_totall).
***  lv_registros = lv_totall.
***  WHILE lv_registros > 0 .
***
***    CHECK gv_error = abap_false.
***    DESCRIBE TABLE lt_eban_all LINES lv_totall.
***    lv_registros = lv_totall.
***
***    REFRESH gt_eban[].
***
***    LOOP AT lt_eban_all INTO data(ls_eban).
***      APPEND INITIAL LINE TO gt_eban ASSIGNING field-symbol(<lfs_eban>).
***      MOVE-CORRESPONDING ls_eban TO <lfs_eban>.
***      DELETE TABLE lt_eban_all FROM ls_eban.
***      lv_counter = lv_counter + 1.
***      IF lv_counter = lv_max.
***        EXIT.
***      ENDIF.
***    ENDLOOP.
***    lv_counter = 0.
***    DESCRIBE TABLE lt_eban_all LINES lv_registros.
***
***    LOOP AT gt_data_lake INTO gs_data_lake.
***
***      lv_tab = gs_data_lake-tabname.
***      lv_tab = gs_data_lake-tabname.
***      PERFORM get_metadata_columns USING i_out i_alias.
***      CLEAR lr_itab.
***      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***      ASSIGN lr_itab->* TO <lt_tab>.
***      REFRESH :lt_rfc_db_fld,lt_data.
***      CLEAR: ls_data.
***
***      CHECK gv_error = abap_false.
***
***      DATA w_meta TYPE zonst_rfc_db_fld.
***      DATA w_data TYPE rfc_db_fld.
***      LOOP AT gs_metadata-metadata INTO w_meta.
***        MOVE-CORRESPONDING w_meta TO w_data.
***        APPEND w_data TO lt_rfc_db_fld.
***      ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***      PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***      DESCRIBE TABLE gt_eban LINES lv_lines.
***      CHECK lv_lines > 0.
***
***      data(lv_kschl) = gs_data_lake-mestyp.
***      REFRESH <lt_tab>.
***
***      CASE gs_data_lake-priority.
***        WHEN c_main.
****          <lt_tab> = gt_eban[].
***          SELECT (lv_fields)   INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_eban WHERE banfn = gt_eban-banfn.
***        WHEN c_secondary.
***          REFRESH :<lt_tab>.
****          SELECT *  FROM (gs_data_lake-tabname) INTO TABLE <lt_tab>  FOR ALL ENTRIES IN gt_eban WHERE banfn = gt_eban-banfn.
***          SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_eban WHERE banfn = gt_eban-banfn .
***        WHEN c_pricing.
***          REFRESH :<lt_tab>.
***        WHEN c_customer.
***          REFRESH :<lt_tab>.
***        WHEN c_address.
***          REFRESH :<lt_tab>.
***        WHEN c_flow.
***
***      ENDCASE.
***
***      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***        IF i_alias = abap_true.
***          CALL METHOD zoncl_json_document=>create_with_data_alias
***            EXPORTING
***              data          = <lt_tab>
***              alias         = gt_columns[]
***              table         = gs_data_lake-tabname
***            RECEIVING
***              json_document = json_data.
***        ELSE.
***          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***        ENDIF.
***        ls_datas-data   = json_data->get_json( ).
***        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***          APPEND gs_metadata TO gt_metadata.
***          CLEAR  gs_data.
***          APPEND ls_datas-data TO gs_data-data[].
***          APPEND gs_data TO gt_data.
***        ENDIF.
***      ENDIF.
***
**** Send the json
****      IF lines( gt_data ) > 0.
****        json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
****        json_doc->reformat_data( EXPORTING i_change = gv_change CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
****        lv_size = json_doc->get_json_size( ).
****        IF lv_size > 9000000.
****          WRITE: / 'JSON SIZE EXCEED - NOT SENT', lv_size.
****        ELSE.
****          FORMAT COLOR 3.
****          CLEAR lv_key.
****          LOOP AT gt_eban INTO ls_eban.
****            CONCATENATE lv_key ls_eban-banfn INTO lv_key SEPARATED BY space.
****          ENDLOOP.
****          WRITE: / 'Table: ', gs_data_lake-tabname, 'Documents: ', lv_key.
****          json_doc->send_json( ).
****        ENDIF.
****      ENDIF.
***      IF lines( gt_data ) = 0.
***        LOOP AT gt_eban INTO ls_eban.
***          ls_return-type   = c_warning.
***          ls_return-id     = c_zon_cl_dl.
***          ls_return-number = '001'.
***          ls_return-message_v1 = gs_data_lake-tabname.
***          ls_return-message_v2 = ls_eban-banfn.
***          APPEND ls_return TO lt_return.
***        ENDLOOP.
***      ELSE.
***        json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
***        IF gs_data_lake-synch = '-' OR
***           gs_data_lake-last_update > gs_data_lake-last_synch.
***          gv_change = 'X'.
***          gs_data_lake-last_synch = sy-datum.
***          gs_data_lake-synch = 'X'.
***        ELSE.
***          CLEAR gv_change.
***        ENDIF.
***
***        json_doc->reformat_data( EXPORTING i_change = gv_change CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
***        lv_size = json_doc->get_json_size( ).
***        IF lv_size > 9000000.
***          WRITE: / 'JSON SIZE EXCEED - NOT SENT', lv_size.
***        ELSE.
***          FORMAT COLOR 3.
***          CLEAR lv_key.
***          LOOP AT gt_eban INTO ls_eban.
***            CONCATENATE lv_key ls_eban-banfn INTO lv_key SEPARATED BY space.
***          ENDLOOP.
***          WRITE: / 'Table: ', gs_data_lake-tabname, 'Documents: ', lv_key.
***
***          CALL METHOD json_doc->send_json_http_con
***            EXPORTING
***              i_dest     = i_dest
***            IMPORTING
***              e_return   = lv_return
***            receiving
***              e_response = lv_response.
***
***
***          LOOP AT gt_eban INTO ls_eban.
***            IF lv_response CS 'errorCode":0'.
***              ls_return-type   = c_succ.
***              ls_return-id     = c_zon_cl_dl.
***              ls_return-number = '002'.
***            ELSE.
***              ls_return-type   = c_error.
***              ls_return-id     = c_zon_cl_dl.
***              ls_return-number = '000'.
***              ls_return-message = lv_response.
***            ENDIF.
***            ls_return-message_v1 = gs_data_lake-tabname.
***            ls_return-message_v2 = ls_eban-banfn.
***            APPEND ls_return TO lt_return.
***          ENDLOOP.
***
***          IF gv_change = 'X'.
***            UPDATE zonta_data_lake FROM gs_data_lake.
***            COMMIT WORK.
***          ENDIF.
***        ENDIF.
***      ENDIF.
***
***
***
***      CLEAR gs_metadata.
***      REFRESH gt_metadata[].
***      REFRESH gt_data[].
***      FREE json_data.
***      FREE json_doc.
***    ENDLOOP.
***
***  ENDWHILE.
***ENDFORM.  "get_metadata_size_pr
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SIZE_COL
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_size_col  TABLES t_so      TYPE zon_trsdsselopt
***                                   t_vbeln   TYPE zon_trsdsselopt
***                                   t_auart   TYPE zon_trsdsselopt
***                                   t_vbelnd  TYPE zon_trsdsselopt
***                                   t_fkart   TYPE zon_trsdsselopt
***                                   t_vbelnf  TYPE zon_trsdsselopt
***                                   t_lfart   TYPE zon_trsdsselopt
***                             USING i_obj     TYPE zonta_data_lake
***                                   i_kschl
***                                   i_conf    TYPE zonta_cust_dl
***                                   i_out     TYPE c
***                                   i_par     TYPE cdobjectcl
***                                   i_log     TYPE c
***                                   i_dest    TYPE rfcdest
***                                   i_alias   TYPE boolean
***                          CHANGING e_size    TYPE zonde_num30
***                                   e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_vbak_all   TYPE STANDARD TABLE OF vbak,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lv_records    TYPE zonde_num30,
***        ls_vbelnf     TYPE rsdsselopt.
***
***
***  DATA: rl_vbeln TYPE RANGE OF vbeln.
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  DATA:
***    lv_offset    TYPE i,
***    lv_limit     TYPE i,
***    lv_norecords TYPE i.
***
***  DATA: lr_kschl   TYPE RANGE OF kschl,
***        lw_kschl_r LIKE LINE OF lr_kschl,
***        lw_param   TYPE zonta_dl_param.
***
***  REFRESH: gr_parvws, gr_parvwf.
***
***  gw_parvw_r-sign   = 'I'.
***  gw_parvw_r-option = 'EQ'.
***  SELECT *
***    FROM zonta_dl_param
***    INTO gw_param
***    WHERE name = 'VBPA_PARVW_VBAK'.
***    gw_parvw_r-low = gw_param-low.
***    APPEND gw_parvw_r TO gr_parvws.
***  ENDSELECT.
***
***  gw_parvw_r-sign   = 'I'.
***  gw_parvw_r-option = 'EQ'.
***  SELECT *
***    FROM zonta_dl_param
***    INTO gw_param
***    WHERE name = 'VBPA_PARVW_VBRK'.
***    gw_parvw_r-low = gw_param-low.
***    APPEND gw_parvw_r TO gr_parvwf.
***  ENDSELECT.
***
*****get price cond from parameter's table
***  lw_kschl_r-sign   = 'I'.
***  lw_kschl_r-option = 'EQ'.
***  SELECT *
***    FROM zonta_dl_param
***    INTO lw_param
***    WHERE name = 'KONV_PRICE_COND'.
***    lw_kschl_r-low = lw_param-low.
***    APPEND lw_kschl_r TO lr_kschl.
***  ENDSELECT.
***
***  IF i_conf-cdobjcl = 'INVOIC' AND i_par = 'INVOIC'.
***    PERFORM get_metadata_size_inv TABLES t_so t_vbelnf t_lfart  USING i_obj i_obj-mestyp  i_conf i_out i_log i_dest i_alias e_size e_records.
***  ELSEIF i_conf-cdobjcl = 'LIKP' AND i_par = 'LIKP'.
***    PERFORM get_metadata_size_del TABLES t_so t_vbelnd t_fkart  USING i_obj i_obj-mestyp  i_conf i_out i_log i_dest i_alias e_size e_records.
***  ELSE.
***    lv_max = i_conf-no_registros.
***    REFRESH gt_columns.
***
***    SELECT *
***      INTO  TABLE gt_data_lake
***      FROM  zonta_data_lake
***      WHERE cdobjcl = i_conf-cdobjcl
***        AND mestyp  = i_conf-mestyp.
***
***    SORT gt_data_lake BY priority.
***    IF lines( gt_data_lake ) > 0.
***      SELECT *
***        INTO TABLE gt_columns
***        FROM zonta_dl_columns
***        FOR ALL ENTRIES IN gt_data_lake
***        WHERE tabname = gt_data_lake-tabname.
***      SORT gt_columns BY tabname fldname.
***    ENDIF.
***
***
***    DATA: lv_counter TYPE i.
***    IF NOT t_vbeln[] IS INITIAL.
***      SELECT *  FROM vbak into table gt_vbak WHERE vbeln IN t_vbeln[] ORDER BY vbeln ASCENDING .
***    ELSEIF NOT t_so[] IS INITIAL.
***      SELECT * into table gt_vbak  FROM vbak WHERE erdat IN t_so[] ORDER BY vbeln ASCENDING .
***    ENDIF.
***
***    data(t_vbelnn) = t_vbeln[].
***    IF NOT t_vbelnf[] IS INITIAL.
***      SELECT vbelv, vbeln
***         into table data(lt_invoice)
***         from vbfa
***         where   vbeln in t_vbelnf
***           and   vbtyp_n = 'M'
***           and ( vbtyp_v = 'C' or vbtyp_v = 'I').
***        IF sy-subrc = 0.
***          SELECT * INTO TABLE gt_vbak FROM vbak FOR ALL ENTRIES IN lt_invoice WHERE vbeln = lt_invoice-vbelv .
***          SORT gt_vbak BY vbeln.
***          SORT lt_invoice BY vbelv.
***          DELETE ADJACENT DUPLICATES FROM lt_invoice COMPARING vbelv.
***          ls_vbelnf-sign = 'I'.
***          ls_vbelnf-option = 'EQ'.
***          LOOP AT lt_invoice INTO data(ls_invoice).
***            ls_vbelnf-low = ls_invoice-vbelv.
***            APPEND ls_vbelnf TO t_vbelnn.
***          ENDLOOP.
***        ENDIF.
***      ENDIF.
***
***      CLEAR lv_norecords.
***      DESCRIBE TABLE gt_vbak LINES lv_norecords.
***
***      lv_offset    = 0.
***      lv_limit     = 100.
***
***      CHECK lv_norecords > 0.
***      WHILE lv_offset <= lv_norecords .
***        READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
***        IF sy-subrc = 0.
***          CASE gs_data_lake-mestyp.
***            WHEN c_kschl_p   "Sales order
***              OR c_kschl_d   "Delivery
***              OR c_kschl_f.  "Invoice
***********************************+ SALES
***              lv_tab = gs_data_lake-tabname.
***              REFRESH :lt_rfc_db_fld,lt_data.
***              CLEAR: ls_data.
***              REFRESH gt_vbak[].
***              IF NOT t_vbelnn[] IS INITIAL.
***                SELECT * into table gt_vbak offset lv_offset up to lv_limit rows FROM vbak WHERE vbeln IN t_vbelnn[] ORDER BY vbeln ASCENDING .
***              ELSEIF NOT t_so[] IS INITIAL.
***                SELECT * into table gt_vbak offset lv_offset up to lv_limit rows FROM vbak WHERE erdat IN t_so[] ORDER BY vbeln ASCENDING .
***              ENDIF.
***
***              DELETE gt_vbak WHERE vbeln NOT IN t_vbelnn[].
***              DELETE gt_vbak WHERE erdat NOT IN t_so[].
***              DELETE gt_vbak WHERE auart NOT IN t_auart[].
***
***              IF lines( gt_vbak ) = 0.
***                gv_error = abap_true.
***              ENDIF.
***
***              CHECK gv_error = abap_false.
***              IF gs_data_lake-mestyp = c_kschl_d.   "Delivery
***                IF lines( gt_vbak ) > 0.
***                  SELECT vbelv vbeln
***                    into table data(lt_delivery)
***                    from vbfa
***                    for all entries in gt_vbak
***                    where   vbelv = gt_vbak-vbeln
***                      and   vbtyp_n = 'J'
***                      and ( vbtyp_v = 'C' or vbtyp_v = 'I' ).
***
***
***                    SELECT vbelv, vbeln
***                      appending table lt_delivery
***                      from vbfa
***                      for all entries in gt_vbak
***                      where   vbelv = gt_vbak-vbeln
***                        and   vbtyp_n = 'T'
***                        and   vbtyp_v = 'H'.
***
***                    ENDIF.
***                  ENDIF.
***                  IF gs_data_lake-mestyp = c_kschl_f.  "Invoice
***                    IF lines( gt_vbak ) > 0.
***                      SELECT vbelv vbeln
***                        into table lt_invoice
***                        from vbfa
***                        for all entries in gt_vbak
***                        where   vbelv = gt_vbak-vbeln
***                          and   vbtyp_n = 'M'
***                          and ( vbtyp_v = 'C' or vbtyp_v = 'I').
***
***                        SELECT vbelv vbeln
***                          into table lt_delivery
***                          from vbfa
***                          for all entries in gt_vbak
***                          where   vbelv = gt_vbak-vbeln
***                            and   vbtyp_n = 'J'
***                            and ( vbtyp_v = 'C' or vbtyp_v = 'I').
***
***                          IF sy-subrc = 0.
***                            SELECT vbelv vbeln
***                              into table lt_invoice
***                              from vbfa
***                              for all entries in lt_delivery
***                              where vbelv = lt_delivery-vbeln
***                                and vbtyp_n = 'M'
***                                and vbtyp_v = 'J'.
***                            ENDIF.
***
**** Credit memos
***                            SELECT vbelv vbeln
***                              appending table lt_invoice
***                              from vbfa
***                              for all entries in gt_vbak
***                              where   vbelv = gt_vbak-vbeln
***                                and ( vbtyp_n = 'R' or vbtyp_n = 'O' )  "invoice
***                                and ( vbtyp_v = 'H').
***
***                              SELECT vbelv vbeln
***                                appending table lt_delivery
***                                from vbfa
***                                for all entries in gt_vbak
***                                where   vbelv = gt_vbak-vbeln
***                                  and   vbtyp_n = 'T'     "delivery
***                                  and ( vbtyp_v = 'H').
***
***                                IF sy-subrc = 0.
***                                  SELECT vbelv vbeln
***                                    appending table lt_invoice
***                                    from vbfa
***                                    for all entries in lt_delivery
***                                    where vbelv = lt_delivery-vbeln
***                                      and ( vbtyp_n = 'R' or vbtyp_n = 'O' )  "invoice
***                                      and   vbtyp_v = 'T'.  "delivery
***                                  ENDIF.
***
***                                ENDIF.
***                              ENDIF.
***                          ENDCASE.
***                        ENDIF.
***
***                        lt_vbak_all[] = gt_vbak[].
***                        DESCRIBE TABLE lt_vbak_all LINES data(lv_totall).
***                        lv_registros = lv_totall.
***
***                        CHECK gv_error = abap_false.
***
***                        WHILE lv_registros > 0 .
***
****        CHECK gv_error = abap_false.
***                          DESCRIBE TABLE lt_vbak_all LINES lv_totall.
***                          lv_registros = lv_totall.
***
***                          REFRESH gt_vbak[].
***                          REFRESH gt_likp[].
***                          REFRESH gt_vbrk[].
***
***                          LOOP AT lt_vbak_all INTO data(ls_vbak).
***                            APPEND INITIAL LINE TO gt_vbak ASSIGNING field-symbol(<lfs_vbak>).
***                            MOVE-CORRESPONDING ls_vbak TO <lfs_vbak>.
***                            DELETE TABLE lt_vbak_all FROM ls_vbak.
***                            lv_counter = lv_counter + 1.
***                            IF lv_counter = lv_max.
***                              EXIT.
***                            ENDIF.
***                          ENDLOOP.
***                          lv_counter = 0.
***                          DESCRIBE TABLE lt_vbak_all LINES lv_registros.
***
***                          LOOP AT gt_data_lake INTO gs_data_lake.
***
***                            lv_tab = gs_data_lake-tabname.
***
***                            PERFORM get_metadata_columns USING i_out i_alias.
***                            CLEAR lr_itab.
***                            CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***                            ASSIGN lr_itab->* TO <lt_tab>.
***                            REFRESH :lt_rfc_db_fld,lt_data.
***                            CLEAR: ls_data.
***
***                            DATA w_meta TYPE zonst_rfc_db_fld.
***                            DATA w_data TYPE rfc_db_fld.
***                            LOOP AT gs_metadata-metadata INTO w_meta.
***                              MOVE-CORRESPONDING w_meta TO w_data.
***                              APPEND w_data TO lt_rfc_db_fld.
***                            ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***
***                            PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***                            DESCRIBE TABLE gt_vbak LINES lv_lines.
***                            CHECK lv_lines > 0.
***
***                            data(lv_kschl) = gs_data_lake-mestyp.
***                            REFRESH <lt_tab>.
***
***                            CASE lv_kschl.
***                              WHEN c_kschl_p.  "Sales order
***********************************+ SALES
***                                CASE gs_data_lake-priority.
***                                  WHEN c_main.
***                                    SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln  .
***                                  WHEN c_secondary.
***                                    REFRESH :<lt_tab>.
***                                    SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln .
***                                    IF gs_data_lake-tabname = 'VBPA'.
***                                      SELECT * INTO CORRESPONDING FIELDS of TABLE gt_vbpa FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln AND parvw IN gr_parvws .
***                                    ENDIF.
***                                  WHEN c_pricing.
***                                    REFRESH :<lt_tab>.
***                                    SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE knumv = gt_vbak-knumv AND kschl IN lr_kschl .
***                                  WHEN c_customer.
***                                    REFRESH :<lt_tab>.
***                                    IF lines( gt_vbpa ) > 0.
***                                      SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab>  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbpa WHERE kunnr = gt_vbpa-kunnr  .
***                                      SELECT *  FROM (gs_data_lake-tabname) INTO TABLE gt_kna1  FOR ALL ENTRIES IN gt_vbpa WHERE kunnr = gt_vbpa-kunnr.
***                                    ENDIF.
***                                  WHEN c_address.
***                                    REFRESH :<lt_tab>.
***                                    IF lines( gt_vbpa ) > 0.
***                                      SELECT * FROM kna1 INTO TABLE gt_kna1 FOR ALL ENTRIES IN gt_vbpa WHERE kunnr = gt_vbpa-kunnr.
***                                      IF sy-subrc = 0.
***                                        SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_kna1 WHERE addrnumber = gt_kna1-adrnr  .
***                                      ENDIF.
***                                      SELECT (lv_fields)  APPENDING CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbpa WHERE addrnumber = gt_vbpa-adrnr .
***                                    ENDIF.
***                                  WHEN c_special.
***                                    REFRESH :<lt_tab>.
***                                    IF lines( gt_vbak ) > 0.
***                                      PERFORM fill_vbak_special  TABLES   gt_vbak
***                                                                          <lt_tab>.
***                                    ENDIF.
***                                  WHEN c_flow.
***                                    REFRESH :<lt_tab>.
***                                    IF lines( gt_vbak ) > 0.
***                                      SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbak WHERE vbeln = gt_vbak-vbeln  .
***                                    ENDIF.
***                                ENDCASE.
***********************************+ SALES
***
***********************************+ DELIVERY
***                              WHEN c_kschl_d.  "Outbound delivery
***                                CASE gs_data_lake-priority.
***                                  WHEN c_main.
***                                    CLEAR gv_error_no_data.
***                                    REFRESH :<lt_tab>.
***                                    IF lines( gt_vbak ) > 0.
***                                      rl_vbeln = value #( FOR sl_vbak IN gt_vbak (   SIGN = 'I'
***                                                                                   OPTION = 'EQ'
***                                                                                      LOW = sl_vbak-vbeln ) ).
***                                      data(lt_delivery_tmp) = lt_delivery[].
***                                      DELETE lt_delivery_tmp WHERE vbelv NOT IN rl_vbeln[].
***
***                                      IF lines( lt_delivery_tmp ) > 0.
***                                        SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN lt_delivery_tmp WHERE vbeln = lt_delivery_tmp-vbeln  INTO CORRESPONDING FIELDS of TABLE <lt_tab>  .
***                                        SELECT *  FROM (gs_data_lake-tabname) INTO TABLE gt_likp FOR ALL ENTRIES IN lt_delivery_tmp  WHERE vbeln = lt_delivery_tmp-vbeln.
***                                      ENDIF.
***                                    ENDIF.
***
***                                    IF lines( gt_likp ) = 0.
***                                      gv_error_no_data = abap_true.
***                                    ENDIF.
***
***                                  WHEN c_secondary.
***                                    REFRESH :<lt_tab>.
***                                    IF lines( gt_likp ) = 0.
***                                      gv_error_no_data = abap_true.
***                                    ELSE.
***                                      SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab>   FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE vbeln = gt_likp-vbeln .
***                                    ENDIF.
***                                ENDCASE.
***********************************+ DELIVERY
***
***********************************+ INVOICE
***
***                              WHEN c_kschl_f.  "Invoice
***                                CASE gs_data_lake-priority.
***                                  WHEN c_main.
***                                    REFRESH :<lt_tab>.
***                                    CLEAR gv_error_no_data.
***                                    IF lines( gt_vbak ) > 0.
***                                      rl_vbeln = value #( FOR sl_vbak IN gt_vbak (   SIGN = 'I'
***                                                                                   OPTION = 'EQ'
***                                                                                      LOW = sl_vbak-vbeln ) ).
***                                      data(lt_inv_tmp) = lt_invoice[].
***                                      DELETE lt_inv_tmp WHERE vbelv NOT IN rl_vbeln[].
***
***                                      IF lines( lt_inv_tmp ) = 0.
***
***                                        data(lt_delivery_tmp1) = lt_delivery[].
***                                        DELETE lt_delivery_tmp1 WHERE vbelv NOT IN rl_vbeln[].
***                                        REFRESH rl_vbeln.
***                                        rl_vbeln = value #( FOR sl_del IN lt_delivery_tmp1 (   SIGN = 'I'
***                                                                                             OPTION = 'EQ'
***                                                                                                LOW = sl_del-vbeln ) ).
***                                        lt_inv_tmp[] = lt_invoice[].
***                                        DELETE lt_inv_tmp WHERE vbelv NOT IN rl_vbeln[].
***                                      ENDIF.
***
***                                      IF lines( lt_inv_tmp ) > 0.
***                                        SELECT *  FROM (gs_data_lake-tabname) INTO TABLE gt_vbrk FOR ALL ENTRIES IN lt_inv_tmp  WHERE vbeln = lt_inv_tmp-vbeln.
***                                        SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab>   FROM (gs_data_lake-tabname)  FOR ALL ENTRIES IN lt_inv_tmp  WHERE vbeln = lt_inv_tmp-vbeln .
***                                      ENDIF.
***                                    ENDIF.
***
***                                    IF lines( gt_vbrk ) = 0.
***                                      gv_error_no_data = abap_true.
***                                    ENDIF.
***
***                                  WHEN c_secondary.
***                                    REFRESH :<lt_tab>.
***                                    IF lines( gt_vbrk ) = 0.
***                                      gv_error_no_data = abap_true.
***                                    ELSE.
***                                      SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab>   FROM (gs_data_lake-tabname)  FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln .
***                                      IF gs_data_lake-tabname = 'VBPA'.
***                                        REFRESH :<lt_tab>.
***                                        SELECT *  INTO CORRESPONDING FIELDS of TABLE <lt_tab> FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln AND parvw IN gr_parvwf.
***                                      ENDIF.
***
***                                    ENDIF.
***                                ENDCASE.
***********************************+ INVOICE
***
***                              WHEN OTHERS.
***
***
***                            ENDCASE.
***
***                            IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***                              IF i_alias = abap_true.
***                                CALL METHOD zoncl_json_document=>create_with_data_alias
***                                  EXPORTING
***                                    data          = <lt_tab>
***                                    alias         = gt_columns[]
***                                    table         = gs_data_lake-tabname
***                                  RECEIVING
***                                    json_document = json_data.
***                              ELSE.
***                                json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***                              ENDIF.
***                              ls_datas-data   = json_data->get_json( ).
***                              IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***                                APPEND gs_metadata TO gt_metadata.
***                                CLEAR  gs_data.
***                                APPEND ls_datas-data TO gs_data-data[].
***                                APPEND gs_data TO gt_data.
***                              ENDIF.
***                            ENDIF.
***
**** Send the json
***                            REFRESH gt_key.
***                            LOOP AT gt_vbak INTO ls_vbak.
***                              gs_key-key = ls_vbak-vbeln.
***                              APPEND gs_key TO gt_key.
***                            ENDLOOP.
***                            CLEAR: lv_size, lv_records.
***                            PERFORM send_json_with_log USING i_conf i_dest i_alias
***                                                    CHANGING lv_size lv_records.
***
***                            gv_size    = gv_size + lv_size.
***                            gv_records = gv_records + lv_records.
***                            CLEAR gs_metadata.
***                            REFRESH gt_metadata[].
***                            REFRESH gt_data[].
***                            FREE json_data.
***                            FREE json_doc.
****          DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***                          ENDLOOP.
***
***                        ENDWHILE.
***                        lv_offset = lv_offset + lv_limit.
***                        REFRESH: lt_delivery[], lt_invoice[], gt_vbak[], gt_vbpa[], gt_vbrk[], gt_likp[].
***
***                      ENDWHILE.
***
***                      PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***                      REFRESH gt_return.
***                      e_size = gv_size.
***                      e_records = gv_records.
****    CLEAR: gv_size, gv_records.
***                    ENDIF.
***                  ENDFORM.                    "get_metadata_size_col
***
***
***
***
****&---------------------------------------------------------------------*
****&      Form  RFC_READ_TABLE_COLUMNS
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM rfc_read_table_columns USING i_out p_alias.
***  CONSTANTS: c_comilla TYPE c VALUE '"',
***             c_sign1   TYPE c VALUE '¿',
***             c_sign2   TYPE c VALUE '?'.
***
***  DATA :lt_options    TYPE TABLE OF   zonst_rfc_db_fld,
***        lt_fields     TYPE TABLE OF  zonst_rfc_db_fld,
***        ls_fields     TYPE  zonst_rfc_db_fld,
***        lt_fields_al  TYPE TABLE OF  zonst_rfc_db_fld,
***        ls_fields_al  TYPE  zonst_rfc_db_fld,
***        lt_data       TYPE TABLE OF  tab512,
***        ls_data       TYPE  tab512,
***        lt_dfies_tab  TYPE TABLE OF   dfies,
***        ls_dfies_tab  TYPE  dfies,
***        lt_fieldsn    TYPE STANDARD TABLE OF dbfield,
***        ls_fieldsn    TYPE dbfield,
***        ls_ifc_all    TYPE ty_ifc,
***        ls_components TYPE abap_component_tab.
***
***  DATA : ls_tab   TYPE dd02l,
***         lo_type  TYPE REF TO cl_abap_typedescr,
***         lo_struc TYPE REF TO cl_abap_structdescr,
***         lt_comp  TYPE abap_compdescr_tab,
***         ls_comp  TYPE  abap_compdescr,
***         lo_grid  TYPE REF TO cl_gui_alv_grid,
***         lt_fcat  TYPE lvc_t_fcat,
***         ls_fcat  TYPE lvc_s_fcat.
***  DATA : dr_tab TYPE REF TO data.
***  FIELD-SYMBOLS : <fs_tab> TYPE STANDARD TABLE.
***
***  REFRESH : lt_options,lt_fields, lt_data, lt_fieldsn.
***  CLEAR:ls_data,gs_metadata, ls_fieldsn, gs_metadata_alias.
***
***  REFRESH gt_ifc.
***  SORT gt_metadata_all BY table.
***  data(lt_columns) = gt_columns[].
***  DELETE lt_columns WHERE tabname NE gs_data_lake-tabname.
***  SORT lt_columns BY tabname fldname alias_fldname.
***
***  SELECT SINGLE alias_name
***    INTO  data(lv_alias_table)
***    FROM  zonta_dl_alias
***    WHERE tabname = gs_data_lake-tabname.
***  IF sy-subrc NE 0.
***    lv_alias_table = gs_data_lake-tabname.
***  ENDIF.
***
***  READ TABLE gt_metadata_all INTO data(ls_metadata_all) WITH KEY table = gs_data_lake-tabname.
***  IF sy-subrc NE 0.
***    CALL FUNCTION 'DDIF_FIELDINFO_GET'
***      EXPORTING
***        tabname        = gs_data_lake-tabname
***        langu          = sy-langu
***      TABLES
***        dfies_tab      = lt_dfies_tab
***      EXCEPTIONS
***        not_found      = 1
***        internal_error = 2
***        OTHERS         = 3.
***    IF sy-subrc <> 0.
***    ELSE.
***      IF lines( lt_columns ) = 0.
***        SORT lt_fieldsn BY name.
***        LOOP AT  lt_dfies_tab INTO ls_dfies_tab .
***          APPEND INITIAL LINE TO gt_columns ASSIGNING field-symbol(<lfs_col>).
***          MOVE ls_dfies_tab-lfieldname TO <lfs_col>-fldname.
***          MOVE gs_data_lake-tabname TO <lfs_col>-tabname.
***
***          MOVE-CORRESPONDING ls_dfies_tab  TO ls_fields.
***
***          ls_fields-length =  ls_dfies_tab-leng.
*****        Mapping data string or data SAP
***          IF i_out IS INITIAL.
***            i_out = 'S'.
***          ENDIF.
****         String type
***          IF i_out = 'S'.
***            ls_fields-type =  ls_dfies_tab-datatype.
****        SAP type
***          ELSE.
***            ls_fields-type =  ls_dfies_tab-inttype.
***          ENDIF.
***          IF ls_fields-type = 'e' OR ls_fields-type = 'E'.
***            ls_dfies_tab-inttype = 'C'.
***            ls_dfies_tab-intlen  = ls_dfies_tab-outputlen.
***          ENDIF.
***
***          REPLACE ALL OCCURRENCES OF c_comilla IN ls_fields-fieldtext WITH space.
***          REPLACE ALL OCCURRENCES OF c_sign1  IN ls_fields-fieldtext WITH space.
***          REPLACE ALL OCCURRENCES OF c_sign2  IN ls_fields-fieldtext WITH space.
***
***          IF p_alias = abap_true.
***            ls_fields_al = ls_fields.
***            READ TABLE lt_columns INTO data(ls_colu) WITH KEY tabname = gs_data_lake-tabname
***                                                              fldname = ls_dfies_tab-lfieldname BINARY SEARCH.
***            IF sy-subrc = 0 AND ls_colu-alias_fldname IS NOT INITIAL.
***              ls_fields_al-fieldname = ls_colu-alias_fldname.
***            ENDIF.
***            APPEND ls_fields_al TO lt_fields_al.
***          ENDIF.
***
***          APPEND ls_fields TO lt_fields.
***
***          CLEAR:ls_fields .
***
***          CLEAR gs_xfc.
***          gs_xfc-fieldname = ls_dfies_tab-lfieldname .
***          MOVE-CORRESPONDING ls_dfies_tab TO gs_xfc.
***          APPEND gs_xfc TO gt_ifc.
***        ENDLOOP.
***
***      ELSE.
***        SORT lt_fieldsn BY name.
***        LOOP AT  lt_dfies_tab INTO ls_dfies_tab .
***          IF ls_dfies_tab-keyflag = abap_false.
***            READ TABLE lt_columns TRANSPORTING NO FIELDS WITH KEY fldname =  ls_dfies_tab-lfieldname BINARY SEARCH.
***            IF sy-subrc NE 0.
***              CONTINUE.
***            ENDIF.
***          ELSE.
***            READ TABLE gt_columns TRANSPORTING NO FIELDS WITH KEY tabname = gs_data_lake-tabname fldname =  ls_dfies_tab-lfieldname BINARY SEARCH.
***            IF sy-subrc NE 0.
***              APPEND INITIAL LINE TO gt_columns ASSIGNING field-symbol(<lfs_colu>).
***
***              <lfs_colu>-tabname = gs_data_lake-tabname.
***              <lfs_colu>-fldname = ls_dfies_tab-lfieldname.
***              SORT gt_columns BY tabname fldname.
***            ENDIF.
***          ENDIF.
***
***          MOVE-CORRESPONDING ls_dfies_tab  TO ls_fields.
***          ls_fields-length =  ls_dfies_tab-leng.
***
***
*****        Mapping data string or data SAP
***          IF i_out IS INITIAL.
***            i_out = 'S'.
***          ENDIF.
****         String type
***          IF i_out = 'S'.
***            ls_fields-type =  ls_dfies_tab-datatype.
****         SAP type
***          ELSE.
***            ls_fields-type =  ls_dfies_tab-inttype.
***          ENDIF.
***
***          IF ls_fields-type = 'e' OR ls_fields-type = 'E'.
***            ls_dfies_tab-inttype = 'C'.
***            ls_dfies_tab-intlen  = ls_dfies_tab-outputlen.
***          ENDIF.
***          REPLACE ALL OCCURRENCES OF c_comilla IN ls_fields-fieldtext WITH space.
***          REPLACE ALL OCCURRENCES OF c_sign1  IN ls_fields-fieldtext WITH space.
***          REPLACE ALL OCCURRENCES OF c_sign2  IN ls_fields-fieldtext WITH space.
***
***          IF p_alias = abap_true.
***            ls_fields_al = ls_fields.
***            READ TABLE lt_columns INTO ls_colu WITH KEY tabname = gs_data_lake-tabname
***                                                        fldname = ls_dfies_tab-lfieldname BINARY SEARCH.
***            IF sy-subrc = 0 AND ls_colu-alias_fldname IS NOT INITIAL.
***              ls_fields_al-fieldname = ls_colu-alias_fldname.
***            ENDIF.
***            APPEND ls_fields_al TO lt_fields_al.
***          ENDIF.
***
***          APPEND ls_fields TO lt_fields.
***          CLEAR:ls_fields .
***
***          CLEAR gs_xfc.
***          gs_xfc-fieldname = ls_dfies_tab-lfieldname .
***          MOVE-CORRESPONDING ls_dfies_tab TO gs_xfc.
***          APPEND gs_xfc TO gt_ifc.
***        ENDLOOP.
***      ENDIF.
***    ENDIF.
***
***    IF p_alias = abap_true.
***      gs_metadata_alias-table = lv_alias_table.
***      gs_metadata_alias-metadata =  lt_fields_al.
***      APPEND gs_metadata_alias TO gt_metadata_alias_all.
***    ENDIF.
***    gs_metadata-table = gs_data_lake-tabname.
***    gs_metadata-metadata =  lt_fields.
***    APPEND gs_metadata TO gt_metadata_all.
***
***    ls_ifc_all-tabname = gs_data_lake-tabname.
***    ls_ifc_all-table   = gt_ifc.
***    APPEND ls_ifc_all TO gt_ifc_all.
***  ELSE.
***    IF p_alias = abap_true.
***      READ TABLE gt_metadata_alias_all INTO data(ls_metadata_alias_all) WITH KEY table = lv_alias_table.
***      IF sy-subrc = 0.
***        gs_metadata_alias-table = lv_alias_table.
***        gs_metadata_alias-metadata =  ls_metadata_alias_all-metadata.
***      ENDIF.
***    ENDIF.
***
***    gs_metadata-table = gs_data_lake-tabname.
***    gs_metadata-metadata =  ls_metadata_all-metadata.
***
***    READ TABLE gt_ifc_all INTO ls_ifc_all WITH KEY tabname = gs_data_lake-tabname.
***    IF sy-subrc = 0.
***      gt_ifc[] = ls_ifc_all-table.
***    ENDIF.
***  ENDIF.
***
***ENDFORM.                    "rfc_read_table_columns
***
****&---------------------------------------------------------------------*
****& Form get_fields_clause
****&---------------------------------------------------------------------*
****& text
****&---------------------------------------------------------------------*
****& -->  p1        text
****& <--  p2        text
****&---------------------------------------------------------------------*
***FORM get_fields_clause USING    p_table
***                       CHANGING p_fields.
***
***
***  CONSTANTS: c_coma TYPE c      VALUE ','.
***
***  CLEAR p_fields.
***  LOOP AT gt_columns INTO data(ls_columns) WHERE tabname = p_table.
***    CONCATENATE p_fields ls_columns-fldname INTO p_fields SEPARATED BY c_coma.
***  ENDLOOP.
***
***  SHIFT p_fields BY 1 PLACES.
***
***ENDFORM.                    "get_fields_clause
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SIZE_DEL
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_size_del  TABLES t_so      TYPE zon_trsdsselopt
***                                   t_vbeln   TYPE zon_trsdsselopt
***                                   t_lfart   TYPE zon_trsdsselopt
***                             USING i_obj     TYPE zonta_data_lake
***                                   i_kschl
***                                   i_conf    TYPE zonta_cust_dl
***                                   i_out     TYPE c
***                                   i_log     TYPE c
***                                   i_dest    TYPE rfcdest
***                                   i_alias   TYPE boolean
***                          CHANGING e_size    TYPE zonde_num30
***                                   e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_likp_all   TYPE STANDARD TABLE OF likp,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lt_return     TYPE zontt_bapiret2_t,
***        ls_return     TYPE zonst_bapiret2,
***        lv_response   TYPE string,
***        lv_records    TYPE zonde_num30.
***
***
***  DATA: rl_vbeln TYPE RANGE OF vbeln.
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  DATA: lv_offset    TYPE i,
***        lv_limit     TYPE i,
***        lv_norecords TYPE i.
***
***  lv_max = i_conf-no_registros.
***  REFRESH gt_columns.
***
***  SELECT *
***    INTO  TABLE gt_data_lake
***    FROM  zonta_data_lake
***    WHERE cdobjcl = i_conf-cdobjcl
***      AND mestyp  = i_conf-mestyp.
***
***  SORT gt_data_lake BY priority.
***  IF lines( gt_data_lake ) > 0.
***    SELECT *
***      INTO TABLE gt_columns
***      FROM zonta_dl_columns
***      FOR ALL ENTRIES IN gt_data_lake
***      WHERE tabname = gt_data_lake-tabname.
***    SORT gt_columns BY tabname fldname.
***  ENDIF.
***
***
***  DATA: lv_counter TYPE i.
***
***  IF NOT t_vbeln[] IS INITIAL.
***    SELECT *  FROM likp   into corresponding fields of table gt_likp WHERE vbeln IN t_vbeln[] ORDER BY vbeln ASCENDING .
***  ELSEIF NOT t_so[] IS INITIAL.
***    SELECT * into corresponding fields of table gt_likp  FROM likp WHERE erdat IN t_so[] ORDER BY vbeln ASCENDING .
***  ENDIF.
***
***  DELETE gt_likp WHERE vbeln NOT IN t_vbeln[].
***  DELETE gt_likp WHERE erdat NOT IN t_so[].
***  DELETE gt_likp WHERE lfart NOT IN t_lfart[].
***
***
***  lt_likp_all[] = gt_likp[].
***  DESCRIBE TABLE lt_likp_all LINES data(lv_totall).
***  lv_registros = lv_totall.
***  WHILE lv_registros > 0 .
***
***    CHECK gv_error = abap_false.
***    DESCRIBE TABLE lt_likp_all LINES lv_totall.
***    lv_registros = lv_totall.
***
***    REFRESH gt_likp[].
***
***    LOOP AT lt_likp_all INTO data(ls_likp).
***      APPEND INITIAL LINE TO gt_likp ASSIGNING field-symbol(<lfs_likp>).
***      MOVE-CORRESPONDING ls_likp TO <lfs_likp>.
***      DELETE TABLE lt_likp_all FROM ls_likp.
***      lv_counter = lv_counter + 1.
***      IF lv_counter = lv_max.
***        EXIT.
***      ENDIF.
***    ENDLOOP.
***    lv_counter = 0.
***    DESCRIBE TABLE lt_likp_all LINES lv_registros.
***
***
***    LOOP AT gt_data_lake INTO gs_data_lake.
***
***      lv_tab = gs_data_lake-tabname.
***
***      PERFORM get_metadata_columns USING i_out i_alias.
***      CLEAR lr_itab.
***      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***      ASSIGN lr_itab->* TO <lt_tab>.
***      REFRESH :lt_rfc_db_fld,lt_data.
***      CLEAR: ls_data.
***
***      DATA w_meta TYPE zonst_rfc_db_fld.
***      DATA w_data TYPE rfc_db_fld.
***      LOOP AT gs_metadata-metadata INTO w_meta.
***        MOVE-CORRESPONDING w_meta TO w_data.
***        APPEND w_data TO lt_rfc_db_fld.
***      ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***
***      PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***      DESCRIBE TABLE gt_likp LINES lv_lines.
***      CHECK lv_lines > 0.
***
***      data(lv_kschl) = gs_data_lake-mestyp.
***      REFRESH <lt_tab>.
***
***
***      CASE gs_data_lake-priority.
***        WHEN c_main.
***          CLEAR gv_error_no_data.
***          REFRESH :<lt_tab>.
***          SELECT (lv_fields) INTO CORRESPONDING FIELDS of TABLE <lt_tab>   FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp[] WHERE vbeln = gt_likp-vbeln .
***
***          IF lines( gt_likp ) = 0.
***            gv_error_no_data = abap_true.
***          ENDIF.
***
***        WHEN c_secondary.
***          REFRESH :<lt_tab>.
***          IF lines( gt_likp ) = 0.
***            gv_error_no_data = abap_true.
***          ELSE.
***            SELECT (lv_fields)  INTO CORRESPONDING FIELDS of TABLE <lt_tab>   FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_likp WHERE vbeln = gt_likp-vbeln .
***          ENDIF.
***      ENDCASE.
***
***      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***        IF i_alias = abap_true.
***          CALL METHOD zoncl_json_document=>create_with_data_alias
***            EXPORTING
***              data          = <lt_tab>
***              alias         = gt_columns[]
***              table         = gs_data_lake-tabname
***            RECEIVING
***              json_document = json_data.
***        ELSE.
***          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***        ENDIF.
***        ls_datas-data   = json_data->get_json( ).
***        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***          APPEND gs_metadata TO gt_metadata.
***          CLEAR  gs_data.
***          APPEND ls_datas-data TO gs_data-data[].
***          APPEND gs_data TO gt_data.
***        ENDIF.
***      ENDIF.
***
**** Send the json
***      REFRESH gt_key.
***      LOOP AT gt_likp INTO ls_likp.
***        gs_key-key = ls_likp-vbeln.
***        APPEND gs_key TO gt_key.
***      ENDLOOP.
***      CLEAR: lv_size, lv_records.
***      PERFORM send_json_with_log USING i_conf i_dest i_alias
***                              CHANGING lv_size lv_records.
***
***      gv_size    = gv_size + lv_size.
***      gv_records = gv_records + lv_records.
***
***      CLEAR gs_metadata.
***      REFRESH gt_metadata[].
***      REFRESH gt_data[].
***      FREE json_data.
***      FREE json_doc.
****      DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***    ENDLOOP.
***
***  ENDWHILE.
***
***  PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***  REFRESH gt_return.
***  e_size = gv_size.
***  e_records = gv_records.
****  CLEAR: gv_size, gv_records.
***ENDFORM.                    "get_metadata_size_del
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SIZE_INV
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_size_inv  TABLES t_so      TYPE zon_trsdsselopt
***                                   t_vbeln   TYPE zon_trsdsselopt
***                                   t_fkart   TYPE zon_trsdsselopt
***                             USING i_obj     TYPE zonta_data_lake
***                                   i_kschl
***                                   i_conf    TYPE zonta_cust_dl
***                                   i_out     TYPE c
***                                   i_log     TYPE c
***                                   i_dest    TYPE rfcdest
***                                   i_alias   TYPE boolean
***                          CHANGING e_size    TYPE zonde_num30
***                                   e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_vbrk_all   TYPE STANDARD TABLE OF vbrk,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lt_return     TYPE zontt_bapiret2_t,
***        ls_return     TYPE zonst_bapiret2,
***        lv_response   TYPE string,
***        lv_records    TYPE zonde_num30.
***
***  DATA: rl_vbeln TYPE RANGE OF vbeln.
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  DATA: lv_offset    TYPE i,
***        lv_limit     TYPE i,
***        lv_norecords TYPE i.
***
***  lv_max = i_conf-no_registros.
***  REFRESH gt_columns.
***
***  SELECT *
***    INTO  TABLE gt_data_lake
***    FROM  zonta_data_lake
***    WHERE cdobjcl = i_conf-cdobjcl
***      AND mestyp  = i_conf-mestyp.
***
***  SORT gt_data_lake BY priority.
***  IF lines( gt_data_lake ) > 0.
***    SELECT *
***      INTO TABLE gt_columns
***      FROM zonta_dl_columns
***      FOR ALL ENTRIES IN gt_data_lake
***      WHERE tabname = gt_data_lake-tabname.
***    SORT gt_columns BY tabname fldname.
***  ENDIF.
***
***
***  DATA: lv_counter TYPE i.
***
***  IF NOT t_vbeln[] IS INITIAL.
***    SELECT *  FROM vbrk WHERE vbeln IN t_vbeln[] ORDER BY vbeln ASCENDING .
***  ELSEIF NOT t_so[] IS INITIAL.
***    SELECT *  FROM vbrk WHERE erdat IN t_so[] ORDER BY vbeln ASCENDING into table gt_vbrk.
***  ENDIF.
***
***  DELETE gt_vbrk WHERE vbeln NOT IN t_vbeln[].
***  DELETE gt_vbrk WHERE erdat NOT IN t_so[].
***  DELETE gt_vbrk WHERE fkart NOT IN t_fkart[].
***
***
***  lt_vbrk_all[] = gt_vbrk[].
***  DESCRIBE TABLE lt_vbrk_all LINES data(lv_totall).
***  lv_registros = lv_totall.
***  WHILE lv_registros > 0 .
***
***    CHECK gv_error = abap_false.
***    DESCRIBE TABLE lt_vbrk_all LINES lv_totall.
***    lv_registros = lv_totall.
***
***    REFRESH gt_vbrk[].
***
***    LOOP AT lt_vbrk_all INTO data(ls_vbrk).
***      APPEND INITIAL LINE TO gt_vbrk ASSIGNING field-symbol(<lfs_vbrk>).
***      MOVE-CORRESPONDING ls_vbrk TO <lfs_vbrk>.
***      DELETE TABLE lt_vbrk_all FROM ls_vbrk.
***      lv_counter = lv_counter + 1.
***      IF lv_counter = lv_max.
***        EXIT.
***      ENDIF.
***    ENDLOOP.
***    lv_counter = 0.
***    DESCRIBE TABLE lt_vbrk_all LINES lv_registros.
***
***
***    LOOP AT gt_data_lake INTO gs_data_lake.
***
***      lv_tab = gs_data_lake-tabname.
***      PERFORM get_metadata_columns USING i_out i_alias.
***      CLEAR lr_itab.
***
***      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***      ASSIGN lr_itab->* TO <lt_tab>.
***      REFRESH :lt_rfc_db_fld,lt_data.
***      CLEAR: ls_data.
***
***      DATA w_meta TYPE zonst_rfc_db_fld.
***      DATA w_data TYPE rfc_db_fld.
***      LOOP AT gs_metadata-metadata INTO w_meta.
***        MOVE-CORRESPONDING w_meta TO w_data.
***        APPEND w_data TO lt_rfc_db_fld.
***      ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***
***      PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***      DESCRIBE TABLE gt_vbrk LINES lv_lines.
***      CHECK lv_lines > 0.
***
***      data(lv_kschl) = gs_data_lake-mestyp.
***      REFRESH <lt_tab>.
***
***
***      CASE gs_data_lake-priority.
***        WHEN c_main.
***          CLEAR gv_error_no_data.
***          REFRESH :<lt_tab>.
***          SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk[] WHERE vbeln = gt_vbrk-vbeln INTO CORRESPONDING FIELDS of TABLE <lt_tab>  .
***
***          IF lines( gt_vbrk ) = 0.
***            gv_error_no_data = abap_true.
***          ENDIF.
***
***        WHEN c_secondary.
***          REFRESH :<lt_tab>.
***          IF lines( gt_vbrk ) = 0.
***            gv_error_no_data = abap_true.
***          ELSE.
***            SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln  INTO CORRESPONDING FIELDS of TABLE <lt_tab>  .
***            IF gs_data_lake-tabname = 'VBPA'.
***              SELECT * FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vbrk WHERE vbeln = gt_vbrk-vbeln AND parvw IN gr_parvwf INTO CORRESPONDING FIELDS of TABLE gt_vbpa.
***            ENDIF.
***          ENDIF.
***      ENDCASE.
***
***      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***        IF i_alias = abap_true.
***          CALL METHOD zoncl_json_document=>create_with_data_alias
***            EXPORTING
***              data          = <lt_tab>
***              alias         = gt_columns[]
***              table         = gs_data_lake-tabname
***            RECEIVING
***              json_document = json_data.
***        ELSE.
***          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***        ENDIF.
***        ls_datas-data   = json_data->get_json( ).
***        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***          APPEND gs_metadata TO gt_metadata.
***          CLEAR  gs_data.
***          APPEND ls_datas-data TO gs_data-data[].
***          APPEND gs_data TO gt_data.
***        ENDIF.
***      ENDIF.
***
**** Send the json
***      REFRESH gt_key.
***      LOOP AT gt_vbrk INTO ls_vbrk.
***        gs_key-key = ls_vbrk-vbeln.
***        APPEND gs_key TO gt_key.
***      ENDLOOP.
***      CLEAR: lv_size, lv_records.
***      PERFORM send_json_with_log USING i_conf i_dest i_alias
***                              CHANGING lv_size lv_records.
***
***      gv_size    = gv_size + lv_size.
***      gv_records = gv_records + lv_records.
***
***      CLEAR gs_metadata.
***      REFRESH gt_metadata[].
***      REFRESH gt_data[].
***      FREE json_data.
***      FREE json_doc.
****      DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
***    ENDLOOP.
***
***  ENDWHILE.
***
***  PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***  REFRESH gt_return.
***
***  e_size = gv_size.
***  e_records = gv_records.
****  CLEAR: gv_size, gv_records.
***
***ENDFORM.                    "get_metadata_size_inv
****&---------------------------------------------------------------------*
****& Form validate_starting
****&---------------------------------------------------------------------*
****& text
****&---------------------------------------------------------------------*
****&      --> LS_CUST_P_TABNAME
****&---------------------------------------------------------------------*
***FORM validate_starting  USING    p_tabname p_key p_times p_secs.
***
***  DATA:
***    lv_gname TYPE seqg3-gname,
***    lv_garg   TYPE seqg3-garg,
***    lt_enq   TYPE STANDARD TABLE OF seqg3,
***    lv_i     TYPE i.
***
***  CLEAR lv_i.
***  WHILE lv_i < p_times.
***    lv_gname = p_tabname.
***    CONCATENATE sy-mandt p_key INTO lv_garg.
***    CALL FUNCTION 'ENQUEUE_READ'
***      EXPORTING
***        gclient               = sy-mandt
***        gname                 = lv_gname
***        garg                  = lv_garg
***      TABLES
***        enq                   = lt_enq
***      EXCEPTIONS
***        communication_failure = 1
***        system_failure        = 2
***        OTHERS                = 3.
***    IF sy-subrc = 0 AND lines( lt_enq ) > 0.
***      lv_i = lv_i + 1.
***      WAIT UP TO p_secs SECONDS.
***    ELSE.
***      lv_i = p_times.
***      EXIT.
***    ENDIF.
***  ENDWHILE.
***
***ENDFORM.                    "validate_starting
****&---------------------------------------------------------------------*
****& Form get_metadata_columns
****&---------------------------------------------------------------------*
****& text
****&---------------------------------------------------------------------*
****&      --> I_OUT
****&---------------------------------------------------------------------*
***FORM get_metadata_columns  USING    p_out
***                                    p_alias.
***
***  CONSTANTS: c_guion TYPE c VALUE '-'.
***  DATA: go_sdescr     TYPE REF TO cl_abap_structdescr,
***        go_sdescr_new TYPE REF TO cl_abap_structdescr,
***        lt_components TYPE abap_component_tab,
***        cl_wwarea     TYPE REF TO cl_abap_typedescr,
***        lv_name       TYPE string.
***
***  SORT gt_columns BY tabname fldname alias_fldname.
***
***  PERFORM rfc_read_table_columns USING p_out p_alias.
***  IF gs_metadata-metadata IS INITIAL.
***    gv_error = abap_true.
***  ENDIF.
***
***  CHECK gv_error = abap_false.
***
***  REFRESH lt_components[].
***  READ TABLE gt_components_all INTO gs_components_all WITH KEY tabname = gs_data_lake-tabname.
***  IF sy-subrc = 0.
***    lt_components[] = gs_components_all-table[].
***  ELSE.
***    go_sdescr ?= cl_abap_structdescr=>describe_by_name( gs_data_lake-tabname ).
***
***    SORT gt_ifc BY fieldname.
***    LOOP AT go_sdescr->components INTO data(gs_component).
***      READ TABLE gt_ifc ASSIGNING field-symbol(<fs_ifc>) WITH KEY fieldname = gs_component-name BINARY SEARCH.
***      IF sy-subrc = 0 AND NOT <fs_ifc>-rollname IS INITIAL.
***        APPEND INITIAL LINE TO lt_components ASSIGNING field-symbol(<fs_components>).
***        CALL METHOD cl_abap_elemdescr=>describe_by_name
***          EXPORTING
***            p_name         = <fs_ifc>-rollname
***          RECEIVING
***            p_descr_ref    = cl_wwarea
***          EXCEPTIONS
***            type_not_found = 1
***            OTHERS         = 2.
***        IF sy-subrc IS INITIAL.
***          <fs_components>-type ?= cl_wwarea.
***        ELSE.
***          CONCATENATE gs_data_lake-tabname c_guion gs_component-name INTO lv_name.
***          CALL METHOD cl_abap_elemdescr=>describe_by_name
***            EXPORTING
***              p_name         = lv_name
***            RECEIVING
***              p_descr_ref    = cl_wwarea
***            EXCEPTIONS
***              type_not_found = 1
***              OTHERS         = 2.
***          IF sy-subrc IS INITIAL.
***            <fs_components>-type ?= cl_wwarea.
***          ENDIF.
***        ENDIF.
***        <fs_components>-name  = gs_component-name.
****      ELSE.
****        APPEND INITIAL LINE TO lt_components ASSIGNING <fs_components>.
****        CONCATENATE gs_data_lake-tabname c_guion gs_component-name INTO lv_name.
****        CALL METHOD cl_abap_elemdescr=>describe_by_name
****          EXPORTING
****            p_name         = lv_name
****          RECEIVING
****            p_descr_ref    = cl_wwarea
****          EXCEPTIONS
****            type_not_found = 1
****            OTHERS         = 2.
****        IF sy-subrc IS INITIAL.
****          <fs_components>-type ?= cl_wwarea.
****        ENDIF.
****        <fs_components>-name  = gs_component-name.
***      ENDIF.
***    ENDLOOP.
***    gs_components_all-tabname = gs_data_lake-tabname.
***    gs_components_all-table   = lt_components[].
***    APPEND gs_components_all TO gt_components_all.
***
***  ENDIF.
***
***  go_sdescr_new  = cl_abap_structdescr=>create( lt_components ).
***  go_tdescr      = cl_abap_tabledescr=>create( go_sdescr_new ).
***
***  IF p_alias = abap_true.
***    gs_metadata = gs_metadata_alias.
***  ENDIF.
***
***ENDFORM.                    "get_metadata_columns
****&---------------------------------------------------------------------*
****& Form send_json_with_log
****&---------------------------------------------------------------------*
****& text
****&---------------------------------------------------------------------*
****& -->  p1        text
****& <--  p2        text
****&---------------------------------------------------------------------*
***FORM send_json_with_log USING i_conf    TYPE zonta_cust_dl
***                              i_dest    TYPE rfcdest
***                              i_alias   TYPE boolean
***                     CHANGING e_size    TYPE zonde_num30
***                              e_records TYPE zonde_num30.
***
***  DATA: ls_return   TYPE zonst_bapiret2,
***        lv_response TYPE string,
***        lv_return   TYPE string,
***        lv_ret      TYPE i,
***        json_doc    TYPE REF TO zoncl_json_document,
***        lv_size     TYPE i,
***        ls_context  TYPE zonst_log_ext,
***        lv_key      TYPE string,
***        ls_log_ext  TYPE zonst_log_ext.
***
***
***  IF lines( gt_data ) = 0.
***    LOOP AT gt_key INTO gs_key.
***      ls_return-type   = c_warning.
***      ls_return-id     = c_zon_cl_dl.
***      ls_return-number = '001'.
***      ls_return-message_v1 = gs_data_lake-tabname.
***      ls_return-message_v2 = gs_key-key.
***      APPEND ls_return TO gt_return.
***
***      ls_log_ext-process    = i_conf-proceso.
***      ls_log_ext-cdobjcl    = i_conf-cdobjcl.
***      ls_log_ext-mestyp     = i_conf-mestyp.
***      ls_log_ext-tabname    = gs_data_lake-tabname.
***      ls_log_ext-key        = gs_key-key.
***      ls_log_ext-type       = ls_return-type.
***      ls_log_ext-id         = ls_return-id.
***      ls_log_ext-number     = ls_return-number.
***      ls_log_ext-message    = ls_return-message.
***      ls_log_ext-message_v1 = ls_return-message_v1.
***      ls_log_ext-message_v2 = ls_return-message_v2.
***      ls_log_ext-message_v3 = ls_return-message_v3.
***      APPEND ls_log_ext TO gt_log_ext.
***
***    ENDLOOP.
***  ELSE.
***    json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
***    IF gs_data_lake-synch = '-' OR
***       gs_data_lake-last_update > gs_data_lake-last_synch.
***      gv_change = 'X'.
***      gs_data_lake-last_synch = sy-datum.
***      gs_data_lake-synch = 'X'.
***    ELSE.
***      CLEAR gv_change.
***    ENDIF.
***
***    json_doc->reformat_data( EXPORTING i_change = gv_change CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
***    lv_size = json_doc->get_json_size( ).
***    IF lv_size > 9000000.
***      WRITE: / 'JSON SIZE EXCEED - NOT SENT', lv_size.
***    ELSE.
***      FORMAT COLOR 3.
***      CLEAR lv_key.
***      LOOP AT gt_key INTO gs_key.
***        CONCATENATE lv_key gs_key-key INTO lv_key SEPARATED BY space.
***      ENDLOOP.
***
***      IF i_alias = abap_true.
***        SELECT  SINGLE alias_name INTO data(lv_table)
***          FROM  zonta_dl_alias
***          WHERE tabname = gs_data_lake-tabname.
***        IF sy-subrc NE 0.
***          lv_table = gs_data_lake-tabname.
***        ENDIF.
***      ELSE.
***        lv_table = gs_data_lake-tabname.
***      ENDIF.
***
***      WRITE: / 'Table: '(t06), lv_table, 'Documents: '(t07), lv_key.
***
***      CALL METHOD json_doc->send_json_http_con
***        EXPORTING
***          i_dest     = i_dest
***        IMPORTING
***          e_return   = lv_return
***          e_size     = e_size
***          e_records  = e_records
***        receiving
***          e_response = lv_response.
***
***      lv_ret = lv_return.
***      LOOP AT gt_key INTO gs_key.
***        IF lv_response CS 'errorCode":0' OR lv_ret = 201.
***          ls_return-type       = c_succ.
***          ls_return-id         = c_zon_cl_dl.
***          ls_return-number     = '002'.
***          e_records            = 1.
***        ELSE.
***          ls_return-type       = c_error.
***          ls_return-id         = c_zon_cl_dl.
***          ls_return-number     = '000'.
***          ls_return-message    = lv_response.
***          ls_return-message_v3 = lv_response.
***          CLEAR e_size.
***          CLEAR e_records.
***        ENDIF.
***        ls_return-message_v1 = lv_table. "gs_data_lake-tabname.
***        ls_return-message_v2 = gs_key-key.
***        APPEND ls_return TO gt_return.
***
***        ls_log_ext-process    = i_conf-proceso.
***        ls_log_ext-cdobjcl    = i_conf-cdobjcl.
***        ls_log_ext-mestyp     = i_conf-mestyp.
***        ls_log_ext-tabname    = gs_data_lake-tabname.
***        ls_log_ext-key        = gs_key-key.
***        ls_log_ext-type       = ls_return-type.
***        ls_log_ext-id         = ls_return-id.
***        ls_log_ext-number     = ls_return-number.
***        ls_log_ext-message    = ls_return-message.
***        ls_log_ext-message_v1 = ls_return-message_v1.
***        ls_log_ext-message_v2 = ls_return-message_v2.
***        ls_log_ext-message_v3 = ls_return-message_v3.
***        APPEND ls_log_ext TO gt_log_ext.
***      ENDLOOP.
***
***      IF gv_change = 'X'.
***        UPDATE zonta_data_lake FROM gs_data_lake.
***        COMMIT WORK.
***      ENDIF.
***    ENDIF.
***  ENDIF.
***ENDFORM.                    "send_json_with_log
****&---------------------------------------------------------------------*
****& Form save_log
****&---------------------------------------------------------------------*
****& text
****&---------------------------------------------------------------------*
****&      --> I_LOG
****&      --> LT_RETURN
****&---------------------------------------------------------------------*
***FORM save_log  USING    i_conf TYPE zonta_cust_dl
***                        i_log
***               CHANGING lt_return TYPE zontt_bapiret2_t.
***
***  DATA:  ls_log     TYPE  bal_s_log.
***
***  ls_log-object     = 'ZONE_CONNECT'.
***  ls_log-subobject  = i_conf-proceso.
***  ls_log-aluser     = sy-uname.
***  ls_log-alprog     = sy-cprog.
***
**** Set up the expiration date according with the customizing
***  IF i_conf-expiration_log NE 0.
***    ls_log-aldate_del = sy-datum + i_conf-expiration_log.
***    ls_log-del_before = 'X'.
***  ENDIF.
***
***  CASE i_log.
***    WHEN c_e.
**** send just error log
***      DELETE lt_return  WHERE type NE c_error.
***      DELETE gt_log_ext WHERE type NE c_error.
***    WHEN c_a.
**** send all logs
***    WHEN c_n.
**** Do not send any log
***      REFRESH lt_return.
***  ENDCASE.
***
***  IF lines( lt_return ) > 0.
***    CREATE OBJECT lo_log.
***    CALL METHOD lo_log->update_slg1_log
***      EXPORTING
***        it_ret     = lt_return[]
***        is_log     = ls_log
***        it_log_ext = gt_log_ext[].
***    REFRESH lt_return.
***  ENDIF.
***  REFRESH gt_log_ext.
***ENDFORM.                    "save_log
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_DELETION
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_deletion  TABLES   t_dele    TYPE zontt_deletion
***                            USING    i_table
***                                     i_out     TYPE c
***                                     i_log     TYPE c
***                                     i_dest    TYPE rfcdest
***                                     i_alias   TYPE boolean
***                            CHANGING e_size    TYPE zonde_num30
***                                     e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lr_itab_all   TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string.
***
***  DATA: lt_where TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY,
***        ls_where TYPE ty_clause.
***
***  DATA: lv_counter TYPE i.
***  FIELD-SYMBOLS:
***    <lt_tab>     TYPE table,
***    <lt_tab_all> TYPE table,
***    <lv_fldval>  TYPE any.
***
***
***  lv_tab = i_table.
***  gs_data_lake-tabname = lv_tab.
***
***  PERFORM get_metadata_columns USING i_out i_alias.
***  CLEAR lr_itab.
***  CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***  CREATE DATA lr_itab_all TYPE HANDLE go_tdescr.
***
***  ASSIGN lr_itab->* TO <lt_tab>.
***  REFRESH :lt_rfc_db_fld,lt_data.
***  CLEAR: ls_data.
***
***  DATA w_meta TYPE zonst_rfc_db_fld.
***  DATA w_data TYPE rfc_db_fld.
***  LOOP AT gs_metadata-metadata INTO w_meta.
***    MOVE-CORRESPONDING w_meta TO w_data.
***    APPEND w_data TO lt_rfc_db_fld.
***  ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***  LOOP AT t_dele INTO data(ls_deletion).
***    APPEND INITIAL LINE TO <lt_tab> ASSIGNING field-symbol(<fs_tab>) .
***    <fs_tab> = ls_deletion-tabkey.
***  ENDLOOP.
***
***  IF  <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***    gv_error = abap_false.
***  ELSE.
***    gv_error = abap_true.
***  ENDIF.
***
***  CHECK gv_error = abap_false.
***
****  json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***  IF i_alias = abap_true.
***    CALL METHOD zoncl_json_document=>create_with_data_alias
***      EXPORTING
***        data          = <lt_tab>
***        alias         = gt_columns[]
***        table         = gs_data_lake-tabname
***      RECEIVING
***        json_document = json_data.
***  ELSE.
***    json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***  ENDIF.
***  ls_datas-data   = json_data->get_json( ).
***  IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***    APPEND gs_metadata TO gt_metadata.
***    CLEAR  gs_data.
***    APPEND ls_datas-data TO gs_data-data[].
***    APPEND gs_data TO gt_data.
***  ENDIF.
***
***
**** Send the json
***  IF lines( gt_data ) > 0.
***    json_doc =  zoncl_json_document=>create_with_data( gt_metadata ).
***    json_doc->reformat_data( EXPORTING i_change = gv_change i_deletion = abap_true CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
***    lv_size = json_doc->get_json_size( ).
***    IF lv_size > 9000000.
***      WRITE: / 'JSON SIZE EXCEED - NOT SENT', lv_size.
***    ELSE.
***      FORMAT COLOR 3.
***      CLEAR lv_key.
***      json_doc->send_json_http_con( EXPORTING i_dest = i_dest IMPORTING e_size = e_size e_records = e_records ).
***    ENDIF.
***  ENDIF.
***
***  CLEAR gs_metadata-data.
***  REFRESH gt_metadata[].
***  REFRESH gt_data[].
***  FREE json_data.
***  FREE json_doc.
***
***  CLEAR gs_metadata.
***  REFRESH gt_metadata[].
***
***ENDFORM.                    "get_metadata_deletion
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SIZE_COM
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_size_pp  TABLES  t_so      TYPE zon_trsdsselopt
***                                   t_aufnr   TYPE zon_trsdsselopt
***                                   t_options TYPE zon_ttrsdsselopt
***                             USING i_obj     TYPE zonta_data_lake
***                                   i_kschl
***                                   i_conf    TYPE zonta_cust_dl
***                                   i_out     TYPE c
***                                   i_log     TYPE c
***                                   i_dest    TYPE rfcdest
***                                   i_alias   TYPE boolean
***                          CHANGING e_size    TYPE zonde_num30
***                                   e_records TYPE zonde_num30.
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_afko_all   TYPE STANDARD TABLE OF afko,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lt_return     TYPE zontt_bapiret2_t,
***        ls_return     TYPE zonst_bapiret2,
***        lv_response   TYPE string,
***        lv_records    TYPE zonde_num30.
***
***  DATA: rl_aufnr   TYPE RANGE OF aufnr.
***  DATA: lt_where   TYPE STANDARD TABLE OF ty_clause,
***        lv_counter TYPE i.
***
***  DATA: ls_opt   TYPE  zon_strsdsselopt,
***        lt_gltrp TYPE  zon_trsdsselopt,
***        lt_gstrp TYPE  zon_trsdsselopt,
***        lt_ftrms TYPE  zon_trsdsselopt,
***        lt_gltrs TYPE  zon_trsdsselopt,
***        lt_gstrs TYPE  zon_trsdsselopt,
***        lt_gstri TYPE  zon_trsdsselopt,
***        lt_getri TYPE  zon_trsdsselopt.
***
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  lv_max = i_conf-no_registros.
***
***  SELECT *
***    INTO  TABLE gt_data_lake
***    FROM  zonta_data_lake
***    WHERE cdobjcl = i_conf-cdobjcl
***      AND mestyp  = i_conf-mestyp.
***
***  SORT gt_data_lake BY priority.
***  IF lines( gt_data_lake ) > 0.
***    SELECT *
***      INTO TABLE gt_columns
***      FROM zonta_dl_columns
***      FOR ALL ENTRIES IN gt_data_lake
***      WHERE tabname = gt_data_lake-tabname.
***    SORT gt_columns BY tabname fldname.
***  ENDIF.
***
***  LOOP AT t_options INTO ls_opt.
***    CASE ls_opt-fieldnm.
***      WHEN 'GLTRP'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_gltrp[].
***      WHEN 'GSTRP'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_gstrp[].
***      WHEN 'FTRMS'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_ftrms[].
***      WHEN 'GLTRS'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_gltrs[].
***      WHEN 'GSTRS'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_gstrs[].
***      WHEN 'GSTRI'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_gstri[].
***      WHEN 'GETRI'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_getri[].
***
***    ENDCASE.
***  ENDLOOP.
***
***  READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
***  IF sy-subrc = 0.
***    CASE gs_data_lake-mestyp.
***      WHEN  c_kschl_pp   "PP
***         OR space.
***
***        lv_tab = gs_data_lake-tabname.
***        REFRESH :lt_rfc_db_fld,lt_data.
***        CLEAR: ls_data.
***        REFRESH gt_afko[].
***        IF NOT t_aufnr[]  IS INITIAL OR NOT lt_gltrp[] IS INITIAL OR NOT lt_gstrp[] IS INITIAL OR NOT lt_ftrms[] IS INITIAL
***        OR NOT lt_gltrs[] IS INITIAL OR NOT lt_gstrs[] IS INITIAL OR NOT lt_gstri[] IS INITIAL OR NOT lt_getri[] IS INITIAL.
***          SELECT *  FROM afko INTO TABLE gt_afko  WHERE aufnr IN t_aufnr    AND gltrp IN lt_gltrp[] AND gstrp IN lt_gstrp[]
***                                                    AND ftrms IN lt_ftrms[] AND gltrs IN lt_gltrs[] AND gstrp IN lt_gstrs[]
***                                                    AND gstri IN lt_gstri[] AND getri IN lt_getri[].
***        ENDIF.
***
***        DELETE gt_afko WHERE aufnr NOT IN t_aufnr[].
***
***        IF lines( gt_afko ) = 0.
***          gv_error = abap_true.
***        ENDIF.
***
***    ENDCASE.
***  ENDIF.
***
***  lt_afko_all[] = gt_afko[].
***  DESCRIBE TABLE lt_afko_all LINES data(lv_totall).
***  lv_registros = lv_totall.
***  WHILE lv_registros > 0 .
***
***    CHECK gv_error = abap_false.
***    DESCRIBE TABLE lt_afko_all LINES lv_totall.
***    lv_registros = lv_totall.
***
***    REFRESH gt_afko[].
***
***    LOOP AT lt_afko_all INTO data(ls_afko).
***      APPEND INITIAL LINE TO gt_afko ASSIGNING field-symbol(<lfs_afko>).
***      MOVE-CORRESPONDING ls_afko TO <lfs_afko>.
***      DELETE TABLE lt_afko_all FROM ls_afko.
***      lv_counter = lv_counter + 1.
***      IF lv_counter = lv_max.
***        EXIT.                                           "#EC CI_NOORDER
***      ENDIF.
***    ENDLOOP.
***    lv_counter = 0.
***    DESCRIBE TABLE lt_afko_all LINES lv_registros.
***
***    LOOP AT gt_data_lake INTO gs_data_lake.
***
***      lv_tab = gs_data_lake-tabname.
***      PERFORM get_metadata_columns USING i_out i_alias.
***      CLEAR lr_itab.
***      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***      ASSIGN lr_itab->* TO <lt_tab>.
***      REFRESH :lt_rfc_db_fld,lt_data.
***      CLEAR: ls_data.
***
***      DATA w_meta TYPE zonst_rfc_db_fld.
***      DATA w_data TYPE rfc_db_fld.
***      LOOP AT gs_metadata-metadata INTO w_meta.
***        MOVE-CORRESPONDING w_meta TO w_data.
***        APPEND w_data TO lt_rfc_db_fld.
***      ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***      PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***      CHECK gv_error = abap_false.
***
***      DESCRIBE TABLE gt_afko LINES lv_lines.
***      CHECK lv_lines > 0.
***
***      data(lv_kschl) = gs_data_lake-mestyp.
***      REFRESH <lt_tab>.
***
***      CASE lv_kschl.
***        WHEN c_kschl_pp  "PP
***          OR space.
***          CASE gs_data_lake-priority.
***            WHEN c_main.
***              SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE aufnr = gt_afko-aufnr  INTO CORRESPONDING FIELDS of TABLE <lt_tab>.
***            WHEN c_secondary.
***              REFRESH :<lt_tab>.
***              SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_afko WHERE aufnr = gt_afko-aufnr  INTO CORRESPONDING FIELDS of TABLE <lt_tab>.
***
***          ENDCASE.
***        WHEN OTHERS.
***      ENDCASE.
***
***      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***        IF i_alias = abap_true.
***          CALL METHOD zoncl_json_document=>create_with_data_alias
***            EXPORTING
***              data          = <lt_tab>
***              alias         = gt_columns[]
***              table         = gs_data_lake-tabname
***            RECEIVING
***              json_document = json_data.
***        ELSE.
***          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***        ENDIF.
***        ls_datas-data   = json_data->get_json( ).
***        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***          APPEND gs_metadata TO gt_metadata.
***          CLEAR  gs_data.
***          APPEND ls_datas-data TO gs_data-data[].
***          APPEND gs_data TO gt_data.
***        ENDIF.
***      ENDIF.
***
***
**** Send the json
***      REFRESH gt_key.
***      LOOP AT gt_afko INTO ls_afko.
***        gs_key-key = ls_afko-aufnr.
***        APPEND gs_key TO gt_key.
***      ENDLOOP.
***      CLEAR: lv_size, lv_records.
***      PERFORM send_json_with_log USING i_conf i_dest i_alias
***                              CHANGING lv_size lv_records.
***
***      gv_size    = gv_size + lv_size.
***      gv_records = gv_records + lv_records.
***
***      CLEAR gs_metadata.
***      REFRESH gt_metadata[].
***      REFRESH gt_data[].
***      FREE json_data.
***      FREE json_doc.
****      DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
***    ENDLOOP.
***
***  ENDWHILE.
***  REFRESH gt_afko[].
***  PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***  REFRESH gt_return.
***  e_size = gv_size.
***  e_records = gv_records.
****  CLEAR: gv_size, gv_records.
***ENDFORM.  "get_metadata_size_pp
****&---------------------------------------------------------------------*
****& Form fill_vbak_special
****&---------------------------------------------------------------------*
****& text
****&---------------------------------------------------------------------*
****&      --> GT_VBAK
****&      --> <LT_TAB>
****&---------------------------------------------------------------------*
***FORM fill_vbak_special  TABLES   p_vbak   STRUCTURE vbak
***                                 p_zvbak  STRUCTURE zvbak.
***
***
***  TYPES: BEGIN OF ty_totals_pr,
***           knumv TYPE  knumv,
***           kschl TYPE  kschl,
***           kbetr TYPE  konv-kbetr,
***         END OF ty_totals_pr.
***
***
***  DATA: lt_totals    TYPE STANDARD TABLE OF zvbak, "ty_totals,
***        ls_totals    TYPE zvbak,
***        lt_totals_pr TYPE STANDARD TABLE OF ty_totals_pr,
***        ls_totals_pr TYPE ty_totals_pr.
***
***  SELECT  vbak~vbeln, vbap~posnr, vbap~netwr, vbap~netpr, vbap~brgew, vbak~knumv
***  into table data(lt_vbap)
***    from vbak inner join vbap
***    on vbak~vbeln = vbap~vbeln
***    for all entries in  p_vbak
***    where vbak~vbeln = p_vbak-vbeln.
***
***
*****get price cond from parameter's table
***    SELECT low
***      FROM zonta_dl_param
***      INTO data(lv_kschl)
***      WHERE name = 'IVA_PRICE_COND'.
***    ENDSELECT.
***
***    data(lt_knumv) = lt_vbap[].
***    SORT lt_knumv BY knumv.
***    DELETE ADJACENT DUPLICATES FROM lt_knumv COMPARING knumv.
***    IF lines( lt_knumv ) > 0.
***      SELECT knumv, kschl, kbetr
***        into table data(lt_price)
***        from prcd_elements
***        for all entries in lt_knumv
***        where knumv = lt_knumv-knumv
***         and  kschl = lv_kschl.
***      ENDIF.
***
***      REFRESH lt_totals_pr.
***      LOOP AT lt_price INTO data(ls_price).
***        MOVE-CORRESPONDING ls_price TO ls_totals_pr.
***        COLLECT ls_totals_pr INTO lt_totals_pr.
***      ENDLOOP.
***
***      SORT lt_totals_pr BY knumv.
***      REFRESH lt_totals.
***      LOOP AT lt_vbap INTO data(ls_vbap).
***        MOVE-CORRESPONDING ls_vbap TO ls_totals.
***        READ TABLE lt_totals_pr INTO ls_totals_pr WITH KEY knumv = ls_vbap-knumv BINARY SEARCH.
***        IF sy-subrc = 0.
***          ls_totals-iva = ls_totals_pr-kbetr.
***        ENDIF.
***        COLLECT ls_totals INTO lt_totals.
***      ENDLOOP.
***
***      p_zvbak[] = lt_totals[].
***
***    ENDFORM.                    "fill_vbak_special
***
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_INVENTORY
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_inventory TABLES   t_so      TYPE zon_trsdsselopt
***                                     t_options TYPE zon_ttrsdsselopt
***                              USING  i_obj     TYPE zonta_data_lake
***                                     i_conf    TYPE zonta_cust_dl
***                                     i_out     TYPE c
***                                     i_log     TYPE c
***                                     i_dest    TYPE rfcdest
***                                     i_alias   TYPE boolean
***                            CHANGING e_size    TYPE zonde_num30
***                                     e_records TYPE zonde_num30.
***
***
***
****  DATA: lt_data       TYPE TABLE OF string,
****        ls_data       TYPE  string,
****        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
****        ls_rfc_db_fld TYPE rfc_db_fld,
****        lr_itab       TYPE REF TO data,
****        lv_tab        TYPE dd02l-tabname,
****        lt_matdoc_all TYPE STANDARD TABLE OF matdoc,
****        ls_datas      TYPE zonst_data,
****        lv_lines      TYPE i,
****        json_doc      TYPE REF TO zoncl_json_document,
****        json_data     TYPE REF TO zoncl_json_document,
****        lv_max        TYPE i,
****        lv_registros  TYPE i,
****        lv_size       TYPE zonde_num30,
****        lv_key        TYPE string,
****        lv_fields     TYPE string,
****        lt_return     TYPE zontt_bapiret2_t,
****        ls_return     TYPE zonst_bapiret2,
****        lv_response   TYPE string,
****        lv_records    TYPE zonde_num30.
****
*****  DATA: rl_mjahr TYPE RANGE OF mjahr,
*****        rl_mblnr TYPE RANGE OF mblnr.
****
****  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
****                  WITH DEFAULT KEY.
****
****  DATA: ls_opt   TYPE  zon_strsdsselopt,
****        lt_mjahr TYPE  zon_trsdsselopt,
****        lt_mblnr TYPE  zon_trsdsselopt.
****
****  DATA: lv_counter TYPE i.
****
****  FIELD-SYMBOLS:
****    <lt_tab>    TYPE table,
****    <lv_fldval> TYPE any.
****
****  lv_max = i_conf-no_registros.
****
****
****  SELECT *
****    INTO  TABLE gt_data_lake
****    FROM  zonta_data_lake
****    WHERE cdobjcl = i_conf-cdobjcl
****      AND mestyp  = i_conf-mestyp.
****
****  SORT gt_data_lake BY priority.
****  IF lines( gt_data_lake ) > 0.
****    SELECT *
****      INTO TABLE gt_columns
****      FROM zonta_dl_columns
****      FOR ALL ENTRIES IN gt_data_lake
****      WHERE tabname = gt_data_lake-tabname.
****    SORT gt_columns BY tabname fldname.
****  ENDIF.
****
****  SELECT SINGLE *
****    INTO DATA(ls_obj)
****    FROM zonta_obj_dl
****    WHERE cdobjcl = i_conf-cdobjcl.
****
****  LOOP AT t_options INTO ls_opt.
****    CASE ls_opt-fieldnm.
****      WHEN 'MBLNR'.
****        MOVE-CORRESPONDING ls_opt-options[] TO lt_mblnr[].
****      WHEN 'MJAHR'.
****        MOVE-CORRESPONDING ls_opt-options[] TO lt_mjahr[].
****    ENDCASE.
****  ENDLOOP.
****
****
****  READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
****  IF sy-subrc = 0.
****    lv_tab = gs_data_lake-tabname.
****    REFRESH :lt_rfc_db_fld,lt_data.
****    CLEAR: ls_data.
****    REFRESH gt_matdoc[].
****
****    SELECT *  FROM matdoc INTO TABLE gt_matdoc  WHERE mblnr IN lt_mblnr AND mjahr IN lt_mjahr[].
****
****    IF lines( gt_matdoc ) = 0.
****      gv_error = abap_true.
****    ENDIF.
****  ENDIF.
****
****  lt_matdoc_all[] = gt_matdoc[].
****  DESCRIBE TABLE lt_matdoc_all LINES DATA(lv_totall).
****  lv_registros = lv_totall.
****  WHILE lv_registros > 0 .
****
****    CHECK gv_error = abap_false.
****    DESCRIBE TABLE lt_matdoc_all LINES lv_totall.
****    lv_registros = lv_totall.
****
****    REFRESH gt_matdoc[].
****
****    LOOP AT lt_matdoc_all INTO DATA(ls_matdoc).
****      APPEND INITIAL LINE TO gt_matdoc ASSIGNING FIELD-SYMBOL(<lfs_matdoc>).
****      MOVE-CORRESPONDING ls_matdoc TO <lfs_matdoc>.
****      DELETE TABLE lt_matdoc_all FROM ls_matdoc.
****      lv_counter = lv_counter + 1.
****      IF lv_counter = lv_max.
****        EXIT.
****      ENDIF.
****    ENDLOOP.
****    lv_counter = 0.
****    DESCRIBE TABLE lt_matdoc_all LINES lv_registros.
****
****    LOOP AT gt_data_lake INTO gs_data_lake.
****
****      lv_tab = gs_data_lake-tabname.
****      PERFORM get_metadata_columns USING i_out i_alias.
****      CLEAR lr_itab.
****      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
****
****      ASSIGN lr_itab->* TO <lt_tab>.
****      REFRESH :lt_rfc_db_fld,lt_data.
****      CLEAR: ls_data.
****
****      MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
****      PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
****
****      CHECK gv_error = abap_false.
****
****      DESCRIBE TABLE gt_matdoc LINES lv_lines.
****      CHECK lv_lines > 0.
****
****      CASE gs_data_lake-priority.
****        WHEN c_main.
****          SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_matdoc WHERE mblnr = gt_matdoc-mblnr AND  mjahr = gt_matdoc-mjahr INTO CORRESPONDING FIELDS OF TABLE <lt_tab>.
****        WHEN c_secondary.
****          REFRESH :<lt_tab>.
****          SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_matdoc WHERE mblnr = gt_matdoc-mblnr AND  mjahr = gt_matdoc-mjahr INTO CORRESPONDING FIELDS OF TABLE <lt_tab>.
****        WHEN c_special.
****          REFRESH :<lt_tab>.
****          SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_matdoc WHERE matnr = gt_matdoc-matbf AND  werks = gt_matdoc-werks INTO CORRESPONDING FIELDS OF TABLE <lt_tab>.
****      ENDCASE.
****
****      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
****        IF i_alias = abap_true.
****          CALL METHOD zoncl_json_document=>create_with_data_alias
****            EXPORTING
****              data          = <lt_tab>
****              alias         = gt_columns[]
****              table         = gs_data_lake-tabname
****            RECEIVING
****              json_document = json_data.
****        ELSE.
****          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
****        ENDIF.
****        ls_datas-data   = json_data->get_json( ).
****        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
****          APPEND gs_metadata TO gt_metadata.
****          CLEAR  gs_data.
****          APPEND ls_datas-data TO gs_data-data[].
****          APPEND gs_data TO gt_data.
****        ENDIF.
****      ENDIF.
****
***** Send the json
****      REFRESH gt_key.
****      LOOP AT gt_matdoc INTO ls_matdoc.
****        CONCATENATE ls_matdoc-mjahr ls_matdoc-mblnr INTO gs_key-key.
****        APPEND gs_key TO gt_key.
****      ENDLOOP.
****      CLEAR: lv_size, lv_records.
****      PERFORM send_json_with_log USING i_conf i_dest i_alias
****                              CHANGING lv_size lv_records.
****
****      gv_size    = gv_size + lv_size.
****      gv_records = gv_records + lv_records.
****      CLEAR gs_metadata.
****      REFRESH gt_metadata[].
****      REFRESH gt_data[].
****      FREE json_data.
****      FREE json_doc.
*****      DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
****
****    ENDLOOP.
****    REFRESH: gt_matdoc[].
****
****  ENDWHILE.
****
****
****  PERFORM save_log USING i_conf i_log CHANGING gt_return[].
****  REFRESH gt_return.
****
****  e_size = gv_size.
****  e_records = gv_records.
***
***ENDFORM.                    "get_metadata_inventory
***
***
***
****&---------------------------------------------------------------------*
****&      Form  GET_METADATA_SHIPMENT
****&---------------------------------------------------------------------*
****       text
****----------------------------------------------------------------------*
****  -->  p1        text
****  <--  p2        text
****----------------------------------------------------------------------*
***FORM get_metadata_shipment TABLES   t_so      TYPE zon_trsdsselopt
***                                     t_options TYPE zon_ttrsdsselopt
***                              USING  i_obj     TYPE zonta_data_lake
***                                     i_conf    TYPE zonta_cust_dl
***                                     i_out     TYPE c
***                                     i_log     TYPE c
***                                     i_dest    TYPE rfcdest
***                                     i_alias   TYPE boolean
***                            CHANGING e_size    TYPE zonde_num30
***                                     e_records TYPE zonde_num30.
***
***
***
***  DATA: lt_data       TYPE TABLE OF string,
***        ls_data       TYPE  string,
***        lt_rfc_db_fld TYPE TABLE OF rfc_db_fld,
***        ls_rfc_db_fld TYPE rfc_db_fld,
***        lr_itab       TYPE REF TO data,
***        lv_tab        TYPE dd02l-tabname,
***        lt_vttk_all   TYPE STANDARD TABLE OF vttk,
***        ls_datas      TYPE zonst_data,
***        lv_lines      TYPE i,
***        json_doc      TYPE REF TO zoncl_json_document,
***        json_data     TYPE REF TO zoncl_json_document,
***        lv_max        TYPE i,
***        lv_registros  TYPE i,
***        lv_size       TYPE zonde_num30,
***        lv_key        TYPE string,
***        lv_fields     TYPE string,
***        lt_return     TYPE zontt_bapiret2_t,
***        ls_return     TYPE zonst_bapiret2,
***        lv_response   TYPE string,
***        lv_records    TYPE zonde_num30.
***
****  DATA: rl_mjahr TYPE RANGE OF mjahr,
****        rl_mblnr TYPE RANGE OF mblnr.
***
***  DATA: lt_where  TYPE STANDARD TABLE OF ty_clause
***                  WITH DEFAULT KEY.
***
***  DATA: ls_opt   TYPE  zon_strsdsselopt,
***        lt_tknum TYPE  zon_trsdsselopt,
***        lt_erdat TYPE  zon_trsdsselopt.
***
***  DATA: lv_counter TYPE i.
***
***  FIELD-SYMBOLS:
***    <lt_tab>    TYPE table,
***    <lv_fldval> TYPE any.
***
***  lv_max = i_conf-no_registros.
***
***
***  SELECT *
***    INTO  TABLE gt_data_lake
***    FROM  zonta_data_lake
***    WHERE cdobjcl = i_conf-cdobjcl
***      AND mestyp  = i_conf-mestyp.
***
***  SORT gt_data_lake BY priority.
***  IF lines( gt_data_lake ) > 0.
***    SELECT *
***      INTO TABLE gt_columns
***      FROM zonta_dl_columns
***      FOR ALL ENTRIES IN gt_data_lake
***      WHERE tabname = gt_data_lake-tabname.
***    SORT gt_columns BY tabname fldname.
***  ENDIF.
***
***  SELECT SINGLE *
***    INTO data(ls_obj)
***    FROM zonta_obj_dl
***    WHERE cdobjcl = i_conf-cdobjcl.
***
***  LOOP AT t_options INTO ls_opt.
***    CASE ls_opt-fieldnm.
***      WHEN 'TKNUM'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_tknum[].
***      WHEN 'ERDATS'.
***        MOVE-CORRESPONDING ls_opt-options[] TO lt_erdat[].
***    ENDCASE.
***  ENDLOOP.
***
***
***  READ TABLE gt_data_lake INTO gs_data_lake INDEX 1.
***  IF sy-subrc = 0.
***    lv_tab = gs_data_lake-tabname.
***    REFRESH :lt_rfc_db_fld,lt_data.
***    CLEAR: ls_data.
***    REFRESH gt_vttk[].
***
***    IF NOT lt_tknum IS INITIAL OR NOT lt_erdat IS INITIAL.
***      SELECT *  FROM vttk INTO TABLE gt_vttk  WHERE tknum IN lt_tknum AND erdat IN lt_erdat[].
***    ENDIF.
***
***    IF lines( gt_vttk ) = 0.
***      gv_error = abap_true.
***    ENDIF.
***  ENDIF.
***
***  lt_vttk_all[] = gt_vttk[].
***  DESCRIBE TABLE lt_vttk_all LINES data(lv_totall).
***  lv_registros = lv_totall.
***  WHILE lv_registros > 0 .
***
***    CHECK gv_error = abap_false.
***    DESCRIBE TABLE lt_vttk_all LINES lv_totall.
***    lv_registros = lv_totall.
***
***    REFRESH gt_vttk[].
***
***    LOOP AT lt_vttk_all INTO data(ls_vttk).
***      APPEND INITIAL LINE TO gt_vttk ASSIGNING field-symbol(<lfs_vttk>).
***      MOVE-CORRESPONDING ls_vttk TO <lfs_vttk>.
***      DELETE TABLE lt_vttk_all FROM ls_vttk.
***      lv_counter = lv_counter + 1.
***      IF lv_counter = lv_max.
***        EXIT.
***      ENDIF.
***    ENDLOOP.
***    lv_counter = 0.
***    DESCRIBE TABLE lt_vttk_all LINES lv_registros.
***
***    LOOP AT gt_data_lake INTO gs_data_lake.
***
***      lv_tab = gs_data_lake-tabname.
***      PERFORM get_metadata_columns USING i_out i_alias.
***      CLEAR lr_itab.
***      CREATE DATA lr_itab TYPE HANDLE go_tdescr.
***
***      ASSIGN lr_itab->* TO <lt_tab>.
***      REFRESH :lt_rfc_db_fld,lt_data.
***      CLEAR: ls_data.
***
***      DATA w_meta TYPE zonst_rfc_db_fld.
***      DATA w_data TYPE rfc_db_fld.
***      LOOP AT gs_metadata-metadata INTO w_meta.
***        MOVE-CORRESPONDING w_meta TO w_data.
***        APPEND w_data TO lt_rfc_db_fld.
***      ENDLOOP.
****  MOVE-CORRESPONDING gs_metadata-metadata[] TO lt_rfc_db_fld[]    .
***      PERFORM get_fields_clause USING lv_tab CHANGING lv_fields.
***
***      CHECK gv_error = abap_false.
***
***      DESCRIBE TABLE gt_vttk LINES lv_lines.
***      CHECK lv_lines > 0.
***
***      CASE gs_data_lake-priority.
***        WHEN c_main.
***          SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vttk WHERE tknum = gt_vttk-tknum INTO CORRESPONDING FIELDS of TABLE <lt_tab>.
***        WHEN c_secondary.
***          REFRESH :<lt_tab>.
***          SELECT (lv_fields)  FROM (gs_data_lake-tabname) FOR ALL ENTRIES IN gt_vttk WHERE tknum = gt_vttk-tknum INTO CORRESPONDING FIELDS of TABLE <lt_tab>.
***      ENDCASE.
***
***      IF gv_error_no_data = abap_false AND <lt_tab> IS ASSIGNED AND NOT <lt_tab> IS INITIAL.
***        IF i_alias = abap_true.
***          CALL METHOD zoncl_json_document=>create_with_data_alias
***            EXPORTING
***              data          = <lt_tab>
***              alias         = gt_columns[]
***              table         = gs_data_lake-tabname
***            RECEIVING
***              json_document = json_data.
***        ELSE.
***          json_data = zoncl_json_document=>create_with_data( <lt_tab> ).
***        ENDIF.
***        ls_datas-data   = json_data->get_json( ).
***        IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
***          APPEND gs_metadata TO gt_metadata.
***          CLEAR  gs_data.
***          APPEND ls_datas-data TO gs_data-data[].
***          APPEND gs_data TO gt_data.
***        ENDIF.
***      ENDIF.
***
**** Send the json
***      REFRESH gt_key.
***      LOOP AT gt_vttk INTO ls_vttk.
***        gs_key-key = ls_vttk-tknum.
***        APPEND gs_key TO gt_key.
***      ENDLOOP.
***      CLEAR: lv_size, lv_records.
***      PERFORM send_json_with_log USING i_conf i_dest i_alias
***                              CHANGING lv_size lv_records.
***
***      gv_size    = gv_size + lv_size.
***      gv_records = gv_records + lv_records.
***      CLEAR gs_metadata.
***      REFRESH gt_metadata[].
***      REFRESH gt_data[].
***      FREE json_data.
*****      FREE json_doc.
****      DELETE gt_columns WHERE tabname = gs_data_lake-tabname.
***
***    ENDLOOP.
***    REFRESH: gt_vttk[].
***
***  ENDWHILE.
***
***
***  PERFORM save_log USING i_conf i_log CHANGING gt_return[].
***  REFRESH gt_return.
***
***  e_size = gv_size.
***  e_records = gv_records.
***
***ENDFORM.                    "get_metadata_shipment
