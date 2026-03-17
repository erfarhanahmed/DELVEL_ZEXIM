*&---------------------------------------------------------------------*
*& Include ZBILL_EXCHNEW1TOP                                 Module Pool      ZBILL_EXCHANGE
*&
*&---------------------------------------------------------------------*

PROGRAM  zbill_exchange.

TABLES: zboe.
TYPES :  BEGIN OF tt_vbeln,
          vbeln     TYPE    vbrk-vbeln,
          fkdat     TYPE    vbrk-fkdat,
          kunag     TYPE    vbrk-kunag,
          name1     TYPE    kna1-name1,
          netwr     TYPE    vbrk-netwr,
          waerk     TYPE    vbrk-waerk,
        END OF tt_vbeln,

        BEGIN OF tt_vbrp,
          vbeln     TYPE    vbrp-vbeln,
          arktx     TYPE    vbrp-arktx,
          fkimg     TYPE    vbrp-fkimg,
          vrkme     TYPE    vbrp-vrkme,
        END OF tt_vbrp,

        BEGIN OF tt_kna1,
          kunnr     TYPE    kna1-kunnr,
          name1     TYPE    kna1-name1,
        END OF tt_kna1,

         BEGIN OF tt_del,
         vbeln  TYPE  zadvmuth-vbeln,
         fkdat  TYPE  zadvmuth-fkdat,
       END OF tt_del,

       BEGIN OF t_zadvmuth1,
         vbeln TYPE zadvmuth1-vbeln,
         lcno TYPE zadvmuth1-lcno,
       END OF t_zadvmuth1.

TYPES: BEGIN OF t_boe,
        mandt TYPE mandt,
        vbeln TYPE vbrk-vbeln,
        ducn  TYPE string,
        name    TYPE string,
        address     TYPE string,
        str     TYPE string,
        city    TYPE string,
        val1     TYPE string,
        ptrm1    TYPE zadvmuth-vtext,
        check1 TYPE c,
        val2     TYPE string,
        ptrm2    TYPE zadvmuth-vtext,
        check2 TYPE c,
        val3     TYPE string,
        ptrm3    TYPE zadvmuth-vtext,
        check3 TYPE c,
        val4     TYPE string,
        ptrm4    TYPE zadvmuth-vtext,
        check4 TYPE c,
       END OF t_boe.

TYPES: BEGIN OF t_address,
        name    TYPE string,
        add     TYPE string,
        str     TYPE string,
        city    TYPE string,
       END OF t_address.
DATA: wa_boe TYPE zboe,
      c_address TYPE adrc,
      v_kunnr TYPE kna1-kunnr,
      v_adrnr TYPE kna1-adrnr.
DATA: BEGIN OF wa_boe1,
        vtext TYPE zadvmuth1-vtext,
        netwr TYPE zadvmuth-netwr,
      END OF wa_boe1.

DATA : ii_vbeln     TYPE TABLE OF tt_vbeln,
       ii_vbeln1    TYPE TABLE OF tt_vbeln,
       ii_vbrp      TYPE TABLE OF tt_vbrp,
       ii_kna1      TYPE TABLE OF tt_kna1,
       i_zadvmuth1  TYPE TABLE OF  t_zadvmuth1,
       ii_del      TYPE TABLE OF tt_del.



DATA : ww_vbeln     TYPE tt_vbeln,
       ww_vbrp      TYPE tt_vbrp,
       ww_kna1      TYPE tt_kna1,
       wa_zadvmuth1  TYPE t_zadvmuth1,
       ww_del       TYPE tt_del.

DATA : v_lcno LIKE zadvmuth1-lcno,
       tp_val1 TYPE vbrk-netwr,
       tp_ptrm1 TYPE zadvmuth1-vtext.

DATA : i_bill            TYPE   TABLE OF zadvmuth.
DATA : i_bill1            TYPE   TABLE OF zadvmuth.


*--declaration of work variables--*
DATA : v_vbeln           TYPE      vbrk-vbeln,
       v_brcno           TYPE      zadvmuth-zbrcno,
       v_werks           TYPE      vbrp-werks,
       v_bukrs           TYPE      vbrk-bukrs,
       v_repid           TYPE      sy-repid,
       v_dynnr           TYPE      sy-dynnr,
       v_vtext           TYPE      zadvmuth-vtext,
       v_netwr           TYPE      zadvmuth-netwr.
DATA : wa_bill   TYPE   zadvmuth.
DATA : wa_bill1   TYPE   zadvmuth.
DATA : v_form            TYPE      tdsfname VALUE 'ZBILL_EXCHNGE',
       v_form1            TYPE      tdsfname VALUE 'ZBILL_EXCHNGE2',
       v_fmname          TYPE      rs38l_fnam.
DATA : v_netwr1 TYPE vbrk-netwr.
DATA: ok_code LIKE sy-ucomm.

DATA : split TYPE char20.
*&---------------------------------------------------------------------*
*&      Module  VALUE_CHACK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE value_check INPUT.
  v_netwr1 = wa_boe-val1 + wa_boe-val2 + wa_boe-val3 + wa_boe-val4.
  IF v_netwr1 GT wa_boe1-netwr.
    MESSAGE 'Total Split Amount Should Not Exceed Bill Amount' TYPE 'E'.
  ENDIF.
ENDMODULE.                    "value_chack INPUT
