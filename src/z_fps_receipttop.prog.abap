*&---------------------------------------------------------------------*
*& Include Z_FMS_RECEIPTTOP                                  Module Pool      Z_FMS_RECEIPT
*&
*&---------------------------------------------------------------------*

PROGRAM  z_fPs_receipt MESSAGE-ID zems.

*&---------------------------------------------------------------------*
*--declaration of tables
*&---------------------------------------------------------------------*
TABLES :  zdepbrvh,
          zdbtab,
          zetport,
          zdepbrvi.

*&---------------------------------------------------------------------*
*--declaration of controls
*&---------------------------------------------------------------------*
CONTROLS : depbtab     TYPE  TABLEVIEW USING SCREEN '0100'.

CONTROLS : depbtab1     TYPE  TABLEVIEW USING SCREEN '0200'.
CONTROLS : depbtab2     TYPE  TABLEVIEW USING SCREEN '0300'.

*&---------------------------------------------------------------------*
*--declaration of constants
*&---------------------------------------------------------------------*
CONSTANTS :   c_1      TYPE    i  VALUE  1,
              c_0      TYPE    i  VALUE  0,
              c_one    TYPE    c  VALUE  '1',
              c_zero   TYPE    c  VALUE  '0',
              c_x      TYPE    c  VALUE  'X',
              c_space  TYPE    c  VALUE  ' ',
              c_no(2)  TYPE    c  VALUE  'NO',
              c_yes(2) TYPE    c  VALUE  'YES'.
.
.

*&---------------------------------------------------------------------*
*--declaration of types
*&---------------------------------------------------------------------*

TYPES :  BEGIN OF t_vbeln,
            vbeln     TYPE    vbrk-vbeln,
            maktx     TYPE    makt-maktx,
            fkimg     TYPE    vbrp-fkimg,
            meins     TYPE    zadvmuth-meins,
            netwr     TYPE    vbrk-netwr,
          END OF t_vbeln,

          BEGIN OF t_flno,
            zflno    TYPE    zdepbaph-zflno,
            zfldt    TYPE    zdepbaph-zfldt,
            zdpent   TYPE    zdepbaph-zdpent,
          END OF t_flno.
*{   INSERT         UCDK901759                                        2
TYPES :  BEGIN OF t_alno,
            zalno    TYPE    zdepbrvh-zalno,
            zlsdt    TYPE    zdepbrvh-zlsdt,
            zexdat   TYPE    zdepbrvh-zexdat,
*            zfobrv   TYPE    zdepbrvh-zfobrv,
          END OF t_alno.

*}   INSERT

*&---------------------------------------------------------------------*
*--declaration of internal tables
*&---------------------------------------------------------------------*
DATA :    i_dbtab      TYPE    TABLE OF zdbtab,
          i_depbrvi    TYPE    TABLE OF zdepbrvi,
*{   INSERT         UCDK901759                                        1
i_alno       TYPE    TABLE OF t_alno,

*}   INSERT
          i_flno       TYPE    TABLE OF t_flno,
          i_flno1      TYPE    TABLE OF t_flno,
          i_vbeln      TYPE    TABLE OF t_vbeln.

*&---------------------------------------------------------------------*
*--declaration of work areas
*&---------------------------------------------------------------------*
DATA :     wa_depbrvi    TYPE    zdepbrvi,
           wa_flno       TYPE    t_flno,
           wa_flno1      TYPE    t_flno,
           wa_dbtab      TYPE    zdbtab,
           wa_user       TYPE    zdepbadm.


*&---------------------------------------------------------------------*
*--declaration of work variables
*&---------------------------------------------------------------------*
DATA    :   v_repid    TYPE    sy-repid,
            v_dynum    TYPE    sy-dynnr,
            ok_code    TYPE    sy-ucomm,
            v_lines    TYPE    i,
            v_bukrs    TYPE    bkpf-bukrs,
            v_tlines   TYPE    i,
            v_question TYPE    string,
            v_answer   TYPE    c,
            v_tran(20) TYPE    c,
            v_lsdt     TYPE    dats,
            v_ind      TYPE    i,
            v_appno    TYPE    zadvmh-zapno,
            v_vbeln    TYPE    vbeln_vf,
            v_flag     TYPE    i,
            v_trans_sel  TYPE    i.

*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.
