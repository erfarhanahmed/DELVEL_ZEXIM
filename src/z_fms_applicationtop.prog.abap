*&---------------------------------------------------------------------*
*& Include Z_FMS_APPLICATIONTOP                              Module Pool      Z_FMS_APPLICATION
*&
*&---------------------------------------------------------------------*

PROGRAM  z_fms_application MESSAGE-ID zems.

*&---------------------------------------------------------------------*
*& Include Z_EMS_DEPB_AP_CT_TOP                              Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*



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
            zsland1   TYPE    zadvmuth-zsland1,
            zbrcdt    TYPE    zadvmuth-zbrcdt,
            zbrcno    TYPE    zadvmuth-zbrcno,
            zlity     TYPE    zadvmuth-zlity, "Added for FMS/FPS on 4/6/13
            flag      TYPE    c,
          END OF t_vbeln,
          BEGIN OF t_apno,
            zapno    TYPE    zdepbaph-zapno,
            zdate    TYPE    zdepbaph-zdate,
            zdpent  TYPE    zdepbaph-zdpent,
          END OF t_apno,

          BEGIN OF t_vbpa,
            VBELN	type VBELN,
            POSNR	type POSNR,
            PARVW	type PARVW,
            KUNNR	type KUNNR,
            LAND1	type LAND1,
          END OF t_vbpa.



*&---------------------------------------------------------------------*
*--declaration of internal tables
*&---------------------------------------------------------------------*
DATA :    i_dbtab      TYPE    TABLE OF zdbtab,
          i_depbapi    TYPE    TABLE OF zdepbapi,
          i_apno       TYPE    TABLE OF t_apno,
           i_deltab     TYPE    TABLE OF zdepbapi,

          i_vbeln      TYPE    TABLE OF t_vbeln,
          i_vbeln1     TYPE    TABLE OF t_vbeln,
          i_vbpa       TYPE    TABLE OF t_vbpa.

*&---------------------------------------------------------------------*
*--declaration of work areas
*&---------------------------------------------------------------------*
DATA :     wa_depbapi    TYPE    zdepbapi,
           wa_dbtab      TYPE    zdbtab,
           wa_vbeln      TYPE    t_vbeln,
           wa_vbeln1     TYPE    t_vbeln,
           wa_vbpa type t_vbpa.

    data:v_FMS type	ZFMSPER.
*&---------------------------------------------------------------------*
*--declaration of work variables
*&---------------------------------------------------------------------*
DATA    :   v_repid    TYPE    sy-repid,
            v_dynum    TYPE    sy-dynnr,
            ok_code    TYPE    sy-ucomm,
            v_lines    TYPE    i,
             v_tlines   TYPE    i,
            v_answer   TYPE    c,

            v_bukrs    TYPE    bkpf-bukrs,
            v_bukrs1   TYPE    bkpf-bukrs," Created on 31/5/13
            v_appno    TYPE    zadvmh-zapno,

            v_zapno    TYPE    zdepbaph-zapno,
            v_zbinv    TYPE    zadvmuth-zbinv,
            v_vbeln    TYPE    vbeln_vf,
            v_tran(20) TYPE    c,
            v_flag     TYPE    i,
            v_spex     type    ZSPEX,
            v_count    TYPE i." Added for deletion

*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.

*--FOR EXCHANGE RATE
TYPES : BEGIN OF t_exch,
          vfrdt TYPE zexmast-vfrdt,
          exleo TYPE zexmast-exleo,
        END OF t_exch,
*--FOR EXCHANGE RATE TO GET FROM
        BEGIN OF t_exch_t,
          gdatu TYPE tcurr-gdatu,
          ukurs TYPE tcurr-ukurs,
        END OF t_exch_t.

DATA : it_exch TYPE TABLE OF t_exch,
       wa_exch TYPE t_exch,
       v_ledt  TYPE i VALUE IS INITIAL,
       it_exch_t TYPE TABLE OF t_exch_t,
       wa_exch_t TYPE t_exch_t.


DATA : i_zcnty TYPE TABLE OF zcnty,
       w_zcnty TYPE zcnty,
       w_vbeln TYPE t_vbeln,
       v_zsland TYPE zadvmuth-zsland1,
       v_zbrcdt TYPE zadvmuth-zbrcdt,
       v_zbrcno TYPE zadvmuth-zbrcno.

LOAD-OF-PROGRAM.
  zdepbaph-ztrans = 'X'.
