*&---------------------------------------------------------------------*
*& Include Z_EMS_DEPB_AP_CT_TOP                              Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_depb_ap_ct  MESSAGE-ID zems.

*&---------------------------------------------------------------------*
*--declaration of tables
*&---------------------------------------------------------------------*
TABLES :  zdepbaph,
          zdbtab,
          zetport,
          zdepbapi.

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
            zbfob     TYPE    zadvmuth-zbfob,
          END OF t_vbeln.

*&---------------------------------------------------------------------*
*--declaration of internal tables
*&---------------------------------------------------------------------*
DATA :    i_dbtab      TYPE    TABLE OF zdbtab,
          i_depbapi    TYPE    TABLE OF zdepbapi,
          i_vbeln      TYPE    TABLE OF t_vbeln,
          i_vbeln1     TYPE    TABLE OF t_vbeln.

*&---------------------------------------------------------------------*
*--declaration of work areas
*&---------------------------------------------------------------------*
DATA :     wa_depbapi    TYPE    zdepbapi,
           wa_dbtab      TYPE    zdbtab,
           wa_vbeln      TYPE    t_vbeln,
           wa_vbeln1     TYPE    t_vbeln.


*&---------------------------------------------------------------------*
*--declaration of work variables
*&---------------------------------------------------------------------*
DATA    :   v_repid    TYPE    sy-repid,
            v_dynum    TYPE    sy-dynnr,
            ok_code    TYPE    sy-ucomm,
            v_lines    TYPE    i,
            v_bukrs    TYPE    bkpf-bukrs,
            v_appno    TYPE    zadvmh-zapno,
            v_zbinv    TYPE    ZADVMUTH-ZBINV,
            v_vbeln    TYPE    vbeln_vf,
            v_tran(20) TYPE    c,
            v_flag     TYPE    i.

*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.

*--FOR EXCHANGE RATE
TYPES : BEGIN OF T_EXCH,
          VFRDT TYPE ZEXMAST-VFRDT,
          EXLEO TYPE ZEXMAST-EXLEO,
        END OF T_EXCH,
*--FOR EXCHANGE RATE TO GET FROM
        BEGIN OF T_EXCH_t,
          gdatu TYPE TCURR-gdatu,
          UKURS TYPE TCURR-UKURS,
        END OF T_EXCH_t.

DATA : IT_EXCH TYPE TABLE OF T_EXCH,
       WA_EXCH TYPE T_EXCH,
       V_LEDT  TYPE I VALUE IS INITIAL,
       IT_EXCH_T TYPE TABLE OF T_EXCH_T,
       WA_EXCH_T TYPE T_EXCH_T.


LOAD-OF-PROGRAM.
  zdepbaph-ztrans = 'X'.
