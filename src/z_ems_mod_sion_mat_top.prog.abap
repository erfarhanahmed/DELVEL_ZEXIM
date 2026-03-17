*&---------------------------------------------------------------------*
*& Include Z_EMS_MOD_SION_TOP                                Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_mod_sion_cr                                           .
*--declaration of types--*
TABLES : zmmast,ZMGRP.
TYPES : BEGIN OF t_matgrp,
          matgrp    TYPE  zmmast-matgrp,
          maktx     TYPE  zmmast-maktx,
       END OF t_matgrp,

       BEGIN OF t_sion,
         zsion      TYPE      zsionh-zsion,
         matgrp     TYPE      zsionh-matgrp,
         matnr      TYPE      zsionh-matnr,
         maktx      TYPE      zsionh-maktx,
       END OF t_sion.


*--DECLARATION OF INTERNAL TABLES
DATA:  BEGIN OF i_sioni OCCURS 0.
        INCLUDE STRUCTURE zsioni.
DATA : sel    TYPE c.
DATA:    END OF i_sioni.

DATA : i_siondel TYPE STANDARD TABLE OF zsioni,
       i_sion    TYPE STANDARD TABLE OF t_sion WITH HEADER LINE,
       i_matgrp  TYPE STANDARD TABLE OF t_matgrp,
       lt_dynpfields TYPE TABLE OF dynpread WITH HEADER LINE.

DATA : lv_zapno TYPE zadvmh-zapno,
       wa_zadvmi TYPE zadvmi,
       wa_zadvmh TYPE zadvmh.

*--DECLARAITION OF WORK AREAS
DATA : wa_sion    TYPE   zsionh,
       wa_sioni   LIKE LINE OF  i_sioni,
       wa_sionitemp  LIKE LINE OF i_sioni,
       wa_siondel    LIKE LINE OF i_sioni.


*--DECLARATION OF WORK VARIABLS
DATA : ok_code TYPE sy-ucomm,
       v_tablines1 TYPE i,
       v_tablines2 TYPE i,
       v_zsion     TYPE zsionh-zsion,
       v_flag      TYPE i,
       v_matgrph   TYPE zmmast-matgrp,
       v_bukrs     TYPE t001-bukrs,
       v_matgrpi   TYPE zmmast-matgrp,
       v_repid     TYPE sy-repid,
       v_dynum     TYPE sy-dynnr,
       v_del_flag  TYPE i.


*--DECLARATION OF CONTROLS
CONTROLS: tabc TYPE TABLEVIEW USING SCREEN '3000'.

*--TO CONTROL CURSOR
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.
