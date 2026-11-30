* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
class ZONCL_ONECONNECT_VALUES definition
  public
  final
  create public .

public section.

  constants PROCESS_ANY type ZONDE_PROCESO value 'ANY'. "#EC NOTEXT
  constants PROCESS_VENDOR type ZONDE_PROCESO value 'VENDOR'. "#EC NOTEXT
  constants PROCESS_CUSTOMER type ZONDE_PROCESO value 'CUSTOMER'. "#EC NOTEXT
  constants PROCESS_PURCHASE_RQF type ZONDE_PROCESO value 'PURCHASE_RQF'. "#EC NOTEXT
  constants PROCESS_PURCHASE type ZONDE_PROCESO value 'PURCHASE'. "#EC NOTEXT
  constants PROCESS_INVMGMT type ZONDE_PROCESO value 'INVENTORY'. "#EC NOTEXT
  constants PROCESS_INVMGMT_INI type ZONDE_PROCESO value 'INVENTORY_INI'. "#EC NOTEXT
  constants PROCESS_MATERIAL type ZONDE_PROCESO value 'MATERIAL'. "#EC NOTEXT
  constants PROCESS_PROD_ORDER type ZONDE_PROCESO value 'PRODUCTION'. "#EC NOTEXT
  constants PROCESS_SHIPMENT type ZONDE_PROCESO value 'SHIPMENT'. "#EC NOTEXT
  constants PROCESS_PREQUISITION type ZONDE_PROCESO value 'PREQUISITION'. "#EC NOTEXT
  constants PROCESS_QUOTATION type ZONDE_PROCESO value 'QUOTATION'. "#EC NOTEXT
  constants PROCESS_SALES type ZONDE_PROCESO value 'SALES'. "#EC NOTEXT
  constants PROCESS_WORKC type ZONDE_PROCESO value 'WORK_CENTER'. "#EC NOTEXT
  constants PROCESS_COSTC type ZONDE_PROCESO value 'COST_CENTER'. "#EC NOTEXT
  constants PROCESS_PROFITC type ZONDE_PROCESO value 'PROFIT_CENTER'. "#EC NOTEXT
  constants PROCESS_BOM type ZONDE_PROCESO value 'BILL_OF_MATERIALS'. "#EC NOTEXT
  constants PROCESS_ROUTINGS type ZONDE_PROCESO value 'ROUTINGS'. "#EC NOTEXT
  constants PROCESS_ACCOUNT type ZONDE_PROCESO value 'ACCOUNT'. "#EC NOTEXT
  constants PROCESS_ACCT_DOC_CUSTOMER type ZONDE_PROCESO value 'ACCT_DOC_CUSTOMER'. "#EC NOTEXT
  constants PROCESS_ACCT_DOC_AUTOMATIC type ZONDE_PROCESO value 'ACCT_DOC_AUTOMATIC'. "#EC NOTEXT
  constants PROCESS_ORG_STRUCTURE type ZONDE_PROCESO value 'ORG_STRUCTURE'. "#EC NOTEXT
  constants PROCESS_ACCT_DOC_SUPPLIER type ZONDE_PROCESO value 'ACCT_DOC_SUPPLIER'. "#EC NOTEXT
  constants PROCESS_HCM_TABLES type ZONDE_PROCESO value 'HCM_TABLES'. "#EC NOTEXT
  constants PROCESS_PRICING type ZONDE_PROCESO value 'PRICING'. "#EC NOTEXT
  constants OBJECT_SALES type CDOBJECTCL value 'BUS2032'. "#EC NOTEXT
  constants OBJECT_VENDOR type CDOBJECTCL value 'BUS10062'. "#EC NOTEXT
  constants OBJECT_CUSTOMER type CDOBJECTCL value 'BUS10061'. "#EC NOTEXT
  constants OBJECT_PRODORDER type CDOBJECTCL value 'BUS2005'. "#EC NOTEXT
  constants OBJECT_PURCHASE type CDOBJECTCL value 'BUS2012'. "#EC NOTEXT
  constants OBJECT_INVMGMT type CDOBJECTCL value 'BUS2017'. "#EC NOTEXT
  constants OBJECT_MATERIAL type CDOBJECTCL value 'BUS1001'. "#EC NOTEXT
  constants OBJECT_PREQUISITION type CDOBJECTCL value 'BUS2105'. "#EC NOTEXT
  constants OBJECT_SALES_INVOICE type CDOBJECTCL value 'BUS2144'. "#EC NOTEXT
  constants OBJECT_SALES_DELIVERY type CDOBJECTCL value 'BUS6050'. "#EC NOTEXT
  constants OBJECT_QUOTATION type CDOBJECTCL value 'BUS2011'. "#EC NOTEXT
  constants OBJECT_SHIPMENT type CDOBJECTCL value 'BUS0005'. "#EC NOTEXT
  constants OBJECT_WORKC type CDOBJECTCL value 'BUS0011'. "#EC NOTEXT
  constants OBJECT_BOM type CDOBJECTCL value 'BUS1002'. "#EC NOTEXT
  constants OBJECT_ROUTINGS type CDOBJECTCL value 'BUS1012'. "#EC NOTEXT
  constants OBJECT_ACCOUNT type CDOBJECTCL value 'BUS3014'. "#EC NOTEXT
  constants OBJECT_COSTC type CDOBJECTCL value 'BUS0012'. "#EC NOTEXT
  constants OBJECT_PROFITC type CDOBJECTCL value 'BUS0015'. "#EC NOTEXT
  constants OBJECT_ACCT_DOC_CUSTOMER type CDOBJECTCL value 'BUS60351'. "#EC NOTEXT
  constants OBJECT_ACCT_DOC_SUPPLIER type CDOBJECTCL value 'BUS60352'. "#EC NOTEXT
  constants OBJECT_ACCT_DOC_AUTOMATIC type CDOBJECTCL value 'BUS60353'. "#EC NOTEXT
  constants OBJECT_COMPANY_CODE type CDOBJECTCL value 'BUS0002'. "#EC NOTEXT
  constants OBJECT_BUSINESS_AREA type CDOBJECTCL value 'BUS0003'. "#EC NOTEXT
  constants OBJECT_CONTROLLING_AREA type CDOBJECTCL value 'BUS0004'. "#EC NOTEXT
  constants OBJECT_LOADING_POINT type CDOBJECTCL value 'BUS0005001'. "#EC NOTEXT
  constants OBJECT_SALES_ORG type CDOBJECTCL value 'BUS0006'. "#EC NOTEXT
  constants OBJECT_DIVISION type CDOBJECTCL value 'BUS0006002'. "#EC NOTEXT
  constants OBJECT_DISTR_CHANNEL type CDOBJECTCL value 'BUS0006003'. "#EC NOTEXT
  constants OBJECT_SALES_OFFICE type CDOBJECTCL value 'BUS0006004'. "#EC NOTEXT
  constants OBJECT_SALES_GROUP type CDOBJECTCL value 'BUS0006005'. "#EC NOTEXT
  constants OBJECT_PURCH_ORG type CDOBJECTCL value 'BUS0007'. "#EC NOTEXT
  constants OBJECT_PLANT type CDOBJECTCL value 'BUS0008'. "#EC NOTEXT
  constants OBJECT_STORAGE_LOC type CDOBJECTCL value 'BUS0008001'. "#EC NOTEXT
  constants OBJECT_PLANNING_PLANT type CDOBJECTCL value 'BUS0008003'. "#EC NOTEXT
  constants OBJECT_WAREHOUSE type CDOBJECTCL value 'BUS0009'. "#EC NOTEXT
  constants OBJECT_OPERATING_CONCERN type CDOBJECTCL value 'BUS0017'. "#EC NOTEXT
  constants OBJECT_PLANNING_POINT type CDOBJECTCL value 'BUS0021'. "#EC NOTEXT
  constants OBJECT_CONTROL_AREA type CDOBJECTCL value 'BUS0022'. "#EC NOTEXT
  constants OBJECT_FUNCTIONAL_AREA type CDOBJECTCL value 'BUS0023'. "#EC NOTEXT
  constants OBJECT_LOCATION type CDOBJECTCL value 'BUS0031'. "#EC NOTEXT
  constants OBJECT_SHIPPING_POINT type CDOBJECTCL value 'BUS0005'. "#EC NOTEXT
  constants OBJECT_HCM_TABLES type CDOBJECTCL value 'BUS1065'. "#EC NOTEXT
  constants OBJECT_PRICING type CDOBJECTCL value 'BUS1171'. "#EC NOTEXT
  constants TYPE_TRANSACTIONAL type ZONDE_TIPO value 'T'. "#EC NOTEXT
  constants TYPE_MASTER_DATA type ZONDE_TIPO value 'D'. "#EC NOTEXT
  constants PARAM_VBPA_VBAK type RVARI_VNAM value 'VBPA_PARVW_VBAK'. "#EC NOTEXT
  constants PARAM_VBPA_VBRK type RVARI_VNAM value 'VBPA_PARVW_VBRK'. "#EC NOTEXT
  constants PARAM_KONV_COND type RVARI_VNAM value 'KONV_PRICE_COND'. "#EC NOTEXT
  constants USE_ALIAS type RVARI_VNAM value 'USE_ALIAS'. "#EC NOTEXT
  constants RFC_DESTINATION type RVARI_VNAM value 'RFC_DESTINATION'. "#EC NOTEXT
  constants V_ERROR type STRING value 'ERROR'. "#EC NOTEXT
  constants V_SUCC type STRING value 'SUCC'. "#EC NOTEXT
  constants JSON_ITAB type STRING value '{ "itab"'. "#EC NOTEXT
  constants JSON_DATA type STRING value ', "data"'. "#EC NOTEXT
  constants JSON_CODE_OK type STRING value 'errorCode":0'. "#EC NOTEXT
  constants JSON_RCODE_OK type STRING value '201'. "#EC NOTEXT
  constants NODE_CUSTOMIZING type TV_NODEKEY value 'CONF'. "#EC NOTEXT
  constants NODE_EXECUTION type TV_NODEKEY value 'EXEC'. "#EC NOTEXT
  constants SO_VBELN type CHAR5 value 'VBELN'. "#EC NOTEXT
  constants SO_VBELN2 type CHAR6 value 'VBELN2'. "#EC NOTEXT
  constants SO_AUART type CHAR5 value 'AUART'. "#EC NOTEXT
  constants SO_VBELNF type CHAR6 value 'VBELNF'. "#EC NOTEXT
  constants SO_FKART type CHAR5 value 'FKART'. "#EC NOTEXT
  constants SO_VBELND type CHAR6 value 'VBELND'. "#EC NOTEXT
  constants SO_BSART type CHAR5 value 'BSART'. "#EC NOTEXT
  constants SO_EBELN type CHAR5 value 'EBELN'. "#EC NOTEXT
  constants SO_BADAT type CHAR5 value 'BADAT'. "#EC NOTEXT
  constants SO_AEDAT type CHAR5 value 'AEDAT'. "#EC NOTEXT
  constants SO_BANFN type CHAR5 value 'BANFN'. "#EC NOTEXT
  constants SO_BSARTP type CHAR6 value 'BSARTP'. "#EC NOTEXT
  constants SO_MATNR type CHAR5 value 'MATNR'. "#EC NOTEXT
  constants SO_KUNNR type CHAR5 value 'KUNNR'. "#EC NOTEXT
  constants SO_AUFNR type CHAR5 value 'AUFNR'. "#EC NOTEXT
  constants SO_MTART type CHAR5 value 'MTART'. "#EC NOTEXT
  constants SO_MATKL type CHAR5 value 'MATKL'. "#EC NOTEXT
  constants SO_WERKS type CHAR5 value 'WERKS'. "#EC NOTEXT
  constants SO_LGORT type CHAR5 value 'LGORT'. "#EC NOTEXT
  constants SO_VKORG type CHAR5 value 'VKORG'. "#EC NOTEXT
  constants SO_LFART type CHAR5 value 'LFART'. "#EC NOTEXT
  constants SO_VTWEG type CHAR5 value 'VTWEG'. "#EC NOTEXT
  constants SO_VKBUR type CHAR5 value 'VKBUR'. "#EC NOTEXT
  constants SO_VKGRP type CHAR5 value 'VKGRP'. "#EC NOTEXT
  constants SO_SPART type CHAR5 value 'SPART'. "#EC NOTEXT
  constants SO_LIFNR type CHAR5 value 'LIFNR'. "#EC NOTEXT
  constants SO_BUKRS type CHAR5 value 'BUKRS'. "#EC NOTEXT
  constants SO_KTOKK type CHAR5 value 'KTOKK'. "#EC NOTEXT
  constants SO_MBLNR type CHAR5 value 'MBLNR'. "#EC NOTEXT
  constants SO_MJAHR type CHAR5 value 'MJAHR'. "#EC NOTEXT
  constants SO_DATE type CHAR4 value 'DATE'. "#EC NOTEXT
  constants SO_ERDAT type CHAR5 value 'ERDAT'. "#EC NOTEXT
  constants SO_ERDATS type CHAR6 value 'ERDATS'. "#EC NOTEXT
  constants SO_TKNUM type CHAR5 value 'TKNUM'. "#EC NOTEXT
  constants SO_GLTRP type CHAR5 value 'GLTRP'. "#EC NOTEXT
  constants SO_GSTRP type CHAR5 value 'GSTRP'. "#EC NOTEXT
  constants SO_FTRMS type CHAR5 value 'FTRMS'. "#EC NOTEXT
  constants SO_GLTRS type CHAR5 value 'GLTRS'. "#EC NOTEXT
  constants SO_GSTRS type CHAR5 value 'GSTRS'. "#EC NOTEXT
  constants SO_GSTRI type CHAR5 value 'GSTRI'. "#EC NOTEXT
  constants SO_GETRI type CHAR5 value 'GETRI'. "#EC NOTEXT
  constants SO_MATNI type CHAR5 value 'MATNI'. "#EC NOTEXT
  constants SO_WERKI type CHAR5 value 'WERKI'. "#EC NOTEXT
  constants SO_LGORI type CHAR5 value 'LGORI'. "#EC NOTEXT
  constants SO_BUDAI type CHAR5 value 'BUDAI'. "#EC NOTEXT
  constants SO_MTARI type CHAR5 value 'MTARI'. "#EC NOTEXT
  constants SO_MATKI type CHAR5 value 'MATKI'. "#EC NOTEXT
  constants SO_VBTYP type CHAR5 value 'VBTYP'. "#EC NOTEXT
  constants SO_BWARI type CHAR5 value 'BWARI'. "#EC NOTEXT
  constants SO_SPRAS type CHAR5 value 'SPRAS'. "#EC NOTEXT
  constants SO_STLTY type CHAR5 value 'STLTY'. "#EC NOTEXT
  constants SO_STLNR type CHAR5 value 'STLNR'. "#EC NOTEXT
  constants SO_STLAN type CHAR5 value 'STLAN'. "#EC NOTEXT
  constants SO_STLAL type CHAR5 value 'STLAL'. "#EC NOTEXT
  constants SO_STKOZ type CHAR5 value 'STKOZ'. "#EC NOTEXT
  constants SO_ANDAT type CHAR5 value 'ANDAT'. "#EC NOTEXT
  constants SO_DATUV type CHAR5 value 'DATUV'. "#EC NOTEXT
  constants SO_AUFPL type CHAR5 value 'AUFPL'. "#EC NOTEXT
  constants SO_RSNUM type CHAR5 value 'RSNUM'. "#EC NOTEXT
  constants SO_BDTER type CHAR5 value 'BDTER'. "#EC NOTEXT
  constants SO_KOKRS type CHAR5 value 'KOKRS'. "#EC NOTEXT
  constants SO_KOSTL type CHAR5 value 'KOSTL'. "#EC NOTEXT
  constants SO_DATAB type CHAR5 value 'DATAB'. "#EC NOTEXT
  constants SO_DATBI type CHAR5 value 'DATBI'. "#EC NOTEXT
  constants SO_PRCTR type CHAR5 value 'PRCTR'. "#EC NOTEXT
  constants SO_KTOPL type CHAR5 value 'KTOPL'. "#EC NOTEXT
  constants SO_SAKNR type CHAR5 value 'SAKNR'. "#EC NOTEXT
  constants SO_HBKID type CHAR5 value 'HBKID'. "#EC NOTEXT
  constants SO_HKTID type CHAR5 value 'HKTID'. "#EC NOTEXT
  constants SO_RLDNR type CHAR5 value 'RLDNR'. "#EC NOTEXT
  constants SO_BELNR type CHAR5 value 'BELNR'. "#EC NOTEXT
  constants SO_GJAHR type CHAR5 value 'GJAHR'. "#EC NOTEXT
  constants SO_EKORG type CHAR5 value 'EKORG'. "#EC NOTEXT
  constants SO_LGNUM type CHAR5 value 'LGNUM'. "#EC NOTEXT
  constants SO_VSTEL type CHAR5 value 'VSTEL'. "#EC NOTEXT
  constants SO_LSTEL type CHAR5 value 'LSTEL'. "#EC NOTEXT
  constants SO_TPLST type CHAR5 value 'TPLST'. "#EC NOTEXT
  constants SO_DATEP type CHAR5 value 'DATEP'. "#EC NOTEXT
  constants SO_BSTYP type CHAR5 value 'BSTYP'. "#EC NOTEXT
  constants SO_APLZL type CHAR5 value 'APLZL'. "#EC NOTEXT
  constants SO_OBJTY type CHAR5 value 'OBJTY'. "#EC NOTEXT
  constants SO_OBJID type CHAR5 value 'OBJID'. "#EC NOTEXT
  constants SO_BEGDA type CHAR5 value 'BEGDA'. "#EC NOTEXT
  constants SO_AUGDT type CHAR5 value 'AUGDT'. "#EC NOTEXT
  constants SO_BUDAT type CHAR5 value 'BUDAT'. "#EC NOTEXT
  constants SO_OPEN type CHAR5 value 'OPEN'. "#EC NOTEXT
  constants SO_KKBER type CHAR5 value 'KKBER'. "#EC NOTEXT
  constants SO_GSBER type CHAR5 value 'GSBER'. "#EC NOTEXT
  constants SO_FKBER type CHAR5 value 'FKBER'. "#EC NOTEXT
  constants SO_KOKRS1 type CHAR5 value 'KOKRS'. "#EC NOTEXT
  constants SO_ERKRS type CHAR5 value 'ERKRS'. "#EC NOTEXT
  constants SO_SAPRL type CHAR5 value 'SAPRL'. "#EC NOTEXT
  constants SO_STAND type CHAR5 value 'STAND'. "#EC NOTEXT
  constants SO_ENDDA type CHAR5 value 'ENDDA'. "#EC NOTEXT
  constants SO_INFTY type CHAR5 value 'INFTY'. "#EC NOTEXT
  constants SO_SUBTY type CHAR5 value 'SUBTY'. "#EC NOTEXT
  constants SO_PERNR type CHAR5 value 'PERNR'. "#EC NOTEXT
  constants SO_OTYPE type CHAR5 value 'OTYPE'. "#EC NOTEXT
  constants SO_PLVAR type CHAR5 value 'PLVAR'. "#EC NOTEXT
  constants SO_IWERK type CHAR5 value 'IWERK'. "#EC NOTEXT
  constants SO_KNUMH type CHAR5 value 'KNUMH'. "#EC NOTEXT
  constants SO_KAPOS type CHAR5 value 'KAPOS'. "#EC NOTEXT
  constants SO_KAPPL type CHAR5 value 'KAPPL'. "#EC NOTEXT
  constants SO_KSCHL type CHAR5 value 'KSCHL'. "#EC NOTEXT
  constants SO_TABN type CHAR5 value 'TABN'. "#EC NOTEXT
  constants SO_TST type CHAR5 value ''. "#EC NOTEXT
  constants C_KSCHL_P type KSCHL value 'ZPDL'. "#EC NOTEXT
  constants C_KSCHL_S type KSCHL value 'ZTDL'. "#EC NOTEXT
  constants C_KSCHL_D type KSCHL value 'ZDDL'. "#EC NOTEXT
  constants C_KSCHL_F type KSCHL value 'ZFDL'. "#EC NOTEXT
  constants C_KSCHL_C type KSCHL value 'ZODL'. "#EC NOTEXT
  constants C_KSCHL_PP type KSCHL value 'ZADL'. "#EC NOTEXT
  constants C_KSCHL_M type KSCHL value 'ZME1'. "#EC NOTEXT
  constants C_KSCHL_R type KSCHL value 'ZRDL'. "#EC NOTEXT
  constants C_KSCHL_DEL type KSCHL value 'ZDEL'. "#EC NOTEXT
  data MAIN_BSID type CHAR5 value 'BSID'. "#EC NOTEXT
  data MAIN_BSAD type CHAR5 value 'BSAD'. "#EC NOTEXT
  data MAIN_BSIK type CHAR5 value 'BSIK'. "#EC NOTEXT
  data MAIN_BSAK type CHAR5 value 'BSAK'. "#EC NOTEXT
protected section.
private section.
ENDCLASS.



CLASS ZONCL_ONECONNECT_VALUES IMPLEMENTATION.
ENDCLASS.
