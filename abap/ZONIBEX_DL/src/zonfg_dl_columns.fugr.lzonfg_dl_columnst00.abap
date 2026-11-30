*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZONTA_DL_COLUMNS................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_COLUMNS              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_COLUMNS              .
CONTROLS: TCTRL_ZONTA_DL_COLUMNS
            TYPE TABLEVIEW USING SCREEN '9006'.
*.........table declarations:.................................*
TABLES: *ZONTA_DL_COLUMNS              .
TABLES: ZONTA_DL_COLUMNS               .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
