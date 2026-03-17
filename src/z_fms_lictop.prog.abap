*&---------------------------------------------------------------------*
*& Include Z_FMS_LICTOP                                      Module Pool      Z_FMS_LIC
*&
*&---------------------------------------------------------------------*

PROGRAM  z_fms_lic.

TABLES zfms.

DATA : v_repid             TYPE  sy-repid.
DATA : v_dynnr             TYPE  sy-dynnr.


DATA:  BEGIN OF tc_cursor,
  line   TYPE  i,
  field  TYPE  scrfname,
  area   LIKE  dd03l-fieldname,
 END OF tc_cursor.

DATA : v_lines TYPE sy-tabix.
DATA : ok_code TYPE sy-ucomm.
DATA : wa_zfms TYPE zfms.
DATA : wa_zfms1 TYPE zfms.

DATA : wzfms TYPE zfms.
DATA : i_f4zfms TYPE TABLE OF zfms.

DATA : i_zfms TYPE TABLE OF zfms.
DATA v_validto TYPE sy-datum VALUE '99991231'.
DATA v_validfrom TYPE sy-datum .
*VALIDATION  IN CHANGE MODE
