*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_UT_CR_MAT1_TOP                          Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_ut_cr_mat1     .

DATA : no_zsafi TYPE c,
      gl_temp_vbeln TYPE vbeln.
DATA: check_quantity TYPE vbrp-fkimg. " Added on 04.06.2008
DATA:  v_change_of_benfit_type TYPE zadvmuth-zlity.
TABLES : zadvmuth,
         zadvmuth1,
         zadvmuth2,
         zadvmuti,
         zepcgat,
         zepcgati,
         zinvdet,
         zsdtannxinv,
         zsbrcdet,
         vbrp,
         zepcgh,
         t173t,  " Shipment type text table
         zqdr,
         vbak,
         zvbak,
         zvbap.
DATA  : i_zlicmast LIKE STANDARD TABLE OF zlicmast.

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
          netwr    TYPE    vbrk-netwr,
          bukrs    TYPE    vbrk-bukrs,
          matnr    TYPE    vbrp-matnr,
          posnr    TYPE    vbrp-posnr,
          arktx    TYPE    vbrp-arktx,
          fkimg    TYPE    vbrp-fkimg,
          vrkme    TYPE    vbrp-vrkme,
          aubel    type    vbrp-aubel,
          ntgew    TYPE    vbrp-ntgew,
          land1    TYPE    vbrk-land1,
          stceg    TYPE    vbrk-stceg,
          vkorg    TYPE    vbrk-vkorg,
          vtweg    TYPE    vbrk-vtweg,
          spart    TYPE    vbrk-spart,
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

        BEGIN OF t_vbrp,
          vbeln     TYPE    vbrp-vbeln,
          arktx     TYPE    vbrp-arktx,
          fkimg     TYPE    vbrp-fkimg,
          vrkme     TYPE    vbrp-vrkme,
          aubel     type    vbrp-aubel,
        END OF t_vbrp,

        BEGIN OF t_kna1,
          kunnr     TYPE    kna1-kunnr,
          name1     TYPE    kna1-name1,
        END OF t_kna1,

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
          aubel    type    vbrp-aubel,
          netwr    TYPE    vbrp-netwr,
        END OF t_item,

        BEGIN OF t_advmh,
          zflno    TYPE     zadvmh-zflno,
*          zalno    TYPE     zadvmh-zalno,
          fkimg    TYPE     zadvmh-fkimg,
          zfobusd  TYPE     zadvmh-zfobusd,
        END OF t_advmh,

               BEGIN OF t_lips,
        vbeln TYPE lips-vbeln,
        posnr TYPE lips-posnr,
        charg TYPE lips-charg,
       END OF t_lips,

*--f4 help on payment terms
       BEGIN OF t_zterm,
          zterm     TYPE  tvzbt-zterm,
         vtext     TYPE  tvzbt-vtext,
       END OF t_zterm,

*--To delete already assigned billing Doc's from F4 Help
       BEGIN OF t_del,
         vbeln  TYPE  zadvmuth-vbeln,
         fkdat  TYPE  zadvmuth-fkdat,
       END OF t_del,

*--for partner details--*
      BEGIN OF t_partner,
        vbeln    TYPE   vbpa-vbeln,
        parvw    TYPE   vbpa-parvw,
        kunnr    TYPE   kna1-kunnr,
        name1    TYPE   kna1-name1,
        ort01    TYPE   kna1-ort01,
        pstlz    TYPE   kna1-pstlz,
        regio    TYPE   kna1-regio,
        stras    TYPE   kna1-stras,
        land1    TYPE   kna1-land1,
        adrnr    TYPE   kna1-adrnr,
      END OF t_partner,

*--For bank details help--*
      BEGIN OF t_bank,
       bankl    TYPE    bnka-bankl,
       banka    TYPE    bnka-banka,
     END OF t_bank,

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

*-- for country Regions and desceription--*
        BEGIN OF t_region,
          land1 TYPE t005u-land1,
          bland TYPE t005u-bland,
          bezei TYPE t005u-bezei,
        END OF t_region,
*--FOR TOTAL CUBIC METERS
        BEGIN OF t_zqdr,
          vbeln  TYPE  zqdr-vbeln,
          totvol TYPE  zqdr-totvol,
        END OF t_zqdr,
*--FOR EXCHANGE RATE
        BEGIN OF t_exch,
          vfrdt TYPE zexmast-vfrdt,
          exleo TYPE zexmast-exleo,
        END OF t_exch,
*--FOR EXCHANGE RATE TO GET FROM
        BEGIN OF t_exch_t,
          gdatu TYPE tcurr-gdatu,
          ukurs TYPE tcurr-ukurs,
        END OF t_exch_t,

        BEGIN OF t_prcd_elements,"t_konv,

          kposn  TYPE prcd_elements-kposn," konv-kposn,
          kschl  TYPE prcd_elements-kschl," konv-kschl,
          kbetr  TYPE prcd_elements-kbetr," konv-kbetr,
          kwert  TYPE prcd_elements-kwert," konv-kwert,
          waers  TYPE prcd_elements-waers," konv-waers,
        END OF t_prcd_elements," t_konv,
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
        END OF t_country,

        BEGIN OF t_zadvitm,
          vbeln TYPE zadvitm-vbeln,
          matnr TYPE zadvitm-matnr,
          arktx TYPE zadvitm-arktx,
          fkimg TYPE zadvitm-fkimg,
          charg TYPE zadvitm-charg,
          cartno TYPE zadvitm-cartno,
          mpack TYPE zadvitm-mpack,
          cartdet TYPE zadvitm-cartdet,
          tarfno TYPE zadvitm-tarfno,
          meins  TYPE zadvitm-meins,
          ntgew  TYPE zadvitm-ntgew,
          rtgew  TYPE zadvitm-rtgew,
          gewei  TYPE zadvitm-gewei,
          brgew  TYPE zadvitm-brgew,
          volum  TYPE zadvitm-volum,
          voleh  TYPE zadvitm-voleh,
          tarwt  TYPE zadvitm-tarwt,
          description  TYPE zadvitm-description,
          mrkno  TYPE zadvitm-mrkno,
          length  TYPE zadvitm-length,
          width  TYPE zadvitm-width,
          thick  TYPE zadvitm-thick,
          mlen  TYPE zadvitm-mlen,
          mwid  TYPE zadvitm-mwid,
          mthk  TYPE zadvitm-mthk,
          invref  TYPE zadvitm-invref,
          bill_price  TYPE zadvitm-bill_price,
          bill_value  TYPE zadvitm-bill_value,
          alt_price  TYPE zadvitm-alt_price,
          alt_value  TYPE zadvitm-alt_value,
          print_no   TYPE zadvitm-print_no,
          no_of_carts TYPE zadvitm-no_of_carts,
          pricecheck  TYPE zadvitm-pricecheck,
        END OF t_zadvitm.

** End of Addition Dt 29.05.2008
DATA : it_zqdr TYPE TABLE OF t_zqdr.
DATA : wa_zqdr TYPE t_zqdr.
DATA : wa_zcnty TYPE zcnty.
DATA : scr_bank TYPE t_scr_bank.
DATA : v_baanr TYPE akkb-baanr.
DATA : it_exch TYPE TABLE OF t_exch,
       wa_exch TYPE t_exch,
       v_ledt  TYPE i VALUE IS INITIAL,
       v_brdt  TYPE i VALUE IS INITIAL,
       v_otdt  TYPE i VALUE IS INITIAL,
       it_exch_t TYPE TABLE OF t_exch_t,
**       i_konv TYPE TABLE OF t_konv,
**       it_konv TYPE TABLE OF t_konv,
**       w_konv TYPE t_konv,
       i_prcd_elements TYPE TABLE OF t_prcd_elements,"t_konv,
       it_prcd_elements TYPE TABLE OF t_prcd_elements,"t_konv,
       w_prcd_elements TYPE t_prcd_elements,"t_konv,
       wa_exch_t TYPE t_exch_t,
** Added for LC document details Dt 29.05.2008.
       it_akkd TYPE TABLE OF t_akkd,
       wa_akkd TYPE t_akkd,
       wa_akkp TYPE t_akkp,
       it_akkb TYPE TABLE OF t_akkb,
       wa_akkb TYPE t_akkb,
       it_country TYPE TABLE OF t_country,
       wa_country TYPE t_country.
** End of Addition Dt 29.05.2008
DATA : BEGIN OF wa_ship,
         vbeln  TYPE  vbrp-vbeln,
         posnr  TYPE  vbrp-posnr,
         aubel  TYPE  vbrp-aubel,
         aupos  TYPE  vbrp-aupos,
       END OF wa_ship.
*--DECLARATION OF INTERNAL TABLES--*
DATA:  i_advmh      TYPE TABLE OF t_advmh,
       i_vbeln      TYPE TABLE OF t_vbeln,
       i_licences   TYPE TABLE OF t_licences,
       i_advmuti1   TYPE TABLE OF zadvmuti,
*       i_advuti1   TYPE TABLE OF zadvmuti,
       i_licences1  TYPE TABLE OF t_licences,
       i_lips TYPE TABLE OF t_lips,
       i_bank       TYPE TABLE OF t_bank,
       i_matgrp     TYPE TABLE OF t_matgrp,
       i_advmrh1    TYPE TABLE OF t_advmrh1,
       i_advmuth1   TYPE TABLE OF zadvmuth,
       i_advitm     TYPE TABLE OF zadvitm,
       it_advitm1      TYPE TABLE OF t_zadvitm,
       it_kna1      TYPE TABLE OF t_kna1,
       i_zterm      TYPE TABLE OF t_zterm,
       i_zepcgati   TYPE TABLE OF zepcgati,
       w_zepcgati   TYPE zepcgati,


*--To delete already assigned billing Doc's from F4 Help
       i_del      TYPE TABLE OF t_del,
       i_partner    TYPE TABLE OF t_partner,

*--added for to display multiple records---19.03.2005
       i_matdesc    TYPE TABLE OF zmatdesc,
       i_ibrcdet    TYPE TABLE OF zbrcdet,
       i_invdet     TYPE TABLE OF zinvdet,
       i_brcdet     TYPE TABLE OF zsbrcdet,
       i_land       TYPE TABLE OF t_land,
       i_region     TYPE TABLE OF t_region,
       it_shiptyp   TYPE TABLE OF t173t,
       BEGIN OF i_vbeln1 OCCURS 0,
         vbeln   LIKE   vbap-vbeln,
         posnr   LIKE   vbap-posnr,
       END OF i_vbeln1,
       BEGIN OF i_totcar OCCURS 0,
         totcar   LIKE  zqdr-totcar,
         vbeln     LIKE zqdr-vbeln,
       END OF i_totcar,

*** Added on 17/01/2011
       BEGIN OF it_fin OCCURS 0,
        matnr LIKE mara-matnr,
*        POSNR like vbrp-POSNR,   "" added 04.02.2014
        fkimg LIKE vbrp-fkimg,
        bill_price(10),
        bill_value LIKE konv-kwert,
       END OF it_fin..
*** Ended

DATA: BEGIN OF it_shiptyp1 OCCURS 0,
        vsart TYPE t173t-vsart,
        bezei TYPE t173t-bezei,
      END OF it_shiptyp1.
DATA : BEGIN OF i_advmuti OCCURS 0.
        INCLUDE STRUCTURE zadvmuti.
*DATA : sel    TYPE  c.
DATA:  END OF i_advmuti.
.
DATA : BEGIN OF it_vbkd OCCURS 0,
         vbeln  TYPE vbkd-vbeln,
         posnr  TYPE vbkd-posnr,
         bstkd  TYPE vbkd-bstkd,
         vsart  TYPE vbkd-vsart,
*         bezei  TYPE bezei,
       END OF it_vbkd,

       BEGIN OF it_t173t OCCURS 0,
         vsart TYPE vsart,
         bezei TYPE bezei,
         END OF it_t173t.


*--- Internal table declaration
*--  To store the data from editor
DATA : i_lines                   LIKE TABLE OF tline,
       i_mytable(256)            TYPE c OCCURS 0,
       i_uptable(500)            TYPE c OCCURS 0,
       i_lines1                  LIKE TABLE OF tline,
       i_mytable1(256)           TYPE c OCCURS 0,
       i_lines2                  LIKE TABLE OF tline,
       i_mytable2(256)           TYPE c OCCURS 0,
       i_uplines                 LIKE TABLE OF tline,
       i_ditable(256)            TYPE c OCCURS 0,
       i_dilines                 LIKE TABLE OF tline,
** Added by Ramchander Rao.K on 27.10.2010
       wa_ditable    LIKE   LINE OF i_ditable.

*--For f4 help on bank key--
DATA : return_tab TYPE  STANDARD TABLE OF ddshretval WITH HEADER LINE.
DATA : it_dynfld TYPE STANDARD TABLE OF dselc  WITH HEADER LINE,
       it_vbrp   TYPE TABLE OF t_vbrp.


*--DECLARATION OF WORK AREAS--*

DATA :  wa_advmuth    TYPE   zadvmuth,
        wa_head       TYPE   t_head,
        wa_advmuti    LIKE   LINE OF i_advmuti,
        wa_item       TYPE   t_item,
        wa_lips LIKE LINE OF i_lips,
*--To delete already assigned billing doc's from F4 Help
        wa_del        TYPE   t_del,
        wa_partner    TYPE   t_partner,
        wa_advmuti1   LIKE   LINE OF i_advmuti1,
        wa_advmh      TYPE   t_advmh,
        wa_advmrh1    TYPE   t_advmrh1,
        wa_mytable    LIKE   LINE OF i_mytable,
        wa_lines      LIKE   LINE OF i_lines,
        wa_mytable1   LIKE   LINE OF i_mytable1,
        wa_lines1     LIKE   LINE OF i_lines1,
        wa_mytable2   LIKE   LINE OF i_mytable2,
        wa_lines2     LIKE   LINE OF i_lines2,
        wa_licences   TYPE   t_licences,
        wa_vbrp       TYPE   t_vbrp,
        wa_advitm     LIKE LINE OF i_advitm,
        wa_advitm1       LIKE LINE OF it_advitm1,
        wa_vbeln      TYPE   t_vbeln,
        wa_kna1       TYPE   t_kna1,
        wa_thead      LIKE   thead,

*--added to display multiple line item ---19.03.2005
        wa_matdesc    TYPE   zmatdesc,
        wa_invdet     TYPE   zinvdet,
        wa_ibrcdet    TYPE   zbrcdet,
        wa_land       TYPE   t_land,
        wa_region     TYPE   t_region,
        wa_shiptyp    TYPE   t173t,

*--added on 04.02.2014
        wa_fin LIKE LINE OF it_fin.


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
       v_vbeln  TYPE  vbrk-vbeln,
       v_kbetr  TYPE  konv-kbetr,
       v_qty    TYPE  fkimg,
       v_qty1   TYPE  fkimg,
       v_dqty   TYPE  fkimg,
       v_tflag  TYPE  i,
       v_tflag1 TYPE  i,
       v_bqty   TYPE  vbrp-fkimg,
       v_bval   TYPE  vbrp-netwr,
       v_lqty   TYPE  vbrp-fkimg,
       v_pqty   TYPE  vbrp-fkimg,
       v_posnr  TYPE vbrp-posnr,
       v_matgrp TYPE  zmmast-matgrp,
       v_tlines TYPE  i,
       v_tablines2  TYPE  i,
       v_matnr1 TYPE  mara-matnr,
       v_waerk1 TYPE  vbrk-waerk,
       v_waerk2 TYPE  vbrk-waerk,
       v_waerk3 TYPE  vbrk-waerk,
       v_waerk4 TYPE  vbrk-waerk,
       v_waerk5 TYPE  vbrk-waerk,
       v_usd TYPE  vbrk-waerk,
       v_epcg_lno TYPE zepcgh-zalno,
       v_chk_epcg TYPE c,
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
       v_ialandl2 TYPE t005t-landx,
       v_shtyp   TYPE  vbkd-vsart,
       v_aubel   TYPE  vbrp-aubel,
       v_aupos   TYPE  vbrp-aupos,
       v_vgbel   TYPE  vbrp-vgbel,
       v_fkdat   TYPE  vbrk-fkdat,
       v_zpacks  LIKE  zqdr-totcar,
       zadvmuth_zpacks LIKE zadvmuth-zpacks ,
       v_consig  LIKE  wa_partner-adrnr,
*       v_docs_mode TYPE zsordph-docs_mode,
       v_modinvamt TYPE zadvmuth1-modinvamt,
       v_bankl1 TYPE zadvmuth-bankl.

* for listbox
DATA: v_name  TYPE vrm_id VALUE 'W_ZEPCGATI-ZALNO',
      v_list  TYPE vrm_values,
      v_value LIKE LINE OF v_list.



*--for bank realisation tab--*
DATA : v_frtinr  TYPE  konv-kwert,
       v_insinr  TYPE  konv-kwert,
       v_cominr  TYPE  konv-kwert,
       v_disinr  TYPE  konv-kwert,
       v_fobinr  TYPE  konv-kwert,
       v_amtinr  TYPE  vbrk-netwr,
*--Added for Multiple Currencies
       v_waerk6 TYPE  vbrk-waerk,
       v_waerk7 TYPE  vbrk-waerk,
       v_waerk8 TYPE  vbrk-waerk,
       sin VALUE 'X',
       mul,
       v_amtinr2 TYPE  vbrk-netwr,
       v_amtinr3 TYPE  vbrk-netwr,
       v_amtinr4 TYPE  vbrk-netwr.
*--end of Addition for Multiple Currencies
DATA v_date1(10).
DATA v_fin(8) TYPE c.


*--for shipping details tab--*
DATA : v_amtinr1  TYPE  vbrk-netwr,
       v_frtinr1  TYPE  konv-kwert,
       v_insinr1  TYPE  konv-kwert,
       v_cominr1  TYPE  konv-kwert,
       v_disinr1  TYPE  konv-kwert,
       v_fobinr1  TYPE  konv-kwert,
       v_question  TYPE      string,
       v_answer    TYPE      c VALUE '1',
       v_lcnum     TYPE vbrk-lcnum,
       v_consad    TYPE adrc-addrnumber,
       v_re        TYPE adrc-addrnumber,
       v_bankl     TYPE akkb-bankl,
       v_banks     TYPE akkb-banks,
       v_land1     TYPE vbrk-land1,
       rad1,
       rad2 VALUE 'X',
       rad3,
       aval,
       naval,
       v_markno(11),
       v_nokind(11).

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



DATA : BEGIN OF wa_conadr,
         name1      TYPE adrc-name1,
         str_suppl1 TYPE adrc-str_suppl1,
         str_suppl2 TYPE adrc-str_suppl2,
         street     TYPE adrc-street,
         city1      TYPE adrc-city1,
         post_code1 TYPE adrc-post_code1,
         country    TYPE adrc-country,
         region     TYPE adrc-region,
       END OF wa_conadr.


DATA : v_cadnr TYPE akkb-cadnr.

DATA : BEGIN OF wa_bkadd,
         name1      TYPE adrc-name1,
         str_suppl1 TYPE adrc-str_suppl1,
         str_suppl2 TYPE adrc-str_suppl2,
         street     TYPE adrc-street,
         city1      TYPE adrc-city1,
         country    TYPE adrc-country,
         post_code1 TYPE adrc-post_code1,
         region     TYPE adrc-region,
         fax_number TYPE adrc-fax_number,
       END OF wa_bkadd.

DATA : v_zcnf  TYPE lfa1-name1,
       v_fwdag TYPE lfa1-name1.

DATA: BEGIN OF i_zbank OCCURS 0,
          banks TYPE bnka-banks,
          bankl TYPE bnka-bankl,
          banka TYPE bnka-banka,
          stras TYPE bnka-stras,
          ort01 TYPE bnka-ort01,
          swift TYPE bnka-swift,
          bnklz TYPE bnka-bnklz,
          brnch TYPE bnka-brnch,
        END OF i_zbank.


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

DATA : it_field TYPE TABLE OF dfies,
       i_return TYPE TABLE OF ddshretval,
        wa_return LIKE LINE OF i_return,
        i_dyn TYPE TABLE OF dynpread,
        wa_dynn1 TYPE dynpread,
        wa_bank LIKE LINE OF i_zbank.

DATA: fl_chk.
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
CONTROLS:  ztabstrip TYPE TABSTRIP.
DATA:      BEGIN OF g_ztabstrip,
             subscreen   LIKE sy-dynnr,
             prog        LIKE sy-repid VALUE 'Z_EMS_ADV_UT_CR_MAT2',
             pressed_tab LIKE sy-ucomm VALUE c_ztabstrip-tab8,
           END OF g_ztabstrip.

CONTROLS : advmutitab     TYPE TABLEVIEW USING SCREEN '3006',
           lictab         TYPE TABLEVIEW USING SCREEN '3010',
           epcgati        TYPE TABLEVIEW USING SCREEN '3005',
*--added to display line item ---19.03.2005
           zinvtab        TYPE TABLEVIEW USING SCREEN '3002',
           lc_docu        TYPE TABLEVIEW USING SCREEN '3002'," added on 29.05.2008
           tc_brc         TYPE TABLEVIEW USING SCREEN '3004'.
DATA : BEGIN OF it_documents OCCURS 0,
          vbeln TYPE vbrk-vbeln,
          fkart TYPE vbrk-fkart,
       END OF it_documents.
DATA :v_modeoftr  TYPE t173t-bezei,
      v_proforma   TYPE vbrk-vbeln,
      v_preship    TYPE vbrk-vbeln.
DATA  v_vbeln1 TYPE zsdtannxinv-vbeln.
DATA: rate_dec5(15) TYPE c,
      value_dec5(15) TYPE c.
DATA: f_waerk TYPE vbrk-waerk.
DATA: temp_zlity TYPE zadvmuth-zlity.  " Added on 04.06.2008
DATA : v_tdname TYPE  stxh-tdname.     " Added on 27.10.2010
DATA : v_vgbel1 TYPE vgbel.
DATA : lv_vbfa_vbeln TYPE vbeln.
