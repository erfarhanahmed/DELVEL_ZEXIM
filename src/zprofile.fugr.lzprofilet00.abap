*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZPROFILE........................................*
DATA:  BEGIN OF STATUS_ZPROFILE                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZPROFILE                      .
CONTROLS: TCTRL_ZPROFILE
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZPROFILE                      .
TABLES: ZPROFILE                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
