*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZHTS............................................*
DATA:  BEGIN OF STATUS_ZHTS                          .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZHTS                          .
CONTROLS: TCTRL_ZHTS
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZHTS                          .
TABLES: ZHTS                           .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
