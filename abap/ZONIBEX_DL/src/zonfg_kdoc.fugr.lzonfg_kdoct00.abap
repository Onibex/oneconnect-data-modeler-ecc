*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZONTA_KDOC_CUST.................................*
DATA:  BEGIN OF STATUS_ZONTA_KDOC_CUST               .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_KDOC_CUST               .
CONTROLS: TCTRL_ZONTA_KDOC_CUST
            TYPE TABLEVIEW USING SCREEN '9001'.
*.........table declarations:.................................*
TABLES: *ZONTA_KDOC_CUST               .
TABLES: ZONTA_KDOC_CUST                .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
