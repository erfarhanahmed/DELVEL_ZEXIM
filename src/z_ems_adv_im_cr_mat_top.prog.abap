*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_IM_CR_MAT_TOP                           Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_im_cr_mat MESSAGE-ID zems.

*----------------------------------------------------------------------*
*--declaration of tables
*----------------------------------------------------------------------*
TABLES :     zadvimh,
             zadvimi,
             zadvimtab,
             zimtab,
             zimlic.

*----------------------------------------------------------------------*
*--declaration of constants
*----------------------------------------------------------------------*
CONSTANTS :  c_one        TYPE        c        VALUE '1',
             c_zero       TYPE        c        VALUE '0',
             c_1          TYPE        i        VALUE  1,
             c_0          TYPE        i        VALUE  0,
             c_x          TYPE        c        VALUE 'X',
             c_space      TYPE        c        VALUE  ' '.

*----------------------------------------------------------------------*
*--declaration of controls
*----------------------------------------------------------------------*
CONTROLS :   shiptab      TYPE        TABLEVIEW USING SCREEN '3001',
             lictab       TYPE        TABLEVIEW USING SCREEN '3003'.

*----------------------------------------------------------------------*
*--declaration of types
*----------------------------------------------------------------------*
TYPES :      BEGIN OF t_vbeln,
                vbeln     TYPE        likp-vbeln,
                erdat     TYPE        likp-erdat,
                vgbel     TYPE        lips-vgbel,
                aedat     TYPE        ekko-aedat,
             END   OF t_vbeln,

             BEGIN OF t_ekpo,
                ebeln     TYPE        ekpo-ebeln,
                ebelp     TYPE        ekpo-ebelp,
                netpr     TYPE        ekpo-netpr,
             END   OF t_ekpo,

             BEGIN OF t_lic,
                zalno     TYPE        zadvmri-zalno,
                zlsdt     TYPE        zadvmrh-zlsdt,
                fkimg     TYPE        zadvmri-fkimg,
                zmeins    TYPE        zadvmri-zmeins,
             END   OF t_lic,

            BEGIN OF t_depb_help,
                zalno     TYPE        zdepbrvh-zalno,
                zlsdt     TYPE        zdepbrvh-zlsdt,
                zfobrv    TYPE        zdepbrvh-zfobrv,
            END   OF t_depb_help,

            BEGIN OF t_lichead,
                zalno     TYPE        zadvmrh-zalno,
                zlsdt     TYPE        zadvmrh-zlsdt,
                zradat    TYPE        zadvmrh-zradat,
            END   OF t_lichead,

            BEGIN OF t_tempadvimi,
                vbeln     TYPE        zadvimi-vbeln,
                posnr     TYPE        zadvimi-posnr,
                zrqty     TYPE        zadvimi-zrqty,
            END   OF t_tempadvimi.

*----------------------------------------------------------------------*
*--type used to declare internal tables for f4 help of the
*--shipping document number
*----------------------------------------------------------------------*
TYPES:      BEGIN OF t_likp,
              vbeln       TYPE        likp-vbeln,
              erdat       TYPE        likp-erdat,
              posnr       TYPE        lips-posnr,
              lfimg       TYPE        lips-lfimg,
              vgbel       TYPE        lips-vgbel,
            END   OF t_likp,

            BEGIN OF t_ekko,
              ebeln       TYPE        ekko-ebeln,
              aedat       TYPE        ekko-aedat,
            END OF t_ekko,

            BEGIN OF t_lips,
              vbeln       TYPE        lips-vbeln,
              posnr       TYPE        lips-posnr,
              lfimg       TYPE        lips-lfimg,
            END   OF t_lips,

            BEGIN OF t_doc_help,
              vbeln       TYPE        zadvimi-vbeln,
              zinboe      TYPE        zadvimi-zinboe,
              posnr       TYPE        zadvimi-posnr,
              zrqty       TYPE        zadvimi-zrqty,
            END   OF t_doc_help,

            BEGIN OF t_sold,
              zalno       TYPE        zdepbrvh-zalno,
              zfobso      TYPE        zdepbrvh-zfobso,
              zdepbamt    TYPE        zdepbrvh-zdepbamt,
              zamtpaid    TYPE        zdepbrvh-zamtpaid,
              zpurind     TYPE        zdepbrvh-zpurind,
            END   OF t_sold,

            BEGIN OF t_doc_help1,
              vbeln       TYPE        zadvimi-vbeln,
              posnr       TYPE        zadvimi-posnr,
              zrqty       TYPE        zadvimi-zrqty,
            END   OF t_doc_help1,

*--FOR EXCHANGE RATE
        BEGIN OF t_exch,
          vfrdt TYPE zexmast-vfrdt,
          exleo TYPE zexmast-exleo,
        END OF t_exch,
*--FOR EXCHANGE RATE TO GET FROM
        BEGIN OF t_exch_t,
          gdatu TYPE tcurr-gdatu,
          ukurs TYPE tcurr-ukurs,
        END OF t_exch_t.

*----------------------------------------------------------------------*
*--declaration of internal tables
*----------------------------------------------------------------------*
DATA :      i_vbeln       TYPE        TABLE OF t_vbeln,
            i_advimtab    TYPE        TABLE OF zadvimtab,
            i_advimi      TYPE        TABLE OF zadvimi,
            i_tempadvimi  TYPE        TABLE OF t_tempadvimi,
            i_tempadvimi1 TYPE        TABLE OF t_tempadvimi,
            i_imlict      TYPE        TABLE OF zimlic,
            i_imlic       TYPE        TABLE OF zimlic,
            i_imtab       TYPE        TABLE OF zimtab ,
            i_temp        TYPE        TABLE OF zimlic,
            i_sold        TYPE        TABLE OF t_sold,
            i_likp        TYPE        TABLE OF t_likp,
            i_lips        TYPE        TABLE OF t_lips,
            i_doc_help    TYPE        TABLE OF t_doc_help,
            i_doc_help1   TYPE        TABLE OF t_doc_help1,
            i_lichead     TYPE        TABLE OF t_lichead,
            i_ekpo        TYPE        TABLE OF t_ekpo,
            i_ekko        TYPE        TABLE OF t_ekko,
            i_depb_help   TYPE        TABLE OF t_depb_help,
            i_lic         TYPE        TABLE OF t_lic.




DATA : it_exch   TYPE TABLE OF t_exch,
       wa_exch   TYPE t_exch,
       it_exch_t TYPE TABLE OF t_exch_t,
       wa_exch_t TYPE t_exch_t,
       wa        TYPE zimtab.

*----------------------------------------------------------------------*
*--declaration of work areas
*----------------------------------------------------------------------*
DATA :      wa_advimi     TYPE        zadvimi,
            wa_imtab      TYPE        zimtab,
            wa_ekpo       TYPE        t_ekpo,
            wa_ekko       TYPE        t_ekko,
            wa_vbeln      TYPE        t_vbeln,
            wa_advmri     TYPE        zadvmri,
            wa_temp       TYPE        zimlic,
            wa_sold       TYPE        t_sold,
            wa_lichead    TYPE        t_lichead,
            wa_lic        TYPE        t_lic,
            wa_likp       TYPE        t_likp,
            wa_lips       TYPE        t_lips,
            wa_doc_help   TYPE        t_doc_help,
            wa_doc_help1  TYPE        t_doc_help1,
            wa_imlict     TYPE        zimlic,
            wa_depb_help  TYPE        t_depb_help,
            wa_imlic      TYPE        zimlic,
            wa_advimtab   TYPE        zadvimtab,
            wa_tempadvimi TYPE        t_tempadvimi,
            wa_imtabt     TYPE        zimtab,
            wa_imtemp     TYPE        zimtab,
            wa_dfrvi      TYPE        zdfrvi,
            wa_depbrvi    TYPE        zdepbrvi,
            wa_depbrvh    TYPE        zdepbrvh.

*----------------------------------------------------------------------*
*--declaration of variables
*----------------------------------------------------------------------*
DATA :      ok_code       TYPE        sy-ucomm,
            v_vbeln       TYPE        likp-vbeln,
            v_repid       TYPE        sy-repid,
            v_matgrp      TYPE        zmmast-matgrp,
            v_name1       TYPE        lfa1-name1,
            v_lines       TYPE        i,
            v_qty_flag    TYPE        i,
            v_netpr       TYPE        ekpo-netpr,
            v_netwr       TYPE        vbrp-netwr,
            v_lando       TYPE        t005t-landx,
            v_landc       TYPE        t005t-landx,
            v_dynum       TYPE        sy-dynnr,
            v_ascval      TYPE        zadvimi-zacsval,
            v_totqty      TYPE        zimtab-fkimg,
            v_inscu       TYPE        komk-waerk,    "insurance curr key
            v_frtcu       TYPE        komk-waerk,     "frieght curr key
            v_intcu       TYPE        komk-waerk,     "interest curr
            v_zcd         TYPE        zmmast-zcd,     "Customs duty
            v_zcvd        TYPE        zmmast-zcvd,    "cvd
            v_zsad        TYPE        zmmast-zsad,    "sad
            v_educess     TYPE        zmmast-zeducess,"educational cess
            v_zaddty      TYPE        zmmast-zaddty,
            v_zecess      TYPE        zmmast-zecess,
            v_zecd        TYPE        zmmast-zecd,    "Basic Customs
            v_zctm        TYPE        zmmast-zctm,    "Cess on text.Mech
            v_zecoc       TYPE        zmmast-zecoc,   "Ecess on Customs
            tx_zcdamt(30) TYPE        c,
            tx_zcvdamt(30) TYPE       c,
            tx_zedamt(30) TYPE        c,
            tx_zectd(30)  TYPE        c,
            tx_zseccvd(30) TYPE       c,
            tx_zsectd(30)  TYPE       c,
            v_totasc      TYPE        vbrp-netwr,     "tot asces. value
            v_totdtval    TYPE        vbrp-netwr,     "tot duty value
            v_actdrpd     TYPE        vbrp-netwr,     "actual duty paid
            v_dtunpt      TYPE        vbrp-netwr,    "duty under protest
            v_cdsave      TYPE        vbrp-netwr,     "CD Saved
            v_cvdsave     TYPE        vbrp-netwr,     "CVD Saved
            v_sadsave     TYPE        vbrp-netwr,     "SAD Saved
            v_edusave     TYPE        vbrp-netwr,     "Edu.Cess Saved
            v_zacsval     TYPE        vbrp-netwr,
            v_oglval      TYPE        vbrp-netwr,
            v_oglcd       TYPE        vbrp-netwr,
            v_acesval     TYPE        vbrp-netwr,
            v_oglcvd      TYPE        vbrp-netwr,
            v_netwr1      TYPE        vbrp-netwr,
            v_depbcr      TYPE        vbrp-netwr,
            v_answer      TYPE        c,
            v_acpd        TYPE        vbrp-netwr,
            v_acpd1       TYPE        vbrp-netwr,
            v_index       TYPE        sy-tabix,
            v_radat       TYPE        zadvmrh-zradat,

            v_zectd       TYPE        zmmast-zetd,
            v_zseccvd     TYPE        zmmast-zsecvd,
            v_zsectd      TYPE        zmmast-zsetd,

            landper       TYPE        p DECIMALS 2.


DATA : v_wbcd   TYPE  vbrp-netwr,
       v_wcvd   TYPE  vbrp-netwr,
       v_wectxm TYPE  vbrp-netwr,
       v_weccvd TYPE  vbrp-netwr,
       v_wseccvd TYPE  vbrp-netwr,
       v_wECTD  TYPE  vbrp-netwr,
        v_wSECTD  TYPE  vbrp-netwr,
       v_wecust TYPE  vbrp-netwr,
       v_weccust TYPE  vbrp-netwr,
       v_wzddty  TYPE  vbrp-netwr,
       v_tdwepcg TYPE vbrp-netwr,
       v_tecess  TYPE vbrp-netwr,
       v_teducess TYPE vbrp-netwr,
       v_tsad    TYPE vbrp-netwr.


*--for controling cursor
DATA:      BEGIN OF tc_cursor,
             line         TYPE        i,
             field        TYPE        scrfname,
             area         LIKE        dd03l-fieldname,
           END OF tc_cursor,
           tc_cursor_line TYPE i,
           tc_lines       TYPE i.

LOAD-OF-PROGRAM.
  MOVE 'INR' TO v_inscu.
  MOVE 'INR' TO v_frtcu.
