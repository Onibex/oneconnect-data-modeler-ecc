* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_HIST_SPL_S
*&---------------------------------------------------------------------*


SELECTION-SCREEN BEGIN OF BLOCK ba WITH FRAME TITLE text-t15.
PARAMETERS: p_orgst RADIOBUTTON GROUP rada USER-COMMAND proc MODIF ID all, "Org Structure
            p_ordec RADIOBUTTON GROUP rada DEFAULT 'X' MODIF ID all, "Sales
            p_procp RADIOBUTTON GROUP rada MODIF ID all,  "Procure to pay
            p_pplan RADIOBUTTON GROUP rada MODIF ID all,  "Production
            p_finan RADIOBUTTON GROUP rada MODIF ID all,  "Finance
            p_invm  RADIOBUTTON GROUP rada MODIF ID all,  "Inventory Management
            doc_sp  RADIOBUTTON GROUP rada MODIF ID all.  "Special
SELECTION-SCREEN END OF BLOCK ba.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-t14.
PARAMETERS: p_tran RADIOBUTTON GROUP al2 MODIF ID al2 USER-COMMAND frad DEFAULT 'X',  "Transactional Data
            p_mast RADIOBUTTON GROUP al2 MODIF ID al2.                                "Master data
SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE text-t02.
* ORDER TO CASH
PARAMETERS: doc_sco RADIOBUTTON GROUP rad MODIF ID msl USER-COMMAND frad1, "Sales contract
            doc_quo RADIOBUTTON GROUP rad MODIF ID msl,                    "Quoutation
            doc_cre RADIOBUTTON GROUP rad MODIF ID msl,                    "Credit memo
            doc_sd1 RADIOBUTTON GROUP rad MODIF ID msl DEFAULT 'X',        "Sales order
            doc_tr  RADIOBUTTON GROUP rad MODIF ID msl,                    "Shipment
            doc_del RADIOBUTTON GROUP rad MODIF ID msl,                    "Delivery
            doc_fac RADIOBUTTON GROUP rad MODIF ID msl,                    "Invoice Sales
            doc_sd  RADIOBUTTON GROUP rad MODIF ID msl,                    "all flow Sales

* ORDER TO PAY
            doc_req RADIOBUTTON GROUP radm USER-COMMAND fradm MODIF ID com, "Request for quotation
            doc_pr  RADIOBUTTON GROUP radm MODIF ID com,                   "Purchase requisition
            doc_mm  RADIOBUTTON GROUP radm MODIF ID com DEFAULT 'X',       "Purchase order
            doc_inb RADIOBUTTON GROUP radm MODIF ID com,                   "Inbound Delivery

* FINANCE
            doc_cop RADIOBUTTON GROUP radn MODIF ID fid USER-COMMAND finc DEFAULT 'X',  "Customer open
            doc_ccl RADIOBUTTON GROUP radn MODIF ID fid,                   "Customer cleared
            doc_sop RADIOBUTTON GROUP radn MODIF ID fid,                   "Supplier open
            doc_scl RADIOBUTTON GROUP radn MODIF ID fid.                   "Supplier cleared
SELECTION-SCREEN END OF BLOCK b3.


SELECTION-SCREEN BEGIN OF BLOCK b10 WITH FRAME TITLE text-t18.
PARAMETERS: doc_ofi RADIOBUTTON GROUP rado MODIF ID org USER-COMMAND frado, "Financial Accounting and Controlling
            doc_olo RADIOBUTTON GROUP rado MODIF ID org,                    "Logicists - General
            doc_osd RADIOBUTTON GROUP rado MODIF ID org DEFAULT 'X',        "Sales and Distribution
            doc_omm RADIOBUTTON GROUP rado MODIF ID org,                    "Materials Management
            doc_ole RADIOBUTTON GROUP rado MODIF ID org,                    "Logistics Execution
            doc_opm RADIOBUTTON GROUP rado MODIF ID org.                    "Plant Maintenance

SELECTION-SCREEN END OF BLOCK b10.



SELECTION-SCREEN BEGIN OF BLOCK b4 WITH FRAME TITLE text-t07.
PARAMETERS:
* Order to cash
  r_matnr  RADIOBUTTON GROUP mad USER-COMMAND mada DEFAULT 'X' MODIF ID mas,   "Material
  r_kunnr  RADIOBUTTON GROUP mad MODIF ID mas,                                 "Customer
  r_pric   RADIOBUTTON GROUP mad MODIF ID mas,                                 "Pricing
* Procure to pay
  r_matnrv RADIOBUTTON GROUP mve USER-COMMAND madv DEFAULT 'X' MODIF ID mpv,   "Material
  r_lifnr  RADIOBUTTON GROUP mve MODIF ID mpv,                                 "Vendor
* Plan to produce
  r_matnrp RADIOBUTTON GROUP mpl USER-COMMAND madp DEFAULT 'X' MODIF ID map,   "Material
  r_bom    RADIOBUTTON GROUP mpl MODIF ID map,                                 "BOM
  r_rou    RADIOBUTTON GROUP mpl MODIF ID map,                                 "Routing
  r_work   RADIOBUTTON GROUP mpl MODIF ID map,                                 "Work Center
* Finance
  r_accts  RADIOBUTTON GROUP mpf USER-COMMAND madf DEFAULT 'X' MODIF ID maf,   "Accounts
  r_costc  RADIOBUTTON GROUP mpf MODIF ID maf,                                 "Cost Center
  r_profc  RADIOBUTTON GROUP mpf MODIF ID maf,                                 "Profit Center

* Organizational Structure Financial Accounting and Controlling
  r_ocomp  RADIOBUTTON GROUP gofi USER-COMMAND mofi DEFAULT 'X' MODIF ID ofi, "Company Codes
  r_occont RADIOBUTTON GROUP gofi MODIF ID ofi, "Credit Cotrol Area
  r_obusi  RADIOBUTTON GROUP gofi MODIF ID ofi, "Business Area
  r_ofunc  RADIOBUTTON GROUP gofi MODIF ID ofi, "Functional Area
  r_ocont  RADIOBUTTON GROUP gofi MODIF ID ofi, "Controlling Area
  r_ooper  RADIOBUTTON GROUP gofi MODIF ID ofi, "Operating Concern

* Organizational Structure Logicists - General
  r_oplan  RADIOBUTTON GROUP golo USER-COMMAND golo DEFAULT 'X' MODIF ID olo, "Plant
  r_oloca  RADIOBUTTON GROUP golo MODIF ID olo, "Location
  r_odivi  RADIOBUTTON GROUP golo MODIF ID olo, "Division

* Organizational Structure  Sales and Distribution
  r_osalo  RADIOBUTTON GROUP gosd USER-COMMAND gosd DEFAULT 'X' MODIF ID osd, "Sales Organization
  r_odist  RADIOBUTTON GROUP gosd MODIF ID osd, "Distribution Channel
  r_osale  RADIOBUTTON GROUP gosd MODIF ID osd, "Sales office
  r_osalg  RADIOBUTTON GROUP gosd MODIF ID osd, "Sales group
* Organizational Structure  Materials Management
  r_ostor  RADIOBUTTON GROUP gomm USER-COMMAND gomm DEFAULT 'X' MODIF ID omm, "Storage Location
  r_opurc  RADIOBUTTON GROUP gomm MODIF ID omm, "Purchasing organization
* Organizational Structure  Logistics Execution
  r_oware  RADIOBUTTON GROUP gole USER-COMMAND gole DEFAULT 'X' MODIF ID ole, "Warehouse Number
  r_oship  RADIOBUTTON GROUP gole MODIF ID ole, "Shipping point
  r_oload  RADIOBUTTON GROUP gole MODIF ID ole, "Loading Point
  r_otppt  RADIOBUTTON GROUP gole MODIF ID ole. "Transportation Planning Point
* Organizational Structure Plant Maintenance
*    r_opplan AS CHECKBOX MODIF ID opm. "Planning Plant

SELECTION-SCREEN END OF BLOCK b4.

SELECTION-SCREEN BEGIN OF BLOCK b5 WITH FRAME TITLE text-t03.
PARAMETERS: p_table TYPE zonta_data_lake-tabname MODIF ID spe,
            p_query TYPE string MODIF ID spe.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN POSITION 1.
SELECTION-SCREEN COMMENT 1(79) text-t04 MODIF ID spe.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b5.

SELECTION-SCREEN BEGIN OF BLOCK b6 WITH FRAME TITLE text-t08.

* Order to cash Transactional
* Sales/quotation/contracts
SELECT-OPTIONS:  s_erdat   FOR vbak-audat MODIF ID msl.
SELECT-OPTIONS:  s_badat   FOR eban-badat MODIF ID pur.
SELECT-OPTIONS:  s_aedat   FOR ekko-aedat MODIF ID por.

SELECT-OPTIONS:  s_vbeln   FOR vbak-vbeln MODIF ID sal,
                 s_auart   FOR vbak-auart MODIF ID sal,
                 s_bukrss  FOR vbak-bukrs_vf MODIF ID sal,
                 s_vkorgs  FOR vbak-vkorg MODIF ID sal,
                 s_kunnrs  FOR vbak-kunnr MODIF ID sal.

* Invoice
SELECT-OPTIONS:  s_vbeln2  FOR vbrk-vbeln MODIF ID sas.
SELECT-OPTIONS:  s_vbelnf  FOR vbrk-vbeln MODIF ID fac,
                 s_fkart   FOR vbrk-fkart MODIF ID fac.

* Delivery
SELECT-OPTIONS:  s_vbelnd  FOR likp-vbeln MODIF ID del,
                 s_lfart   FOR likp-lfart MODIF ID del.

* Shipments
SELECT-OPTIONS:  s_tknum   FOR vttk-tknum MODIF ID tr.

* Order to cash Master data
SELECT-OPTIONS: s_matnr  FOR mara-matnr MODIF ID mam,
                s_mtart  FOR mara-mtart MODIF ID mam,
                s_matkl  FOR mara-matkl MODIF ID mam,
                s_werks  FOR mard-werks MODIF ID mam,
                s_lgort  FOR mard-lgort MODIF ID mam,
                s_kunnr  FOR kna1-kunnr MODIF ID mak,
                s_vkorg  FOR knvv-vkorg MODIF ID mak,
                s_vtweg  FOR knvv-vtweg MODIF ID mak,
                s_spart  FOR knvv-spart MODIF ID mak,
                s_spras  FOR makt-spras MODIF ID mam,
                s_tabn   FOR dd02l-tabname MODIF ID mpr,
                s_knumh  FOR konh-knumh MODIF ID mpr,
                s_kappl  FOR konh-kappl MODIF ID mpr,
                s_kschl  FOR konh-kschl MODIF ID mpr.

* Order to pay Master data
* Vendor
SELECT-OPTIONS:   s_lifnr  FOR lfa1-lifnr MODIF ID mav,
                  s_bukrs  FOR lfb1-bukrs MODIF ID mav,
                  s_ktokk  FOR lfa1-ktokk MODIF ID mav.

* Purchase orders Transactional
SELECT-OPTIONS:  s_datep   FOR ekko-aedat MODIF ID psl,
                 s_ebeln   FOR ekko-ebeln MODIF ID por,
                 s_bsart   FOR ekko-bsart MODIF ID por,
                 s_ekorg   FOR ekko-ekorg MODIF ID por,
                 s_bukrsp  FOR ekko-bukrs MODIF ID por,
                 s_lifnrp  FOR ekko-lifnr MODIF ID por.

* Purchase Requisition
SELECT-OPTIONS:  s_banfn   FOR eban-banfn MODIF ID pur,
                 s_bsartp  FOR eban-bsart MODIF ID pur.

* Production Orders Transactional
SELECT-OPTIONS:  s_aufnr   FOR afko-aufnr MODIF ID pp,
                 s_gltrp   FOR afko-gltrp MODIF ID pp,
                 s_gstrp   FOR afko-gstrp MODIF ID pp,
                 s_ftrms   FOR afko-ftrms MODIF ID pp,
                 s_gltrs   FOR afko-gltrs MODIF ID pp,
                 s_gstrs   FOR afko-gstrs MODIF ID pp,
                 s_gstri   FOR afko-gstri MODIF ID pp,
                 s_getri   FOR afko-getri MODIF ID pp.

* Inventory Management Transactional
SELECT-OPTIONS:  s_matni  FOR mseg-matbf MODIF ID min,
                 s_werki  FOR mseg-werks MODIF ID min,
                 s_lgori  FOR mseg-lgort MODIF ID min,
                 s_mtari  FOR mara-mtart MODIF ID min,
                 s_matki  FOR mara-matkl MODIF ID min.

* Plan to produce Master Data
* BOM
SELECT-OPTIONS: s_matnrb  FOR mast-matnr MODIF ID mbo,
                s_werksb  FOR mast-werks MODIF ID mbo,
                s_stlanb  FOR mast-stlan MODIF ID mbo,
                s_stlnrb  FOR mast-stlnr MODIF ID mbo,
                s_stlalb  FOR mast-stlal MODIF ID mbo,
                s_andatb  FOR stpo-andat MODIF ID mbo,
                s_datuvb  FOR stpo-datuv MODIF ID mbo.

* ROUTINGS
SELECT-OPTIONS: s_aufpl  FOR afvv-aufpl MODIF ID mro,
                s_aplzl  FOR afvv-aplzl MODIF ID mro.

* Work Center
SELECT-OPTIONS: s_objty  FOR crhd-objty MODIF ID mwo,
                s_objid  FOR crhd-objid MODIF ID mwo,
                s_begda  FOR crhd-begda MODIF ID mwo.

* FINANCE Transactional
*Customer/Supplier
SELECT-OPTIONS: s_bukrsf FOR bsid-bukrs MODIF ID bkp,
                s_kunnrf FOR bsid-kunnr MODIF ID bkc,
                s_lifnrf FOR bsik-lifnr MODIF ID bks,
                s_augdtf FOR bsid-augdt MODIF ID bkp,
                s_gjahrf FOR bsid-gjahr MODIF ID bkp,
                s_belnrf FOR bsid-belnr MODIF ID bkp,
                s_budatf FOR bsid-budat MODIF ID bkp.


* FINANCE Master Data
* Accounts
SELECT-OPTIONS: s_ktopla  FOR ska1-ktopl MODIF ID act,
                s_bukrsa  FOR skb1-bukrs MODIF ID act,
                s_saknra  FOR ska1-saknr MODIF ID act,
                s_hbkida  FOR skb1-hbkid MODIF ID act,
                s_hktida  FOR skb1-hktid MODIF ID act,
                s_erdata  FOR ska1-erdat MODIF ID act.
* Costs Center
SELECT-OPTIONS: s_kokrsa  FOR csks-kokrs MODIF ID acs,
                s_kostla  FOR csks-kostl MODIF ID acs,
                s_datbia  FOR csks-datbi MODIF ID acs.
* Profit Center
SELECT-OPTIONS: s_prctrc  FOR cepc-prctr MODIF ID apc,
                s_datbic  FOR cepc-datbi MODIF ID apc,
                s_kokrsc  FOR cepc-kokrs MODIF ID apc,
                s_databc  FOR cepc-datab MODIF ID apc.

* Organizational Structure
* Financial Accounting and CO - Company Codes
SELECT-OPTIONS: s_bukrs1 FOR t001-bukrs  MODIF ID  ofc .
* Financial Accounting and CO - Credit Control Area
SELECT-OPTIONS: s_kkber  FOR t014-kkber  MODIF ID ofa.
* Financial Accounting and CO - Business Area
SELECT-OPTIONS: s_gsber  FOR tgsb-gsber  MODIF ID ofb.
* Financial Accounting and CO - Functional Area
SELECT-OPTIONS: s_fkber  FOR tfkb-fkber  MODIF ID off.
* Financial Accounting and CO - Controlling Area
SELECT-OPTIONS: s_kokrs1 FOR tka01-kokrs MODIF ID ofo.
* Financial Accounting and CO - Operating Concern
SELECT-OPTIONS: s_erkrs  FOR tkeb-erkrs  MODIF ID ofp,
                s_saprl  FOR tkeb-saprl  MODIF ID ofp.

* Logistics General - Plant
SELECT-OPTIONS: s_werks1 FOR t001w-werks MODIF ID olp.
* Logistics General - Location
SELECT-OPTIONS: "s_werks2 FOR t499s-werks MODIF ID oll,
                s_stand  FOR t499s-stand MODIF ID oll.
* Logistics General - Division
SELECT-OPTIONS: s_spart1 FOR tspa-spart  MODIF ID old.


* Sales and Distribution - Sales Organization
SELECT-OPTIONS: s_vkorg1 FOR tvko-vkorg  MODIF ID oss.
* Sales and Distribution - Distribution Channel
SELECT-OPTIONS: s_vtweg1 FOR tvtw-vtweg  MODIF ID osz.
* Sales and Distribution - Sales Office
SELECT-OPTIONS: s_vkbur FOR tvbur-vkbur  MODIF ID oso.
* Sales and Distribution - Sales Group
SELECT-OPTIONS: s_vkgrp FOR tvkgr-vkgrp  MODIF ID osg.


* Materials Management - Storage location
*SELECT-OPTIONS: s_werks3 FOR t001l-werks MODIF ID omw.
SELECT-OPTIONS: s_lgort2 FOR t001l-lgort MODIF ID omw.
* Materials Management - Purchasing organization
SELECT-OPTIONS: s_ekorg2 FOR t024e-ekorg MODIF ID ome.

* Logistics Execution - Warehouse number
SELECT-OPTIONS: s_lgnum FOR t300-lgnum MODIF ID olw.
* Logistics Execution - Shipping point
SELECT-OPTIONS: s_vstel FOR tvst-vstel MODIF ID olv.
* Logistics Execution - Loading point
SELECT-OPTIONS: "s_vstel2 FOR tvla-vstel MODIF ID olx,
                s_lstel  FOR tvla-lstel MODIF ID olx.
* Logistics Execution - Transportation planning point
SELECT-OPTIONS: s_tplst  FOR ttds-tplst MODIF ID olt.

* Plant Maintenance - Planning plant
SELECT-OPTIONS: s_iwerk   FOR T399I-iwerk MODIF ID opz.
SELECT-OPTIONS: s_spraso  FOR tvkot-spras MODIF ID oal.


SELECTION-SCREEN END OF BLOCK b6.

SELECTION-SCREEN BEGIN OF BLOCK b7 WITH FRAME TITLE text-t09.
*  PARAMETERS: p_string RADIOBUTTON GROUP 99 MODIF ID all,
*              p_saptyp RADIOBUTTON GROUP 99 DEFAULT 'X' MODIF ID all.
*  SELECTION-SCREEN SKIP 1.
*  PARAMETERS: p_field RADIOBUTTON GROUP 98 MODIF ID all,
*              p_alias RADIOBUTTON GROUP 98 DEFAULT 'X' MODIF ID all.
*
**SELECTION-SCREEN END OF BLOCK b7.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 5(14) comment1.
PARAMETERS: p_string RADIOBUTTON GROUP 99 MODIF ID all.
SELECTION-SCREEN COMMENT 30(14) comment2.
PARAMETERS: p_saptyp RADIOBUTTON GROUP 99 DEFAULT 'X' MODIF ID all.
SELECTION-SCREEN END OF LINE.


SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 5(14) comment3.
PARAMETERS: p_field RADIOBUTTON GROUP 98 MODIF ID all.
SELECTION-SCREEN COMMENT 30(14) comment4.
PARAMETERS: p_alias RADIOBUTTON GROUP 98 DEFAULT 'X' MODIF ID all.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 5(14) comment5.
PARAMETERS: p_ntab RADIOBUTTON GROUP 97 MODIF ID all DEFAULT 'X'.
SELECTION-SCREEN COMMENT 30(14) comment6.
PARAMETERS: p_kdoc RADIOBUTTON GROUP 97 MODIF ID all.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK b7.


SELECTION-SCREEN BEGIN OF BLOCK b8 WITH FRAME TITLE text-t16.
PARAMETERS: p_loga RADIOBUTTON GROUP log DEFAULT 'X' MODIF ID all,
            p_loge RADIOBUTTON GROUP log MODIF ID all,
            p_logn RADIOBUTTON GROUP log MODIF ID all.

SELECTION-SCREEN END OF BLOCK b8.


SELECTION-SCREEN BEGIN OF BLOCK b9 WITH FRAME TITLE text-t17.
PARAMETERS: p_dest TYPE rfcdest MODIF ID all.
SELECTION-SCREEN END OF BLOCK b9.
