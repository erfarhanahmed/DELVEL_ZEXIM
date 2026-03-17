*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_RV_CR_TOP                               Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_rv_cr .

*--declaration of controls--*
CONTROLS : advritab TYPE TABLEVIEW USING SCREEN '3000',
           planttab TYPE TABLEVIEW USING SCREEN '3001'.

*--declaration of constants--*
DATA : c_1      TYPE    i   VALUE 1,
       c_0      TYPE    i   VALUE 0,
       c_one    TYPE    c   VALUE '1',
       c_zero   TYPE    c   VALUE '0',
       c_x      TYPE    c   VALUE 'X',
       c_space  TYPE    c   VALUE ' '.
*--declaration of types--*
TYPES : BEGIN OF t_licno,
          zalno    TYPE      zadvmrh-zalno,
          zlsdt    TYPE      zadvmrh-zlsdt,
          maktx    TYPE      zadvmrh-maktx,
          fkimg    TYPE      zadvmrh-fkimg,
        END OF t_licno,

        BEGIN OF t_meins,
          matnr  TYPE mara-matnr,
          meins  TYPE mara-meins,
        END OF t_meins,

        BEGIN OF t_sion,
          zsion  TYPE  zadvh-zsion,
          maktx  TYPE  makt-maktx,
        END OF t_sion,

        BEGIN OF t_plant,
          werks type zplant-werks,
          name1 type zplant-name1,
        END OF t_plant,

        BEGIN OF t_maktx,
          matnr  TYPE  mara-matnr,
          maktx  TYPE  makt-maktx,
        END OF t_maktx.

*--declaration of internal tables--*
DATA : BEGIN OF i_advri OCCURS 0.
        INCLUDE STRUCTURE zadvmri.
DATA : sel    TYPE    c.
DATA : END OF i_advri.

DATA : BEGIN OF i_advri1 OCCURS 0.
        INCLUDE STRUCTURE zadvmri.
DATA : sel    TYPE    c.
DATA : END OF i_advri1.

**for displaying plants
data i_aplant type table of zaplant.
data wa_aplant type zaplant.

types: begin of t_temp,
        bukrs type bukrs,
        werks type zplant-werks,
        name1 type zplant-name1,
     end of t_temp.

data i_temp type table of t_temp.
data wa_temp type t_temp.


DATA : i_advrifinal TYPE TABLE OF zadvmri,
       i_sioni   TYPE  STANDARD TABLE OF zsioni,
       i_meins      TYPE TABLE OF t_meins,
       i_maktx      TYPE TABLE OF t_maktx,
       i_sion       TYPE TABLE OF t_sion,
       i_licno      TYPE TABLE OF t_licno,
       i_plant      TYPE TABLE OF t_plant.



*--declaration of work areas--*
DATA : wa_advrh      TYPE      zadvmrh,
       wa_advri      LIKE LINE OF i_advri,
       wa_maktx      TYPE       t_maktx,
       wa_meins      TYPE       t_meins,
       wa_sioni      TYPE       zsioni,
       wa_advrit       LIKE LINE OF i_advri,
       wa_advrifinal TYPE       zadvmri,
       wa LIKE LINE OF  advritab-cols,
       wa_plant type t_plant.



*--declaration of work variables--*
DATA : ok_code     TYPE      sy-ucomm,
       v_bukrs     TYPE      t001-bukrs,
       v_repid     TYPE      sy-repid,
       v_flag      TYPE      i,
       v_sionflag  TYPE      i,
       v_matflag   TYPE      i,
       v_zdesc     type      zetport-zdesc,
       v_tlines    TYPE      i,
       v_sion      TYPE    zadvh-zsion,
       v_dynum     TYPE      sy-dynnr,
       v_flno      TYPE      zadvrh,
       v_matnr         TYPE       mara-matnr,
       v_matkl         TYPE       mara-matkl,
       v_alno      TYPE      zadvrh-zalno.
