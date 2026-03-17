PROGRAM  z_ems_adv_ap_ch.
DATA :v_already TYPE i VALUE 0.
*--declaration of types--*
TYPES : BEGIN OF t_apno,
          zapno    TYPE     zadvmh-zapno,
          zdate    TYPE     zadvmh-zdate,
          maktx    TYPE     zadvmh-maktx,
          fkimg    TYPE     zadvmh-fkimg,
        END OF t_apno,


        BEGIN OF t_alno,
          zalno    TYPE     zadvmrh-zalno,
          zflno    TYPE     zadvmrh-zflno,
          zfldt    TYPE     zadvmrh-zfldt,
          zexdat   TYPE     zadvmrh-zexdat,
          maktx    TYPE     zadvmrh-maktx,
          fkimg    TYPE     zadvmrh-fkimg,
          zradat   TYPE     zadvmrh-zradat,
        END OF t_alno,

        BEGIN OF t_help,
          zalno    TYPE      zadvmrh-zalno,
          zflno    TYPE      zadvmrh-zflno,
          zfldt    TYPE      zadvmrh-zfldt,
          zexdat   TYPE      zadvmrh-zexdat,
          maktx    TYPE      zadvmrh-maktx,
          fkimg    TYPE      zadvmrh-fkimg,
        END OF t_help,

        BEGIN OF t_del,
          zalno    TYPE     zadvmrh-zalno,
        END OF t_del,

        BEGIN OF t_maktx,
          matnr  TYPE  mara-matnr,
          maktx  TYPE  makt-maktx,
        END OF t_maktx,

        BEGIN OF t_matgrp,
          matgrp  TYPE  zadvmh-matgrp,
          maktx   TYPE  zadvmh-maktx,
        END OF t_matgrp,


        BEGIN OF t_meins,
          matnr  TYPE mara-matnr,
          meins  TYPE mara-meins,
        END OF t_meins,

        BEGIN OF t_port,
          zport  TYPE  zetport-zport,
          zdesc  TYPE  zetport-zdesc,
        END OF t_port,

        BEGIN OF t_bukrs,
          bukrs  TYPE  zprofile-bukrs,
        END OF t_bukrs,

        BEGIN OF t_sion,
          zsion  TYPE  zadvmh-zsion,
          matgrp TYPE  zadvmh-matgrp,
          matnr  TYPE  mara-matnr,
          maktx  TYPE  makt-maktx,
        END OF t_sion.

*--declaration of internal tables--*
DATA : BEGIN OF i_advi OCCURS 0.
        INCLUDE STRUCTURE zadvmri.
DATA : sel    TYPE    c.
DATA : END OF i_advi.

DATA : BEGIN OF i_adei OCCURS 0.
        INCLUDE STRUCTURE zadvei.
DATA : END OF i_adei.

DATA : BEGIN OF i_advi1 OCCURS 0.
        INCLUDE STRUCTURE zadvmri.
DATA : sel1    TYPE    c.
DATA : END OF i_advi1.


DATA : BEGIN OF i_plant  OCCURS 0.
        INCLUDE STRUCTURE zplant.
DATA : sel1  TYPE    c,
       chk   TYPE    c.
DATA : END OF i_plant.

DATA : i_apno    TYPE  STANDARD TABLE OF t_apno,
       i_alno    TYPE  STANDARD TABLE OF t_alno,
       i_help    TYPE  TABLE OF t_help,
       i_del     TYPE  STANDARD TABLE OF t_del,
       i_sionh   TYPE  STANDARD TABLE OF zsionh,
       i_bukrs      TYPE TABLE OF t_bukrs,
       i_sion       TYPE TABLE OF t_sion,
       i_maktx      TYPE TABLE OF t_maktx,
       i_aplant     TYPE TABLE OF zaplant,
       i_matgrp     TYPE TABLE OF t_matgrp,
       i_port       TYPE TABLE OF t_port,
       i_aplant1    TYPE TABLE OF zaplant,
       i_advifinal  TYPE TABLE OF zadvei,
       i_meins      TYPE TABLE OF t_meins,
       i_sioni   TYPE  STANDARD TABLE OF zsioni.

*--declaration of work areas--*
DATA : wa_advh    TYPE    zadvmrh,
       wa_advh1   TYPE    zadveh,
       wa_adve    TYPE    zadveh,
       wa_alno    TYPE    t_alno,
       wa_help    TYPE      t_help,
       wa_del     TYPE    t_del,
       wa_adei    LIKE LINE OF i_adei,
       wa_advi    LIKE LINE OF i_advi,
       wa_advi1   LIKE LINE OF i_advi1,
       wa_advit   LIKE LINE OF i_advi,
       wa_advi2   LIKE LINE OF i_advi,
       wa_plant   LIKE LINE OF i_plant,
       wa_advifinal   TYPE       zadvei,
       wa_maktx   TYPE       t_maktx,
       wa_meins   TYPE       t_meins,
       wa_aplant  TYPE       zaplant,
       wa_aplant1 TYPE       zaplant,
       wa_sionh   TYPE       zsionh,
       wa_zadvmrh TYPE       zadvmrh,
       wa_sioni   TYPE       zsioni.

*--declaration of work variables--*
DATA : ok_code   TYPE    sy-ucomm,
       v_bukrs   TYPE    t001-bukrs,
       v_bukrschk TYPE    t001-bukrs,
       v_repid   TYPE    sy-repid,
       v_flag    TYPE    i,
       v_zapno   TYPE     zadvmrh-zapno,
       v_fkimg   TYPE     zadvmh-fkimg,
*       v_already TYPE    i,
       v_answer  TYPE    c,
       v_question TYPE string,
       v_tlines  TYPE    i,
       v_tlines1 TYPE    i,
       v_sionflag TYPE   i,
       v_fileno   TYPE   zadvmh-zflno,
       v_flno     TYPE   zadvmh-zflno,
       v_apno     TYPE   zadvmrh-zapno,
       v_zalno    TYPE   zadvmrh-zalno,
       v_apno1    TYPE   zadvmrh-zapno,
       v_matflag  TYPE   i,
       v_delflag  TYPE   i,
       v_portdesc      TYPE       zetport-zdesc,
       v_ematgrp  TYPE  zmgrp-matgrp,
       v_sion    TYPE    zadvmh-zsion,
*       v_alno    TYPE    zadvmh-zalno,
       v_dynum   TYPE    sy-dynnr.

*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.

*--declaration of controls--*
CONTROLS : advitab TYPE TABLEVIEW USING SCREEN '3000',
           planttab TYPE TABLEVIEW USING SCREEN '3001'.

*--declaration of constants--*
CONSTANTS : c_1        TYPE        i VALUE 1,
            c_0        TYPE        i VALUE 0,
            c_one      TYPE        c VALUE '1',
            c_zero     TYPE        c VALUE '0',
            c_x        TYPE        c VALUE 'X',
            c_space    TYPE        c VALUE ' '.
