*&---------------------------------------------------------------------*
*& Include Z_EMS_DEPB_AP_CT_TOP                              Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_depb_ap_ct  MESSAGE-ID zems.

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
CONTROLS : depbtab     TYPE  TABLEVIEW USING SCREEN '3000'.


*&---------------------------------------------------------------------*
*--declaration of constants
*&---------------------------------------------------------------------*
CONSTANTS :   c_1      TYPE    i  VALUE  1,
              c_0      TYPE    i  VALUE  0,
              c_one    TYPE    c  VALUE  '1',
              c_zero   TYPE    c  VALUE  '0',
              c_x      TYPE    c  VALUE  'X',
              c_space  TYPE    c  VALUE  ' '.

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

          BEGIN OF t_alno1,
            zalno    TYPE    zdepbrvh-zalno,
            zlsdt    TYPE    zdepbrvh-zlsdt,
            zexdat   TYPE    zdepbrvh-zexdat,
            zfobrv   TYPE    zdepbrvh-zfobrv,
            zsold    TYPE    zdepbrvh-zsold,
          END OF t_alno1,

          BEGIN OF t_alno,
            zalno    TYPE    zdepbrvh-zalno,
            zlsdt    TYPE    zdepbrvh-zlsdt,
            zexdat   TYPE    zdepbrvh-zexdat,
            zfobrv   TYPE    zdepbrvh-zfobrv,
          END OF t_alno.

*&---------------------------------------------------------------------*
*--declaration of internal tables
*&---------------------------------------------------------------------*
DATA :    i_dbtab      TYPE    TABLE OF zdbtab,
          i_depbrvi    TYPE    TABLE OF zdepbrvi,
          i_alno1      TYPE    TABLE OF t_alno1,
          i_alno       TYPE    TABLE OF t_alno,
          i_flno1      TYPE    TABLE OF t_alno,
          i_zimlic     TYPE    TABLE OF zimlic,
          i_vbeln      TYPE    TABLE OF t_vbeln.

*&---------------------------------------------------------------------*
*--declaration of work areas
*&---------------------------------------------------------------------*
DATA :     wa_depbrvi    TYPE    zdepbrvi,
           wa_zimlic     TYPE    zimlic,
           wa_alno2      TYPE    t_alno1,
           wa_alno       TYPE    t_alno,
           wa_alno1      TYPE    t_alno,
           wa_dbtab      TYPE    zdbtab.


*&---------------------------------------------------------------------*
*--declaration of work variables
*&---------------------------------------------------------------------*
DATA    :   v_repid    TYPE    sy-repid,
            v_dynum    TYPE    sy-dynnr,
            ok_code    TYPE    sy-ucomm,
            v_lines    TYPE    i,
            v_bukrs    TYPE    bkpf-bukrs,
            v_tlines   TYPE    i,
            v_answer   TYPE    c,
            v_tran(20) TYPE    c,
            v_lsdt     TYPE    dats,
            v_ind      TYPE    i,
            v_appno    TYPE    zadvmh-zapno,
            v_vbeln    TYPE    vbeln_vf,
            v_name1    TYPE    kna1-name1,
            v_utilized TYPE    zimlic-zcvdamt,
            v_totsale  TYPE    zimlic-zcvdamt,
            v_flag     TYPE    i.

*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.
