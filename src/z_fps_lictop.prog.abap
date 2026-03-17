*&---------------------------------------------------------------------*
*& Include Z_FPS_LICTOP                                      Module Pool      Z_FPS_LIC
*&
*&---------------------------------------------------------------------*

PROGRAM Z_FPS_LIC.

TABLES zFPS.

DATA : v_repid             TYPE  sy-repid.
DATA : v_dynnr             TYPE  sy-dynnr.


DATA:  BEGIN OF tc_cursor,
  line   TYPE  i,
  field  TYPE  scrfname,
  area   LIKE  dd03l-fieldname,
 END OF tc_cursor.

DATA : v_lines TYPE sy-tabix.
DATA : ok_code TYPE sy-ucomm.
DATA : wa_zFPS TYPE zFPS.
DATA : wa_zFPS1 TYPE zFPS.

DATA : wzFPS TYPE zFPS.
DATA : i_f4zFPS TYPE TABLE OF zFPS.

DATA : i_zFPS TYPE TABLE OF zFPS.
DATA v_validto TYPE sy-datum VALUE '99991231'.
DATA v_validfrom TYPE sy-datum .
*VALIDATION  IN CHANGE MODE
