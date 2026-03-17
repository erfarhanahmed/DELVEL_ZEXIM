*&---------------------------------------------------------------------*
*& Include Z_EMS_DFRC_RV_CT_TOP                              Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_dfrc_rv_ct MESSAGE-ID zems.

*&---------------------------------------------------------------------*
*--declaration of tables
*&---------------------------------------------------------------------*
TABLES : zdfrvh,
         zdfrvhi,
         zdfrvi.

*&---------------------------------------------------------------------*
*--declaration of constants
*&---------------------------------------------------------------------*
CONSTANTS : c_1      TYPE          i   VALUE 1,
            c_0      TYPE          i   VALUE 0,
            c_zero   TYPE          c   VALUE '0',
            c_one    TYPE          c   VALUE  '1',
            c_x      TYPE          c   VALUE  'X',
            c_space  TYPE          c   VALUE  ' '.


*&---------------------------------------------------------------------*
*--declaration of types
*&---------------------------------------------------------------------*

TYPES : BEGIN OF t_sion,
          zsion  TYPE  zadvmh-zsion,
          maktx  TYPE  makt-maktx,
        END OF t_sion,

          BEGIN OF t_flno,
            zflno    TYPE    zdfaph-zflno,
            zfldt    TYPE    zdfaph-zfldt,
          END OF t_flno.
*&---------------------------------------------------------------------*
*--declaration of internal tables
*&---------------------------------------------------------------------*
DATA : i_dfrvhi    TYPE      TABLE   OF   zdfrvhi,
       i_dfrvhi1   TYPE      TABLE   OF   zdfrvhi,
       i_sion      TYPE      TABLE   OF   t_sion,
       i_dfrvi     TYPE      TABLE   OF   zdfrvi,
       i_dfrvi1    TYPE      TABLE   OF   zdfrvi,
       i_flno      TYPE      TABLE   OF   t_flno,
       i_flno1     TYPE      TABLE   OF   t_flno.



*&---------------------------------------------------------------------*
*--declaration of work areas
*&---------------------------------------------------------------------*
DATA : wa_dfrvhi TYPE zdfrvhi,
       wa_dfrvi  TYPE zdfrvi,
       wa_dfrvi1 TYPE zdfrvi,
       wa_flno   TYPE    t_flno,
       wa_flno1  TYPE    t_flno.



*&---------------------------------------------------------------------*
*--declaration of work variables
*&---------------------------------------------------------------------*
DATA      :         ok_code        TYPE      sy-ucomm,
                    v_repid        TYPE      sy-repid,
                    v_dynum        TYPE      sy-dynnr,
                    v_bukrs        TYPE      bkpf-bukrs,
                    v_appno        TYPE      zdfaph-zapno,
                    v_lines        TYPE      i,
                    v_tmp_qty      TYPE      zdfaphi-fkimg,
                    v_question     TYPE      string,
                    v_answer       TYPE      c,
                    v_imlines      TYPE      i,
                    v_desc         TYPE      zetport-zdesc,
                    v_flag         TYPE      i,
                    v_lsdt         TYPE    dats.

*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.



*&---------------------------------------------------------------------*
*--declaration of controls
*&---------------------------------------------------------------------*
CONTROLS : zextab      TYPE      TABLEVIEW USING SCREEN '3000',
           zimtab      TYPE      TABLEVIEW USING SCREEN '3000'.
