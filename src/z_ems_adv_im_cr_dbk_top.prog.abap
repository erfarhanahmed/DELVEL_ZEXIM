*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_IM_CR_DBK_TOP                           Module Pool      Z_EMS_ADV_IM_CR_DBK
*&
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_im_cr_dbk.

TABLES : zadvddb.

CONSTANTS :  c_one TYPE c VALUE '1'.

TYPES :     BEGIN OF t_vbeln,
               vbeln     TYPE        likp-vbeln,
               erdat     TYPE        likp-erdat,
               vgbel     TYPE        lips-vgbel,
               aedat     TYPE        ekko-aedat,
            END   OF t_vbeln,

            BEGIN OF t_likp,
              vbeln       TYPE        likp-vbeln,
              erdat       TYPE        likp-erdat,
              posnr       TYPE        lips-posnr,
              lfimg       TYPE        lips-lfimg,
              vgbel       TYPE        lips-vgbel,
            END   OF t_likp,

            BEGIN OF t_doc_help,
              vbeln       TYPE        zadvimi-vbeln,
              zinboe      TYPE        zadvimi-zinboe,
              posnr       TYPE        zadvimi-posnr,
              zrqty       TYPE        zadvimi-zrqty,
            END   OF t_doc_help,

            BEGIN OF t_doc_help1,
              vbeln       TYPE        zadvimi-vbeln,
              posnr       TYPE        zadvimi-posnr,
              zrqty       TYPE        zadvimi-zrqty,
            END   OF t_doc_help1,

            BEGIN OF t_ekko,
              ebeln       TYPE        ekko-ebeln,
              aedat       TYPE        ekko-aedat,
            END OF t_ekko.

DATA : i_vbeln       TYPE        TABLE OF t_vbeln,
       i_likp        TYPE        TABLE OF t_likp,
       i_doc_help    TYPE        TABLE OF t_doc_help,
       i_doc_help1   TYPE        TABLE OF t_doc_help1,
       i_ekko        TYPE        TABLE OF t_ekko.

DATA : wa_likp       TYPE        t_likp,
       wa_vbeln      TYPE        t_vbeln,
       wa_doc_help   TYPE        t_doc_help,
       wa_doc_help1  TYPE        t_doc_help1,
       wa_ekko       TYPE        t_ekko.


DATA : it_zadvddb TYPE STANDARD TABLE OF zadvddb.

DATA : ok_code TYPE sy-ucomm,
       v_repid  TYPE sy-repid,
       v_dynum  TYPE sy-dynnr,
       v_vbeln  TYPE likp-vbeln,
       v_answer TYPE c.
