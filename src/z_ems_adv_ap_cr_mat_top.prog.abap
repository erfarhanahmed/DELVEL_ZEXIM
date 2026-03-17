*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_AP_CR_TOP                               Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_ap_cr                                             .
*--declaration of constants.

*--for sion number help
TYPES : BEGIN OF t_sion,
          zsion  TYPE  zadvmh-zsion,
          maktx  TYPE  makt-maktx,
        END OF t_sion,
*--For Material Group Help
        BEGIN OF t_matgrp,
          matgrp  TYPE  zadvmh-matgrp,
          maktx   TYPE  zadvmh-maktx,
        END OF t_matgrp,
*--For Port Help
        BEGIN OF t_port,
          zport  TYPE  zetport-zport,
          zdesc  TYPE  zetport-zdesc,
        END OF t_port,
*--For Mateiral Help
        BEGIN OF t_maktx,
          matnr  TYPE  mara-matnr,
          maktx  TYPE  makt-maktx,
        END OF t_maktx,
*--For Unit of Measure Help
        BEGIN OF t_meins,
          matgrp TYPE zmmast-matgrp,
          matnr  TYPE mara-matnr,
          meins  TYPE mara-meins,
        END OF t_meins,
*--FOR EXCHANGE RATE
        BEGIN OF T_EXCH,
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

*--declaraion of internal tables
DATA : i_sioni      TYPE TABLE OF zsioni,
       i_aplant     TYPE TABLE OF zaplant,
       i_sion       TYPE TABLE OF t_sion,
       i_advifinal  TYPE TABLE OF zadvmi,
       i_maktx      TYPE TABLE OF t_maktx,
       i_matgrp     TYPE TABLE OF t_matgrp,
       i_meins      TYPE TABLE OF t_meins,
       i_port       TYPE TABLE OF t_port.

DATA : BEGIN OF i_plant OCCURS 0.
        INCLUDE STRUCTURE zplant.
DATA : sel   TYPE c,
END OF i_plant.

DATA : BEGIN OF i_advi OCCURS 0.
        INCLUDE STRUCTURE zadvmi.
DATA : sel1   TYPE c.
DATA : END OF i_advi.



*--declaration of work areas--*
DATA : wa_profile     TYPE      zprofile,
       wa_material    TYPE      zmmaster,
       wa_plant       LIKE LINE OF i_plant,
       wa_advi        LIKE LINE OF i_advi,
       wa_advi1       LIKE LINE OF i_advi,
       wa_advi2       LIKE LINE OF i_advi,
       wa_advifinal   TYPE      zadvmi,
       wa_maktx       TYPE      t_maktx,
       wa_meins       TYPE      t_meins,
       wa_aplant      TYPE      zaplant,
       wa_advh        TYPE      zadvmh,
       wa_sionh       TYPE      zsionh,
       wa_sioni       TYPE      zsioni.

*--for controling cursor
DATA: BEGIN OF tc_cursor,
        line     TYPE i,
        field    TYPE scrfname,
        area     LIKE dd03l-fieldname,
      END OF tc_cursor,
      tc_cursor_line    TYPE i,
      tc_lines          TYPE i.

*--declaration of work variables--*
DATA : ok_code         TYPE       sy-ucomm,
       v_bukrs         TYPE       t001-bukrs,
       v_repid         TYPE       sy-repid,
       v_emaktx        TYPE       makt-maktx,
       v_dynum         TYPE       sy-dynnr,
       v_appno         TYPE       zadvmh-zapno,
       v_sion          TYPE       zadvmh-zsion,
       v_check_flag    TYPE       i,
       v_smatgrp       TYPE       zmmast-matgrp,
       v_matnr         TYPE       mara-matnr,
       v_matkl         TYPE       mara-matkl,
       v_matgrp         TYPE      zmmast-matgrp,
       v_smatnr        TYPE       mara-matnr,
       v_tlines        TYPE       i,
       v_portdesc      TYPE       zetport-zdesc,
       V_PORT          TYPE       zetport-zPORT,
       v_tlines1       TYPE       i,
       v_checkbox      TYPE       c VALUE ' '.

*--declaraion of controls
CONTROLS : planttab    TYPE TABLEVIEW USING SCREEN '3001',
           advitab     TYPE TABLEVIEW USING SCREEN '3000'.


*--load of program
LOAD-OF-PROGRAM.
  CLEAR v_bukrs.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  MOVE 25 TO wa_advh-zvaladP.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.
