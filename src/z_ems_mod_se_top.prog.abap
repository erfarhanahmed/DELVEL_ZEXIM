*&---------------------------------------------------------------------*
*& Include Z_FMS_LICTOP                                      Module Pool      Z_FMS_LIC
*&
*&---------------------------------------------------------------------*

PROGRAM  z_fms_lic.

TABLES ztsem.



DATA:  BEGIN OF tc_cursor,
         line   TYPE  i,
         field  TYPE  scrfname,
         area   LIKE  dd03l-fieldname,
       END OF tc_cursor.



DATA : wa_zfms  TYPE ztsem,
       wa_zfms1 TYPE ztsem,
       wzfms    TYPE ztsem,
       i_f4zfms TYPE TABLE OF ztsem,
       i_zfms   TYPE TABLE OF ztsem,
       i_code   TYPE TABLE OF sy-ucomm.

DATA : v_lines      TYPE  sy-tabix ,
       ok_code      TYPE  sy-ucomm ,
       v_repid      TYPE  sy-repid,
       v_dynnr      TYPE  sy-dynnr,
       v_validto    TYPE  sy-datum VALUE '99991231',
       v_validfrom  TYPE  sy-datum .

CONTROLS : tc TYPE TABLEVIEW USING SCREEN '0200'.

LOAD-OF-PROGRAM.

  IF sy-tcode EQ 'ZSE03'.
    APPEND 'DEL'  TO i_code.
    APPEND 'SAVE' TO i_code.

    SELECT * FROM ztsem INTO TABLE i_zfms.
  ENDIF.
