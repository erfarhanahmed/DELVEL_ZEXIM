*&---------------------------------------------------------------------*
*& Include Z_EMS_EPCG_RC_CRE_TOP                             Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_epcg_rc_cre.

TABLES : zepcgh,
         zepcgi,
         zetport.

CONTROLS : tc TYPE TABLEVIEW USING SCREEN '1000'.

TYPES : BEGIN OF t_port,
          zport  TYPE  zetport-zport,
          zdesc  TYPE  zetport-zdesc,
        END OF t_port.

TYPES : BEGIN OF t_apno,
          zapno  TYPE  zepcgh-zapno,
          zflno  TYPE  zepcgh-zflno,
          zfldt  TYPE  zepcgh-zfldt,
          zalno  TYPE  zepcgh-zalno,
          zlsdt  TYPE  zepcgh-zlsdt,
        END OF t_apno.

*--for controling cursor
DATA : BEGIN OF tc_cursor,
         line     TYPE i,
         field    TYPE scrfname,
         area     LIKE dd03l-fieldname,
       END OF tc_cursor,
       tc_cursor_line    TYPE i,
       tc_lines          TYPE i.


DATA BEGIN OF itab OCCURS 0.
        INCLUDE STRUCTURE zepcgi.
DATA sel TYPE c.
DATA END OF itab.

DATA i_temp TYPE TABLE OF zepcgi WITH HEADER LINE.

*DATA itab TYPE TABLE OF zepcgi WITH HEADER LINE.
DATA i_port  TYPE TABLE OF t_port.

DATA i_apno  TYPE TABLE OF t_apno.

*{   INSERT         SBDK901589                                        1
DATA : BEGIN OF IT_ALNO OCCURS 0,
         ZALNO TYPE ZEPCGH-ZALNO,
         ZLSDT TYPE ZEPCGH-ZLSDT,
       END OF IT_ALNO.
*}   INSERT

DATA : ok_code  TYPE  sy-ucomm,
       v_repid  TYPE  sy-repid,
       v_dynum  TYPE  sy-dynnr,
       v_lines  TYPE  i,
       v_flag   TYPE  i VALUE 0,
       v_zdesc  TYPE  zetport-zdesc,
       v_curr   TYPE  zepcgh-zcurr,
       v_posnr  TYPE  zepcgi-posnr,
       v_zapno  TYPE  zepcgh-zapno,
       v_bukrs  TYPE  zepcgh-bukrs,
       v_answer TYPE  c,
       v_question TYPE string,
       v_noyrs  type  I.

CONSTANTS : c_one  TYPE  c VALUE '1'.

LOAD-OF-PROGRAM.
  CLEAR zepcgh.
  CLEAR itab.
  CLEAR itab[].
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.
