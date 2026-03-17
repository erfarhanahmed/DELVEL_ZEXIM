*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_RV_CR_TOP                               Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_reval_cr .
*--declaration of controls--*
CONTROLS : advritab TYPE TABLEVIEW USING SCREEN '3000'.
tables zadlr.
*--declaration of constants--*
DATA : c_1      TYPE    i   VALUE 1,
       c_0      TYPE    i   VALUE 0,
       c_one    TYPE    c   VALUE '1',
       c_zero   TYPE    c   VALUE '0',
       c_x      TYPE    c   VALUE 'X',
       c_space  TYPE    c   VALUE ' '.
*       v_select TYPE    i   VALUE 0.
*--declaration of types--*
TYPES : BEGIN OF t_zAlno,
          zAlno    TYPE      zadvmrh-zAlno,
          zflno    TYPE      zadvmrh-zflno,
          zfldt    TYPE      zadvmrh-zfldt,
          zexdat   TYPE      zadvmrh-zexdat,
          maktx    TYPE      zadvmrh-maktx,
          fkimg    TYPE      zadvmrh-fkimg,
          zradat   TYPE      zadvmrh-zradat,
        END OF t_zAlno,

        BEGIN OF t_help,
          zAlno    TYPE      zadvmrh-zAlno,
          zflno    TYPE      zadvmrh-zflno,
          zfldt    TYPE      zadvmrh-zfldt,
          zexdat   TYPE      zadvmrh-zexdat,
          maktx    TYPE      zadvmrh-maktx,
          fkimg    TYPE      zadvmrh-fkimg,
        END OF t_help,

        BEGIN OF t_meins,
          matnr  TYPE mara-matnr,
          meins  TYPE mara-meins,
        END OF t_meins,

        BEGIN OF t_maktx,
          matgrp TYPE  zadvmh-matgrp,
          matnr  TYPE  mara-matnr,
          maktx  TYPE  makt-maktx,
        END OF t_maktx,

        BEGIN OF t_bukrs,
          bukrs  TYPE  zprofile-bukrs,
        END OF t_bukrs,

        BEGIN OF t_del,
           zalno    TYPE  zadlr-zalno,
        END OF t_del,

        BEGIN OF t_sion,
          zsion  TYPE  zadvh-zsion,
          maktx  TYPE  makt-maktx,
        END OF t_sion.

*--declaration of internal tables--*
DATA : BEGIN OF i_advri OCCURS 0.
        INCLUDE STRUCTURE zadvmri.
DATA : sel    TYPE    c.
DATA : END OF i_advri.

DATA : BEGIN OF i_advri1 OCCURS 0.
        INCLUDE STRUCTURE zadvmri.
DATA : sel    TYPE    c.
DATA : END OF i_advri1.

DATA : i_advrifinal TYPE TABLE OF zadvmri,
       i_sioni      TYPE  STANDARD TABLE OF zsioni,
       i_sion       TYPE TABLE OF t_sion,
       i_maktx      TYPE TABLE OF t_maktx,
       i_meins      TYPE TABLE OF t_meins,
       i_zAlno1     TYPE TABLE OF t_zAlno,
       i_bukrs      TYPE TABLE OF t_bukrs,
       i_del        TYPE TABLE OF t_del,
       i_zAlno      TYPE TABLE OF t_zAlno,
       i_help       TYPE TABLE OF t_help.


*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.

*--declaration of work areas--*
DATA : wa_advrh      TYPE      zadvmrh,
       wa_advri      LIKE LINE OF i_advri,
       wa_adlr       type      zadlr,
*  Added by Rajesh on 2707004
       wa_adlr1       type      zadlr,
*---------------------------------------
       wa_meins      TYPE      t_meins,
       wa_sioni      TYPE      zsioni,
       wa_maktx      TYPE      t_maktx,
       wa_advrit     LIKE LINE OF i_advri,
       wa_sionh      TYPE      zsionh,
       wa_zAlno1     TYPE      t_zAlno,
       wa_zAlno      TYPE      t_zAlno,
       wa_help       TYPE      t_help,
       wa_del        TYPE      t_del,
       wa_advrifinal TYPE      zadvmri,
       wa LIKE LINE OF  advritab-cols.


*--declaration of work variables--*
DATA : ok_code     TYPE      sy-ucomm,
       v_rev2      type      zadlr-zexpdat,
       v_bukrs     TYPE      t001-bukrs,
       v_bukrschk  TYPE      t001-bukrs,
       v_repid     TYPE      sy-repid,
       v_flag      TYPE      i,
       v_tlines    TYPE      i,
       v_sionflag  TYPE      i,
       v_alno      type      zadvmrh-zalno,
       v_maktx     TYPE      makt-maktx,
       v_matflag   TYPE      i,
       v_zdesc     TYPE      zetport-zdesc,
       v_matgrp    TYPE      zadvmrh-matgrp,
       v_matnr     TYPE      mara-matnr,
       v_matkl     TYPE      mara-matkl,
       v_sion      TYPE      zadvmh-zsion,
       v_dynum     TYPE      sy-dynnr,
       v_flno      TYPE      zadvmrh-zflno,
       v_zflno     TYPE      zadvmrh-zflno,
       v_zalno     TYPE      zadlr-zalno,
       v_znomo1(2)  type      c,
       v_item1(2)  type      c.
