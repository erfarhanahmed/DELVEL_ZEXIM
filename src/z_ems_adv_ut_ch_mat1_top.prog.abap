*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_UT_Ch_MAT1_TOP                          Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_ut_ch_mat1 .
TABLES : zadvmuth,
         zadvmuth1,
         zadvmuth2,
         zadvmuti,
         zinvdet,
         zmatdesc,
         zsbrcdet,
         vbrp,
         zepcgat,
         zepcgati,
         zepcgh,
         t173t,  " Shipmenttypes
         vbak,
         zvbak,
         zvbap.

TYPE-POOLS : shlp,
             vrm.

*--DECLARATION OF CONSTANTS--*
CONSTANTS :    c_1      TYPE      i VALUE 1,
               c_0      TYPE      i VALUE 0,
               c_one    TYPE      c VALUE '1',
               c_zero   TYPE      c VALUE '0',
               c_x      TYPE      c VALUE 'X',
               c_space  TYPE      c VALUE ' ',
               c_kschl  TYPE    konv-kschl VALUE 'ZCIF'.

*--DECLARATION OF TYPES--*
*--for header details--*
TYPES:  BEGIN OF t_head,
          vbeln    TYPE    vbrk-vbeln,
          fkart    TYPE    vbrk-fkart,
          fkdat    TYPE    vbrk-fkdat,
          knumv    TYPE    vbrk-knumv,
          inco1    TYPE    vbrk-inco1,
          zterm    TYPE    vbrk-zterm,
          waerk    TYPE    vbrk-waerk,
          bukrs    TYPE    vbrk-bukrs,
          matnr    TYPE    vbrp-matnr,
          arktx    TYPE    vbrp-arktx,
          fkimg    TYPE    vbrp-fkimg,
          vrkme    TYPE    vbrp-vrkme,
          netwr    TYPE    vbrp-netwr,
          posnr    TYPE    vbrp-posnr,
        END OF t_head,

*--for f4  help on document number--*
        BEGIN OF t_vbeln,
           vbeln     TYPE    vbrk-vbeln,
          fkdat     TYPE    vbrk-fkdat,
          kunag     TYPE    vbrk-kunag,
          name1     TYPE    kna1-name1,
*          arktx     TYPE    vbrp-arktx,
*          fkimg     TYPE    vbrp-fkimg,
*          vrkme     TYPE    vbrp-vrkme,
          netwr     TYPE    vbrk-netwr,
          waerk     TYPE    vbrk-waerk,
        END OF t_vbeln,
*--For material groups
        BEGIN OF t_matgrp,
          matgrp   TYPE    zmmast-matgrp,
          matnr    TYPE    mara-matnr,
          maktx    TYPE    makt-maktx,
        END OF t_matgrp,

*--for header details of licences
        BEGIN OF t_advmrh1,
          zflno    TYPE    zadvmrh-zflno,
          zalno    TYPE    zadvmrh-zalno,
          zradat   TYPE    zadvmrh-zradat,
        END OF t_advmrh1,


*--for item detail--*
        BEGIN OF t_item,
          vbeln    TYPE    vbrp-vbeln,
          matnr    TYPE    vbrp-matnr,
          arktx    TYPE    vbrp-arktx,
          fkimg    TYPE    vbrp-fkimg,
          vrkme    TYPE    vbrp-vrkme,
          netwr    TYPE    vbrp-netwr,
        END OF t_item,

        BEGIN OF t_advmh,
          zflno    TYPE     zadvmh-zflno,
          fkimg    TYPE     zadvmh-fkimg,
          zfobusd  TYPE     zadvmh-zfobusd,
        END OF t_advmh,

*--f4 help on payment terms
        BEGIN OF t_zterm,
          zterm     TYPE  tvzbt-zterm,
          vtext     TYPE  tvzbt-vtext,
        END OF t_zterm,


**--for partner details--*
*        BEGIN OF t_partner,
*          vbeln    TYPE   vbpa-vbeln,
*          parvw    TYPE   vbpa-parvw,
*          kunnr    TYPE   kna1-kunnr,
*          name1    TYPE   kna1-name1,
*          ort01    TYPE   kna1-ort01,
*          pstlz    TYPE   kna1-pstlz,
*          regio    TYPE   kna1-regio,
*          stras    TYPE   kna1-stras,
*          land1    TYPE   kna1-land1,
*        END OF t_partner,

*--For bank details help--*
        BEGIN OF t_bank,
          bankl    TYPE    bnka-bankl,
          banka    TYPE    bnka-banka,
        END OF t_bank,

        BEGIN OF t_vbrp,
          vbeln     TYPE    vbrp-vbeln,
          arktx     TYPE    vbrp-arktx,
          fkimg     TYPE    vbrp-fkimg,
          vrkme     TYPE    vbrp-vrkme,
        END OF t_vbrp,

        BEGIN OF t_kna1,
          kunnr     TYPE    kna1-kunnr,
          name1     TYPE    kna1-name1,
        END OF t_kna1,

       BEGIN OF t_del,
         vbeln  TYPE  zadvmuth-vbeln,
         fkdat  TYPE  zadvmuth-fkdat,
       END OF t_del,


*--for licence details--*
        BEGIN OF t_licences,
          zflno    TYPE    zadvmh-zflno,
          zalno    TYPE    zadvh-zalno,
          afkimg   TYPE    zadvmh-fkimg,
          afobusd  TYPE    zadvmh-zfobusd,
          bfkimg   TYPE    zadvmh-fkimg,
          bfobusd  TYPE    zadvmh-zfobusd,
          sel1     TYPE    c,
        END OF t_licences,

*-- for country code and desceription--*
        BEGIN OF t_land,
          land1 TYPE t005t-land1,
          landx TYPE t005t-landx,
        END OF t_land,

        BEGIN OF t_shiptyp,
          vsart TYPE t173t-vsart,
          bezei TYPE t173t-bezei,
        END OF t_shiptyp,

        BEGIN OF t_region,
          land1 TYPE t005u-land1,
          bland TYPE t005u-bland,
          bezei TYPE t005u-bezei,
        END OF t_region,

**  Added for LC document details Dt 29.05.2008.
        BEGIN OF t_akkd,
          lcnum TYPE akkd-lcnum,
          exdkb TYPE akkd-exdkb,
          edoaz TYPE akkd-edoaz,
          edkaz TYPE akkd-edkaz,
        END OF t_akkd,

        BEGIN OF t_akkp,
          lcnum TYPE akkp-lcnum,
          axdat TYPE akkp-axdat,
          aidat TYPE akkp-aidat,
          wrtak TYPE akkp-wrtak,
          waers TYPE akkp-waers,
        END OF t_akkp,

        BEGIN OF t_akkb,
          lcnum TYPE akkb-lcnum,
          banks TYPE akkb-banks,
          bankl TYPE akkb-bankl,
          bafkt TYPE akkb-bafkt,
          banka TYPE bnka-banka,
        END OF t_akkb,

        BEGIN OF t_scr_bank,
          open_banka TYPE bnka-banka,
          open_landx50 TYPE t005t-landx50,
          nego_banka TYPE bnka-banka,
          nego_landx50 TYPE t005t-landx50,
          noti_banka TYPE bnka-banka,
          noti_landx50 TYPE t005t-landx50,
          conf_banka TYPE bnka-banka,
          conf_landx50 TYPE t005t-landx50,
          inst_banka TYPE bnka-banka,
          inst_landx50 TYPE t005t-landx50,
        END OF t_scr_bank,

        BEGIN OF t_country,
          land1 TYPE t005t-land1,
          landx50 TYPE t005t-landx50,
        END OF t_country.

** End of Addition Dt 29.05.2008



*--DECLARATION OF INTERNAL TABLES--*
DATA:  i_advmh      TYPE TABLE OF t_advmh,
       i_vbeln      TYPE TABLE OF t_vbeln,
       i_licences   TYPE TABLE OF t_licences,
       i_advmuti1   TYPE TABLE OF zadvmuti,
       i_advmuti2   TYPE TABLE OF zadvmuti,
       i_licences1  TYPE TABLE OF t_licences,
       i_bank       TYPE TABLE OF t_bank,
       i_matgrp     TYPE TABLE OF t_matgrp,
       i_advmrh1    TYPE TABLE OF t_advmrh1,
       i_advmuth1   TYPE TABLE OF zadvmuth,
       i_zterm      TYPE TABLE OF t_zterm,
       i_matdesc    TYPE TABLE OF zmatdesc,
       i_invdet     TYPE TABLE OF zinvdet,
       i_advitm     TYPE TABLE OF zadvitm,
       i_land       TYPE TABLE OF t_land,
       i_region     TYPE TABLE OF t_region,
       it_vbrp   TYPE TABLE OF t_vbrp,
       it_kna1      TYPE TABLE OF t_kna1,
       i_del      TYPE TABLE OF t_del,
       it_shiptyp TYPE TABLE OF t173t,
       it_shiptyp1 TYPE TABLE OF t_shiptyp WITH HEADER LINE,
       i_ibrcdet    TYPE TABLE OF zbrcdet,
       i_brcdet     TYPE TABLE OF zsbrcdet,
       v_modeoftr   TYPE t173t-bezei,
       i_zepcgati   TYPE TABLE OF zepcgati,
       w_zepcgati   TYPE zepcgati,


*       i_partner   TYPE TABLE OF t_partner.
** Added for LC document details Dt 29.05.2008.
it_akkd TYPE TABLE OF t_akkd,
wa_akkd TYPE t_akkd,
wa_akkp TYPE t_akkp,
it_akkb TYPE TABLE OF t_akkb,
wa_akkb TYPE t_akkb,
it_country TYPE TABLE OF t_country,
wa_country TYPE t_country.
** End of Addition Dt 29.05.2008
DATA : scr_bank TYPE t_scr_bank.


DATA : BEGIN OF i_advmuti OCCURS 0.
        INCLUDE STRUCTURE zadvmuti.
*DATA : sel    TYPE  c.
DATA:  END OF i_advmuti.
*--- Internal table declaration
*--  To store the data from editor
DATA : i_lines                   LIKE TABLE OF tline,
       i_mytable(256)            TYPE c OCCURS 0,
       i_uptable(500)            TYPE c OCCURS 0,
       i_lines1                  LIKE TABLE OF tline,
       i_mytable1(256)           TYPE c OCCURS 0,
       i_lines2                  LIKE TABLE OF tline,
       i_uplines                 LIKE TABLE OF tline,
       i_mytable2(256)           TYPE c OCCURS 0,
       i_dilines                 LIKE TABLE OF tline,
       i_ditable(256)            TYPE c OCCURS 0.


*--For f4 help on bank key--
DATA : return_tab TYPE  STANDARD TABLE OF ddshretval WITH HEADER LINE.
DATA : it_dynfld TYPE STANDARD TABLE OF dselc  WITH HEADER LINE.

DATA : v_datefrom TYPE d,
       v_dbkrate   TYPE zdbksr-zdbrate,
       v_dbkvalue  TYPE zdbksr-zvalcap,
       v_zdbkdes   TYPE string.
*******DBK Amount

DATA : v_dbkamount1 TYPE zedbka,
       v_dbkamount2 TYPE zedbka.

*--DECLARATION OF WORK AREAS--*

DATA :  wa_advmuth    TYPE   zadvmuth,
        wa_zadvmuth1  TYPE   zadvmuth1,
        wa_head       TYPE   t_head,
        wa_advmuti    LIKE   LINE OF i_advmuti,
        wa_item       TYPE   t_item,
        wa_advitm     LIKE LINE OF i_advitm,
        wa_advmuti1   LIKE   LINE OF i_advmuti1,
        wa_advmuti2   LIKE   LINE OF i_advmuti2,
        wa_advmh      TYPE   t_advmh,
        wa_advmrh1    TYPE   t_advmrh1,
        wa_mytable    LIKE   LINE OF i_mytable,
        wa_lines      LIKE   LINE OF i_lines,
        wa_ditable    LIKE   LINE OF i_ditable,
        wa_dilines    LIKE   LINE OF i_dilines,
        wa_mytable1   LIKE   LINE OF i_mytable1,
        wa_lines1     LIKE   LINE OF i_lines1,
        wa_mytable2   LIKE   LINE OF i_mytable2,
        wa_lines2     LIKE   LINE OF i_lines2,
        wa_licences   TYPE   t_licences,
        wa_thead      LIKE   thead,
        wa_matdesc    TYPE   zmatdesc,
        wa_invdet     TYPE   zinvdet,
        wa_ibrcdet    TYPE   zbrcdet,
        wa_land       TYPE   t_land,
        wa_region     TYPE   t_region,
        wa_vbeln      TYPE   t_vbeln,
        wa_vbrp       TYPE   t_vbrp,
        wa_kna1       TYPE   t_kna1,
        wa_del        TYPE   t_del,
        wa_shiptyp    TYPE   t173t.

*--FOR TEXT EDITOR
*-- Reference for class declaration
DATA :
*   reference to wrapper class of control
    t_editor                     TYPE REF TO cl_gui_textedit,
*   reference to custom container: necessary to bind TextEdit Control
    t_editor_container           TYPE REF TO cl_gui_custom_container,

*   reference to wrapper class of control
    t_editor1                    TYPE REF TO cl_gui_textedit,
*   reference to custom container: necessary to bind TextEdit Control
    t_editor_container1          TYPE REF TO cl_gui_custom_container,

*   reference to wrapper class of control
    t_editor2                    TYPE REF TO cl_gui_textedit,
*   reference to custom container: necessary to bind TextEdit Control
    t_editor_container2          TYPE REF TO cl_gui_custom_container,

    t_uptxt_container            TYPE REF TO cl_gui_custom_container,
    t_upper_txt                  TYPE REF TO cl_gui_textedit,

    t_di_container            TYPE REF TO cl_gui_custom_container,
    t_di_txt                  TYPE REF TO cl_gui_textedit.

*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line     TYPE i,
             field    TYPE scrfname,
             area     LIKE dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line    TYPE i,
           tc_lines          TYPE i.

*--DECLARATION OF WORK VARIALES --*
DATA : ok_code    TYPE      sy-ucomm,
       v_repid  TYPE  sy-repid,
       v_dynum  TYPE  sy-dynnr,
       v_flag   TYPE  i,
       v_fkart  TYPE  vbrk-fkart,
       v_vbeln  TYPE  vbrk-vbeln,
       v_kbetr  TYPE  konv-kbetr,
       v_qty    TYPE  fkimg,
       v_qty1   TYPE  fkimg,
       v_dqty   TYPE  fkimg,
       v_tflag  TYPE  i,
       v_bqty   TYPE  vbrp-fkimg,
       v_bval   TYPE  vbrp-netwr,
       v_lqty   TYPE  vbrp-fkimg,
       v_tdname TYPE  stxh-tdname,
       v_pqty   TYPE  vbrp-fkimg,
       v_posnr  TYPE vbrp-posnr,
       v_question TYPE string,
       v_answer TYPE  c,
       v_matgrp TYPE  zmmast-matgrp,
       v_tlines TYPE  i,

       v_tablines2  TYPE  i,
       v_tab    TYPE  i,
       v_tab1   TYPE  i,
       v_matnr1 TYPE  mara-matnr,
       v_waerk1 TYPE  vbrk-waerk,
       v_waerk2 TYPE  vbrk-waerk,
       v_waerk3 TYPE  vbrk-waerk,
       v_waerk4 TYPE  vbrk-waerk,
       v_waerk5 TYPE  vbrk-waerk,
       v_usd TYPE  vbrk-waerk,
       v_landl1 TYPE t005t-landx,
       v_landl2 TYPE t005t-landx,
       v_landl3 TYPE t005t-landx,
       v_landl4 TYPE t005t-landx,
       v_landl5 TYPE t005t-landx,
       v_landl6 TYPE t005t-landx,
       v_landl7 TYPE t005t-landx,
       v_landl8 TYPE t005t-landx,
       v_landl9 TYPE t005t-landx,
       v_landl10 TYPE t005t-landx,
       v_nblandl1 TYPE t005t-landx,
       v_nblandl2 TYPE t005t-landx,
       v_ialandl1 TYPE t005t-landx,
       v_ialandl2 TYPE t005t-landx.

*--for bank realisation tab--*
DATA : v_frtinr  TYPE  konv-kwert,
       v_insinr  TYPE  konv-kwert,
       v_cominr  TYPE  konv-kwert,
       v_disinr  TYPE  konv-kwert,
       v_fobinr  TYPE  konv-kwert,
       v_amtinr  TYPE  vbrk-netwr,
       v_waerk6 TYPE  vbrk-waerk,
       v_waerk7 TYPE  vbrk-waerk,
       v_waerk8 TYPE  vbrk-waerk,
       sin,
       mul,
       v_amtinr2 TYPE  vbrk-netwr,
       v_amtinr3 TYPE  vbrk-netwr,
       v_amtinr4 TYPE  vbrk-netwr.

*--for shipping details tab--*
DATA : v_amtinr1  TYPE  vbrk-netwr,
       v_frtinr1  TYPE  konv-kwert,
       v_insinr1  TYPE  konv-kwert,
       v_cominr1  TYPE  konv-kwert,
       v_disinr1  TYPE  konv-kwert,
       v_fobinr1  TYPE  konv-kwert,
       v_epcg_lno TYPE zepcgh-zalno,
       v_chk_epcg TYPE c,
       v_change_of_benfit_type TYPE zadvmuth-zlity,
       v_excl     TYPE  zadvmuth-excl,
       v_markno(11),
       v_nokind(11).

DATA: v_tstchg  TYPE  konv-kwert,
      v_fincst  TYPE  konv-kwert,
      v_pckchg  TYPE  konv-kwert,
      v_delchg  TYPE  konv-kwert,
      v_regchg  TYPE  konv-kwert,
      v_duty  TYPE  konv-kwert,

      v_1waerk TYPE  vbrk-waerk,
      v_2waerk TYPE  vbrk-waerk,
      v_3waerk TYPE  vbrk-waerk,
      v_4waerk TYPE  vbrk-waerk,
      v_5waerk TYPE  vbrk-waerk,
      v_6waerk TYPE  vbrk-waerk.

DATA : v_inr1  TYPE  vbrk-netwr,
       v_inr2  TYPE  konv-kwert,
       v_inr3  TYPE  konv-kwert,
       v_inr4  TYPE  konv-kwert,
       v_inr5  TYPE  konv-kwert,
       v_inr6  TYPE  konv-kwert,
       v_inr7  TYPE  vbrk-netwr,
       v_inr8  TYPE  konv-kwert,
       v_inr9  TYPE  konv-kwert,
       v_inr10 TYPE  konv-kwert,
       v_inr11 TYPE  konv-kwert,
       v_inr12 TYPE  konv-kwert,
       v_inr13 TYPE  konv-kwert,
       v_inr14 TYPE  konv-kwert.

* for listbox
DATA: v_name  TYPE vrm_id VALUE 'W_ZEPCGATI-ZALNO',
      v_list  TYPE vrm_values,
      v_value LIKE LINE OF v_list,
      rad1,
      rad2,
      rad3,
      aval,
      naval,
      fl_chk,
      fl_uptxt.

DATA : v_zcnf  TYPE lfa1-name1,
       v_fwdag TYPE lfa1-name1.
DATA : wa_zcnty TYPE zcnty.

DATA: BEGIN OF i_zbank OCCURS 0,
          banks TYPE BNKA-banks,
          BANKL TYPE BNKA-BANKL,
          banka TYPE BNKA-banka,
          stras type bnka-stras,
          ORT01 TYPE BNKA-ORT01,
          swift type bnka-swift,
          BNKLZ type bnka-BNKLZ,
          BRNCH TYPE BNKA-BRNCH,
        END OF i_zbank.

data : it_field type table of DFIES,
       i_return type table of DDSHRETVAL,
        wa_return like line of i_return,
        i_dyn TYPE TABLE OF dynpread,
        wa_dynn1 TYPE dynpread,
        wa_bank like line of i_zbank.

*&SPWIZARD: FUNCTION CODES FOR TABSTRIP 'ZTABSTRIP'
CONSTANTS: BEGIN OF c_ztabstrip,
             tab1 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC1',
             tab2 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC2',
             tab3 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC3',
             tab4 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC4',
             tab5 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC5',
             tab6 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC6',
             tab7 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC7',
             tab8 LIKE sy-ucomm VALUE 'ZTABSTRIP_FC8',
           END OF c_ztabstrip.
*&SPWIZARD: DATA FOR TABSTRIP 'ZTABSTRIP'
CONTROLS:  ztabstrip TYPE TABSTRIP,
           zinvtab TYPE TABLEVIEW USING SCREEN 3002.

DATA:      BEGIN OF g_ztabstrip,
             subscreen   LIKE sy-dynnr,
             prog        LIKE sy-repid VALUE 'Z_EMS_ADV_UT_CH_MAT1',
             pressed_tab LIKE sy-ucomm VALUE c_ztabstrip-tab8,
           END OF g_ztabstrip.

CONTROLS : advmutitab     TYPE TABLEVIEW USING SCREEN '3006',
           lictab        TYPE TABLEVIEW USING SCREEN '3010',
           epcgati        TYPE TABLEVIEW USING SCREEN '3005',
           lc_docu        TYPE TABLEVIEW USING SCREEN '3002'," added on 29.05.2008
           tc_brc         TYPE TABLEVIEW USING SCREEN '3004'.
DATA  v_modinvamt    TYPE  zadvitm-alt_value.

DATA: rate_dec5(15) TYPE c,
      value_dec5(15) TYPE c.
DATA: temp_zlity TYPE zadvmuth-zlity.  " Added on 04.06.2008
DATA: f_waerk TYPE vbrk-waerk.
data : v_vgbel type vgbel.
      DATA : lv_vbfa_vbeln TYPE vbeln.
