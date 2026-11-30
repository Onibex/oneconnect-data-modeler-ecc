*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZONTA_ALIAS_FULL................................*
TABLES: ZONTA_ALIAS_FULL, *ZONTA_ALIAS_FULL. "view work areas
CONTROLS: TCTRL_ZONTA_ALIAS_FULL
TYPE TABLEVIEW USING SCREEN '9010'.
DATA: BEGIN OF STATUS_ZONTA_ALIAS_FULL. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZONTA_ALIAS_FULL.
* Table for entries selected to show on screen
DATA: BEGIN OF ZONTA_ALIAS_FULL_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZONTA_ALIAS_FULL.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZONTA_ALIAS_FULL_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZONTA_ALIAS_FULL_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZONTA_ALIAS_FULL.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZONTA_ALIAS_FULL_TOTAL.

*...processing: ZONTA_CUST_DL...................................*
DATA:  BEGIN OF STATUS_ZONTA_CUST_DL                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_CUST_DL                 .
CONTROLS: TCTRL_ZONTA_CUST_DL
            TYPE TABLEVIEW USING SCREEN '0003'.
*...processing: ZONTA_CUST_DLEXT................................*
DATA:  BEGIN OF STATUS_ZONTA_CUST_DLEXT              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_CUST_DLEXT              .
CONTROLS: TCTRL_ZONTA_CUST_DLEXT
            TYPE TABLEVIEW USING SCREEN '9003'.
*...processing: ZONTA_DATA_LAKE.................................*
DATA:  BEGIN OF STATUS_ZONTA_DATA_LAKE               .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DATA_LAKE               .
CONTROLS: TCTRL_ZONTA_DATA_LAKE
            TYPE TABLEVIEW USING SCREEN '0001'.
*...processing: ZONTA_DL_ALIAS..................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_ALIAS                .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_ALIAS                .
CONTROLS: TCTRL_ZONTA_DL_ALIAS
            TYPE TABLEVIEW USING SCREEN '9006'.
*...processing: ZONTA_DL_EXTFILT................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_EXTFILT              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_EXTFILT              .
CONTROLS: TCTRL_ZONTA_DL_EXTFILT
            TYPE TABLEVIEW USING SCREEN '9005'.
*...processing: ZONTA_DL_EXTKEY.................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_EXTKEY               .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_EXTKEY               .
CONTROLS: TCTRL_ZONTA_DL_EXTKEY
            TYPE TABLEVIEW USING SCREEN '9001'.
*...processing: ZONTA_DL_MKEY...................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_MKEY                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_MKEY                 .
CONTROLS: TCTRL_ZONTA_DL_MKEY
            TYPE TABLEVIEW USING SCREEN '9020'.
*...processing: ZONTA_DL_ORGST..................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_ORGST                .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_ORGST                .
CONTROLS: TCTRL_ZONTA_DL_ORGST
            TYPE TABLEVIEW USING SCREEN '9004'.
*...processing: ZONTA_OBJ_DL....................................*
DATA:  BEGIN OF STATUS_ZONTA_OBJ_DL                  .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_OBJ_DL                  .
CONTROLS: TCTRL_ZONTA_OBJ_DL
            TYPE TABLEVIEW USING SCREEN '0002'.
*.........table declarations:.................................*
TABLES: *ZONTA_CUST_DL                 .
TABLES: *ZONTA_CUST_DLEXT              .
TABLES: *ZONTA_DATA_LAKE               .
TABLES: *ZONTA_DL_ALIAS                .
TABLES: *ZONTA_DL_EXTFILT              .
TABLES: *ZONTA_DL_EXTKEY               .
TABLES: *ZONTA_DL_MKEY                 .
TABLES: *ZONTA_DL_ORGST                .
TABLES: *ZONTA_OBJ_DL                  .
TABLES: ZONTA_CUST_DL                  .
TABLES: ZONTA_CUST_DLEXT               .
TABLES: ZONTA_DATA_LAKE                .
TABLES: ZONTA_DL_ALIAS                 .
TABLES: ZONTA_DL_COLUMNS               .
TABLES: ZONTA_DL_EXTFILT               .
TABLES: ZONTA_DL_EXTKEY                .
TABLES: ZONTA_DL_MKEY                  .
TABLES: ZONTA_DL_ORGST                 .
TABLES: ZONTA_OBJ_DL                   .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
