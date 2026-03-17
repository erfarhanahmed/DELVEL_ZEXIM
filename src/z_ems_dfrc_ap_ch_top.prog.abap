*&---------------------------------------------------------------------*
*& Include Z_EMS_DFRC_AP_CT_TOP                              Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_dfrc_ap_ct     MESSAGE-ID zems
.
*&---------------------------------------------------------------------*
*--declaration of tables
*&---------------------------------------------------------------------*
TABLES : zdfaph,
         zdfaphi,
         zdfapi.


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
TYPES  : BEGIN OF t_apno,
            zapno   TYPE    zdfaph-zapno,
            zdate   TYPE    zdfaph-zdate,
         END OF t_apno.

TYPES  : BEGIN OF t_item,
            zapno   TYPE    zdfaphI-zapno,
            posnr   TYPE    zdfaphi-posnr,
            maktx   TYPE    zdfaphi-maktx,
            fkimg   TYPE    zdfaphi-fkimg,
         END OF t_item.

TYPES  : BEGIN OF T_F4HELP,
            zapno   TYPE    zdfaph-zapno,
            zdate   TYPE    zdfaph-zdate,
            maktx   TYPE    zdfaphi-maktx,
            fkimg   TYPE    zdfaphi-fkimg,
         END OF T_F4HELP.

*&---------------------------------------------------------------------*
*--declaration of internal tables
*&---------------------------------------------------------------------*
DATA : i_dfaphi    TYPE      TABLE   OF   zdfaphi,
       i_dfaphi1   TYPE      TABLE   OF   zdfaphi,
       i_dfapi     TYPE      TABLE   OF   zdfapi,
       i_item      TYPE      TABLE   OF   t_item,
       i_item1     TYPE      TABLE   OF   t_item with header line,
       i_f4help    TYPE      TABLE   OF   t_f4help,
       i_apno      TYPE      TABLE   OF   t_apno.





*&---------------------------------------------------------------------*
*--declaration of work areas
*&---------------------------------------------------------------------*
data : wa_dfaphi TYPE zdfaphi,
       WA_APNO   TYPE t_apno ,
       WA_ITEM   TYPE t_item,
       WA_ITEM1  TYPE t_item,
       wa_f4Help TYPE t_f4help,
       wa_dfapi  TYPE zdfapi.



*&---------------------------------------------------------------------*
*--declaration of work variables
*&---------------------------------------------------------------------*
data      :         ok_code        TYPE      sy-ucomm,
                    v_repid        TYPE      sy-repid,
                    v_dynum        TYPE      sy-dynnr,
                    v_bukrs        TYPE      bkpf-bukrs,
                    v_appno        TYPE      zdfaph-zapno,
                    v_lines        TYPE      i,
                    v_flno         TYPE      zflno,
                    v_tmp_qty      TYPE      zdfaphi-fkimg,
                    v_imlines      TYPE      i,
                    v_desc         TYPE      zetport-zdesc,
                    V_TFKIMG       TYPE      zdfaphi-fkimg,
                    V_POSNR        TYPE      zdfaphi-posnr,
                    V_MAKTX        TYPE      zdfaphi-maktx,
                    v_flag         TYPE      i.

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
