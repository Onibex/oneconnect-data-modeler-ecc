FUNCTION ZONFM_ONE_CONNECT_COMMIT.
*"----------------------------------------------------------------------
*"*"Update Function Module:
*"
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_PARAMETERS) TYPE  ZONST_PARAMETERS OPTIONAL
*"     VALUE(I_OPTIONS) TYPE  ZON_TTRSDSSELOPT OPTIONAL
*"  TABLES
*"      T_DELE TYPE  ZONTT_DELETION OPTIONAL
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.

* Call main function to do the whole procedure
  CALL FUNCTION 'ZONFM_ONE_CONNECT'
    EXPORTING
      i_query      = space
      i_parameters = i_parameters
      i_options    = i_options[].




ENDFUNCTION.
