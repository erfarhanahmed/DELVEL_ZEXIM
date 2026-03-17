*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZMGRP...........................................*
DATA:  BEGIN OF STATUS_ZMGRP                         .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZMGRP                         .
CONTROLS: TCTRL_ZMGRP
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZMGRP                         .
TABLES: ZMGRP                          .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
