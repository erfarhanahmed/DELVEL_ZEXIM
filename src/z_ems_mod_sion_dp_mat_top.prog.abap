*&---------------------------------------------------------------------*
*& Include Z_EMS_MOD_SION_TOP                                Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_mod_sion_cr                                           .
*--declaration of types--*
TYPES : BEGIN OF t_matgrp,
          matgrp    TYPE  zmmast-matgrp,
          maktx     TYPE  zmmast-maktx,
       END OF t_matgrp,

       begin of t_sion,
         zsion      type      zsionh-zsion,
         matgrp     type      zsionh-matgrp,
         matnr      type      zsionh-matnr,
         maktx      type      zsionh-maktx,
       end of t_sion.


*--DECLARATION OF INTERNAL TABLES
DATA:  BEGIN OF i_sioni OCCURS 0.
        INCLUDE STRUCTURE zsioni.
DATA : sel    TYPE c.
DATA:    END OF i_sioni.

DATA : i_siondel TYPE STANDARD TABLE OF zsioni,
       i_sion    type standard table of t_sion,
       i_matgrp  TYPE STANDARD TABLE OF t_matgrp.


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
       v_bukrs     TYPE zsionh-bukrs,
       v_flag      TYPE i,
       v_matgrph   type zmmast-matgrp,
       v_matgrpi   type zmmast-matgrp,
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
