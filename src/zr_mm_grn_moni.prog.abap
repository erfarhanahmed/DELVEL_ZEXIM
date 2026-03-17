*&---------------------------------------------------------------------*
*& Report  ZR_MM_GRN_MONI
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zr_mm_grn_moni.

TABLES:
  ekko,
  ekpo,
  ekes,
  zmigohd,
  mseg,
  mkpf,
  lfa1,
  makt,
  likp,
  ekbe,
  ekkn.
DATA: num TYPE c.

*data declarations
DATA: ls_variant TYPE  disvariant.
ls_variant-report = sy-repid.
ls_variant-username = sy-uname.
*ls_varient = p_layout.

TYPES:
    BEGIN OF ty_ekko,
      ebeln TYPE ekko-ebeln,
      bsart TYPE ekko-bsart,
      lifnr TYPE ekko-lifnr,
      bedat TYPE ekko-bedat,
      END OF ty_ekko,

    BEGIN OF ty_ekpo,
      ebelp TYPE ekpo-ebelp,
      werks TYPE ekpo-werks,
      menge TYPE ekpo-menge,
      netwr TYPE ekpo-netwr,
      END OF ty_ekpo,

    BEGIN OF ty_likp,
      vbeln TYPE likp-vbeln,
      erdat TYPE likp-erdat,
      bldat TYPE likp-bldat,
      END OF ty_likp,

   BEGIN OF ty_ekes,
     eindt TYPE ekes-eindt,
      erdat TYPE ekes-erdat,
      menge TYPE ekes-menge,
      vbeln TYPE ekes-vbeln,
      vbelp TYPE ekes-vbelp,
      END OF ty_ekes,


BEGIN OF ty_mkpf,
      mblnr TYPE mkpf-mblnr,
      mjahr TYPE mkpf-mjahr,
      budat TYPE mkpf-budat,
      cpudt TYPE mkpf-cpudt,
END OF ty_mkpf,


*           mseg declaration
    BEGIN OF ty_mseg,
     mblnr TYPE mseg-mblnr,
      mjahr TYPE mseg-mjahr,
     zeile TYPE mseg-zeile,
      bwart TYPE mseg-bwart,
      matnr TYPE mseg-matnr,
      werks TYPE mseg-werks,
     lgort TYPE mseg-lgort,
      charg TYPE mseg-charg,
      dmbtr TYPE mseg-dmbtr,
      erfmg TYPE mseg-erfmg,
      erfme TYPE mseg-erfme,
      ebeln TYPE mseg-ebeln,
      ebelp TYPE mseg-ebelp,
      aufnr  TYPE mseg-aufnr,
      budat_mkpf TYPE budat,
      cpudt_mkpf TYPE cpudt,
      vbeln_im TYPE mseg-vbeln_im ,
      vbelp_im TYPE mseg-vbelp_im,
      END OF ty_mseg,


   BEGIN OF ty_zmigohd,
      mblnr TYPE  zmigohd-mblnr,
      mjahr  TYPE   zmigohd-mjahr,
      zrgsino TYPE zmigohd-zrgsino,
      zrgdate1 TYPE zmigohd-zrgdate1,
      END OF ty_zmigohd,

   BEGIN OF ty_lfa1,
       lifnr TYPE lifnr,
       name1 TYPE name1_gp,
       werks TYPE lfa1-werks,
       END OF ty_lfa1,

    BEGIN OF ty_makt,
       matnr TYPE matnr,
       maktx TYPE maktx,
       END OF ty_makt,

    BEGIN OF ty_ekkn,
    ebeln TYPE ekkn-ebeln,
    ebelp TYPE ekkn-ebeln,
    kostl TYPE ekkn-kostl,
    vbeln TYPE ekkn-vbeln,
    vbelp TYPE ekkn-vbelp,
    END OF ty_ekkn,

*data declaration of ekko ekpo ekes
   BEGIN OF ty_ekps,
       ebeln TYPE ekko-ebeln,
       bsart TYPE ekko-bsart,
       lifnr TYPE ekko-lifnr,
       bedat TYPE ekko-bedat,
       ebelp TYPE ekpo-ebelp,
       werks TYPE ekpo-werks,
       menge1 TYPE ekpo-menge,
       netwr TYPE ekpo-netwr,
       matnr TYPE ekpo-matnr,
        menge TYPE ekes-menge,
       vbeln TYPE ekes-vbeln,
*       eindt TYPE ekes-eindt,
*       erdat TYPE ekes-erdat,
        vbelp TYPE ekes-vbelp,
    END OF ty_ekps,

   BEGIN OF ty_ekbe,
           ebeln TYPE ekbe-ebeln,
           ebelp TYPE ekbe-ebelp,
           zekkn TYPE ekbe-zekkn,
           vgabe TYPE ekbe-vgabe,
           gjahr TYPE mseg-mjahr,
           belnr TYPE mseg-mblnr,
           buzei TYPE mseg-zeile,

*           BWART type mseg-bwart,
     END OF ty_ekbe,

    BEGIN OF ty_final,
      vbeln TYPE ekes-vbeln,
      eindt TYPE ekes-eindt,
      erdat TYPE ekes-erdat,
      ioentdt TYPE likp-bldat,
      menge TYPE ekes-menge,
      ebeln TYPE ekko-ebeln,
      bsart TYPE ekko-bsart,
      poqnty TYPE ekpo-menge, "perchase qnty
      bedat  TYPE ekko-bedat,
      netwr TYPE ekpo-netwr,
      bldat TYPE  mseg-cpudt_mkpf, "grn posting date
      mblnr TYPE mseg-mblnr,
      zeile TYPE mseg-zeile,
      erfmg TYPE mseg-erfmg,
      budat TYPE mseg-budat_mkpf,  "grn entry date
      dmbtr TYPE mseg-dmbtr,
      aufnr TYPE mseg-aufnr,  "internal order no
      zrgsino TYPE zmigohd-zrgsino,
      zrgdate1 TYPE zmigohd-zrgdate1,
      lifnr TYPE lfa1-lifnr,
      name1  TYPE  lfa1-name1,
      matnr  TYPE makt-matnr,
      maktx  TYPE makt-maktx,
      kostl TYPE ekkn-kostl,
      ebelp TYPE ekpo-ebelp,
      vbelp TYPE ekes-vbelp,
      nodelays TYPE i,
      mjahr TYPE mseg-mjahr,

 END OF ty_final,

  BEGIN OF ty_days,
    nodelays TYPE p,
 END OF ty_days.

*
DATA:it_ekko TYPE TABLE OF ty_ekko,
     it_ekpo TYPE TABLE OF ty_ekpo,
     it_ekes TYPE TABLE OF ty_ekes,
     it_likp TYPE TABLE OF ty_likp,
     it_mseg TYPE TABLE OF ty_mseg,
     it_zmigohd TYPE TABLE OF ty_zmigohd,
     it_ekps TYPE TABLE OF ty_ekps WITH HEADER LINE ,
     it_ekps1 TYPE TABLE OF ty_ekps,
     it_tmkpf TYPE TABLE OF ty_mseg,
     it_final TYPE TABLE OF ty_final WITH HEADER LINE,
     it_lfa1 TYPE TABLE OF ty_lfa1,
     it_makt TYPE TABLE OF ty_makt,
     it_ekkn TYPE TABLE OF ty_ekkn,
     it_days TYPE TABLE OF ty_days,
     it_ekbe TYPE TABLE OF ty_ekbe ,
     it_ekbe1 TYPE TABLE OF ty_ekbe .
*    IT_VARIANT  type table of DISVARIANT.
*       IT_VARIANT  type table of ty_DISVARIANT.



DATA: wa_ekko TYPE ty_ekko,
      wa_ekpo TYPE  ty_ekpo,
      wa_ekes TYPE  ty_ekes,
      wa_likp TYPE  ty_likp,
      wa_mseg TYPE  ty_mseg,
      wa_zmigohd TYPE  ty_zmigohd,
      wa_ekps TYPE ty_ekps,
      wa_ekps1 TYPE ty_ekps,
      wa_tmkpf TYPE ty_mseg,
      wa_final TYPE ty_final,
      wa_lfa1 TYPE ty_lfa1,
      wa_makt TYPE ty_makt,
      wa_ekkn TYPE ty_ekkn,
      wa_ekbe TYPE ty_ekbe,
      wa_ekbe1 TYPE ty_ekbe,
     wa_days TYPE ty_days.
*       wa_VARIANT  type  ty_DISVARIANT.
*      wa_VARIANT  type  DISVARIANT.


DATA: it_fcat TYPE slis_t_fieldcat_alv,
      wa_fcat TYPE slis_fieldcat_alv.
DATA: layout TYPE slis_layout_alv,
*      GD_LAYOUT    TYPE SLIS_LAYOUT_ALV,
      gd_repid     LIKE sy-repid,
      g_save TYPE c VALUE 'X',
      g_variant TYPE disvariant,
       gx_variant TYPE disvariant.


SELECTION-SCREEN: BEGIN OF BLOCK block1 WITH FRAME TITLE text-t01.

SELECT-OPTIONS:
            s_werks FOR ekpo-werks OBLIGATORY, "plant
            s_bedat FOR ekko-bedat,   "purchase order date
            s_ebeln FOR ekko-ebeln,   "purchase order no
            s_erdat FOR likp-erdat,   "inbound doc date
            s_vbeln FOR ekes-vbeln,   "inbound number
            s_budat FOR mseg-budat_mkpf, "grn date
            s_mblnr FOR mseg-mblnr.   "grn no

SELECTION-SCREEN: END OF BLOCK block1.


SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-002 .
PARAMETERS: variant LIKE disvariant-variant.
SELECTION-SCREEN END OF BLOCK b2.

**GETTING DEFAULT VARIANT
INITIALIZATION.
  gx_variant-report = sy-repid.
  CALL FUNCTION 'REUSE_ALV_VARIANT_DEFAULT_GET'
    EXPORTING
      i_save     = g_save
    CHANGING
      cs_variant = gx_variant
    EXCEPTIONS
      not_found  = 2.
  IF sy-subrc = 0.
    variant = gx_variant-variant.
  ENDIF.


*perform declarations
INITIALIZATION.

START-OF-SELECTION.
  PERFORM get_data.

END-OF-SELECTION.
  PERFORM process_data.
  PERFORM display_data.
*&---------------------------------------------------------------------

*&      Form  GET_DATA
*&---------------------------------------------------------------------

*       text
*----------------------------------------------------------------------

*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------

FORM get_data .

  SELECT a~ebeln
         a~bsart
         a~lifnr
         a~bedat
         b~ebelp
         b~werks
         b~menge
         b~netwr
         b~matnr
         c~menge
         c~vbeln
         c~vbelp FROM ekko
        AS a INNER JOIN
         ekpo AS b
        ON a~ebeln = b~ebeln
         INNER JOIN ekes AS c ON
         b~ebeln =  c~ebeln
         AND b~ebelp = c~ebelp
        INTO TABLE it_ekps
        WHERE a~ebeln IN s_ebeln
         AND b~werks IN s_werks
        AND bedat IN s_bedat
        AND vbeln IN s_vbeln.


  it_ekps1[]  = it_ekps[].
  SORT it_ekps1  BY vbeln vbelp.

  DELETE ADJACENT DUPLICATES FROM it_ekps1[] COMPARING vbeln vbelp.

  IF it_ekps[] IS NOT INITIAL.


    SELECT vbeln
            erdat
*            lfdat
            bldat
            FROM likp
            INTO TABLE it_likp
            FOR ALL ENTRIES IN it_ekps
            WHERE vbeln = it_ekps-vbeln
           AND erdat IN s_erdat.


    SELECT ebeln
           ebelp
           ZEKKN
           VGABE
           gjahr
           belnr
           buzei
        FROM ekbe INTO TABLE it_ekbe
          FOR ALL ENTRIES IN it_ekps1
          where ebeln = it_ekps1-ebeln
          and   ebelp = it_ekps1-ebelp
*          and ZEKKN = ' '.
          and VGABE = '1'.

    it_ekbe1[]  = it_ekbe[].
*    SORT it_ekbe1 BY  ebeln ebelp.
* DELETE ADJACENT DUPLICATES FROM it_ekbe1[] COMPARING ebeln ebelp.
   if it_ekbe[] is not initial.

    SELECT
           mblnr
           mjahr
           zeile
           bwart
           matnr
           werks
           lgort
           charg
           dmbtr
           erfmg
           erfme
           ebeln
           ebelp
           aufnr
           budat_mkpf
           cpudt_mkpf
           vbeln_im
           vbelp_im
           FROM mseg INTO TABLE it_mseg
         FOR ALL ENTRIES IN it_ekbe
*         WHERE mblnr IN s_mblnr
*         AND  budat_mkpf IN s_budat
*         AND  vbeln_im = it_ekps-vbeln
*         AND  vbelp_im = it_ekps-vbelp.
         where mblnr = it_ekbe-belnr
         AND  mjahr = it_ekbe-gjahr
         AND  zeile = it_ekbe-buzei
         and    werks in s_werks.

*           AND bwart = '101'
*           or bwart = '102'
*           or bwart = '122'

    it_tmkpf[]  = it_mseg[].
    SORT it_tmkpf DESCENDING BY  mblnr mjahr.

    DELETE ADJACENT DUPLICATES FROM it_tmkpf[] COMPARING mblnr mjahr zeile.

    SELECT mblnr
            mjahr
            zrgsino
            zrgdate1
            FROM zmigohd INTO  TABLE it_zmigohd
           FOR ALL ENTRIES IN it_mseg
            WHERE mblnr = it_mseg-mblnr
            AND   mjahr = it_mseg-mjahr .
*        FOR ALL ENTRIES IN it_ekbe
*           WHERE mblnr = it_ekbe-belnr
*           AND   mjahr = it_ekbe-gjahr .
*
    SELECT lifnr
           name1
           werks FROM lfa1
            INTO TABLE it_lfa1
            FOR ALL ENTRIES IN it_ekps
            WHERE lifnr = it_ekps-lifnr.
*               and    werks = it_ekps-werks .
*
    SELECT matnr
           maktx
           FROM makt
           INTO TABLE it_makt
           FOR ALL ENTRIES IN it_ekps
           WHERE matnr = it_ekps-matnr
           AND   spras  = 'EN'.

    SELECT
      ebeln
      ebelp
      kostl
      vbeln
      vbelp FROM ekkn
    INTO TABLE it_ekkn
    FOR ALL ENTRIES IN it_ekps
    WHERE
      ebeln = it_ekps-ebeln
    AND ebelp = it_ekps-ebelp.


  ENDIF.
endif.
ENDFORM.                    " GET_DATA

*
**&      Form  PROCESS_DATA
**&--------------------------------------------------------------------

*
**       text
**---------------------------------------------------------------------

*
**  -->  p1        text
**  <--  p2        text
**---------------------------------------------------------------------

*
FORM process_data .
  LOOP AT
    it_ekps INTO wa_ekps.
    wa_final-vbeln = wa_ekps-vbeln."inbound no
    wa_final-vbelp = wa_ekps-vbelp."inbound item no
*    wa_final-erdat = wa_ekps-erdat.""inbound date
    wa_final-menge = wa_ekps-menge.""inbound qty
    wa_final-ebeln = wa_ekps-ebeln."PO NO
    wa_final-poqnty = wa_ekps-menge1 ."po quntity
    wa_final-bedat = wa_ekps-bedat."PO date
    wa_final-lifnr = wa_ekps-lifnr."vendor code
    wa_final-netwr = wa_ekps-netwr."purchase amount
    wa_final-ebelp = wa_ekps-ebelp.  "Item no of purchasing document
    wa_final-bsart = wa_ekps-bsart.  "purchase doc type.



    READ TABLE it_likp INTO wa_likp WITH KEY vbeln = wa_ekps-vbeln
                               .
    IF sy-subrc EQ 0.
      wa_final-erdat = wa_likp-erdat."inbound entry  date
*      wa_final-ioentdt = wa_likp-lfdat ."inbound entry dat
      wa_final-ioentdt = wa_likp-bldat . "inbound posting date
    ENDIF.

    READ TABLE it_tmkpf INTO wa_tmkpf WITH KEY vbeln_im  = wa_ekps-vbeln
                                               vbelp_im = wa_ekps-vbelp.
*
    IF wa_tmkpf-bwart EQ '101'.
      IF sy-subrc EQ 0.

        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = wa_tmkpf-aufnr "internal order no
          IMPORTING
            output = wa_final-aufnr.
        wa_final-mblnr = wa_tmkpf-mblnr."GRN no
        wa_final-zeile = wa_tmkpf-zeile. "GRN Item
        wa_final-erfmg = wa_tmkpf-erfmg."GRN qunity-----
        wa_final-dmbtr = wa_tmkpf-dmbtr."GRN value
        wa_final-budat = wa_tmkpf-budat_mkpf. "grn posting date
        wa_final-bldat = wa_tmkpf-cpudt_mkpf. "grn entry date.
        wa_final-mjahr = wa_tmkpf-mjahr.  "grn doc year.

      ENDIF.
      CLEAR:wa_tmkpf-bwart.


    ELSEIF wa_tmkpf-bwart EQ '102' .

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = wa_tmkpf-aufnr "internal order no
        IMPORTING
          output = wa_final-aufnr.
      wa_final-mblnr = 'GRN cancelled '."GRN no
      wa_final-zeile = ' '. "GRN Item
      wa_final-erfmg = ' '."GRN qunity-----
      wa_final-dmbtr = ' '."GRN value
      wa_final-budat = ' '. "grn posting date
      wa_final-bldat = ' '. "grn entry date.
      wa_final-mjahr = wa_tmkpf-mjahr.

      CLEAR:wa_tmkpf-bwart.

    ELSEIF wa_tmkpf-bwart EQ '122' .

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = wa_tmkpf-aufnr "internal order no
        IMPORTING
          output = wa_final-aufnr.
      wa_final-mblnr = 'GRN cancelled '."GRN no
      wa_final-zeile = ' '. "GRN Item
*      wa_final-erfmg = ' '."GRN qunity-----
      wa_final-dmbtr = ' '."GRN value
      wa_final-budat = ' '. "grn posting date
      wa_final-bldat = ' '. "grn entry date.
      wa_final-mjahr = wa_tmkpf-mjahr.

      CLEAR:wa_tmkpf-bwart.

    ELSE.
*      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*        EXPORTING
*          input  = wa_tmkpf-aufnr "internal order no
*        IMPORTING
*          output = wa_final-aufnr.
      wa_final-mblnr = 'No GRN'."GRN no
      wa_final-zeile = ' '. "GRN Item
      wa_final-erfmg = ' '."GRN qunity-----
      wa_final-dmbtr = ' '."GRN value
      wa_final-budat = ' '. "grn posting date
      wa_final-bldat = ' '. "grn entry date.
      wa_final-mjahr = wa_tmkpf-mjahr.

    ENDIF.

    CLEAR:wa_tmkpf-bwart.

    READ TABLE it_zmigohd INTO wa_zmigohd WITH KEY
    mblnr =  wa_final-mblnr
    mjahr = wa_final-mjahr.
    IF sy-subrc EQ 0.
*    wa_final-mblnr = wa_zmigohd-mblnr."GRN no
      wa_final-zrgsino = wa_zmigohd-zrgsino ."Gate no
      wa_final-zrgdate1 = wa_zmigohd-zrgdate1."Gate date
    ENDIF.

    READ TABLE it_lfa1  INTO wa_lfa1  WITH KEY lifnr = wa_ekps-lifnr.
    IF sy-subrc EQ 0.

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = wa_lfa1-lifnr
        IMPORTING
          output = wa_final-lifnr.
      wa_final-name1 = wa_lfa1-name1.
    ENDIF.

    READ TABLE it_makt INTO wa_makt WITH KEY matnr = wa_ekps-matnr.
    IF sy-subrc EQ 0.

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = wa_makt-matnr
        IMPORTING
          output = wa_final-matnr.
      wa_final-maktx = wa_makt-maktx.
    ENDIF.

    READ TABLE it_ekkn INTO wa_ekkn WITH KEY  ebeln = wa_ekps-ebeln
                                               ebelp = wa_ekps-ebelp.

    IF sy-subrc EQ 0.
      wa_final-kostl = wa_ekkn-kostl.
    ENDIF.


    IF wa_final-mblnr = 'No GRN'.
      wa_final-nodelays = ' '.

    ELSEIF wa_final-mblnr = 'GRN cancel'.
      wa_final-nodelays = ' '.

    ELSE.
      wa_final-nodelays =  wa_final-ioentdt - wa_final-bldat .

      IF wa_final-nodelays < 0.
        wa_final-nodelays = -1 * wa_final-nodelays.
      ENDIF.
    ENDIF.
* endloop.
    APPEND wa_final TO it_final.

    CLEAR:
 wa_ekko,wa_ekpo,wa_ekes,wa_likp,wa_ekbe,wa_mseg,wa_zmigohd,wa_ekps,
     wa_tmkpf,wa_final,wa_lfa1,wa_makt,wa_ekkn,wa_days.

  ENDLOOP.
  DELETE  it_final WHERE
  mblnr NOT IN s_mblnr.
  DELETE it_final WHERE budat NOT IN s_budat.
  DELETE it_final WHERE bsart = 'ZUB2'.
  DELETE it_final WHERE erdat NOT IN  s_erdat.

ENDFORM.                    " PROCESS_DATA
*&---------------------------------------------------------------------

*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------

*       text
*----------------------------------------------------------------------

*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------



FORM display_data .

*     Call ALV

**->Bulid field catalog table.
  PERFORM fill_field_catalog.
  layout-colwidth_optimize  = 'X'.
*  is_variant               = p_layout .

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program      = sy-repid
      i_grid_title            = ' '
      i_callback_user_command = 'USER_COMMAND'
      is_layout               = layout
*     i_save                  = 'A'
      i_save                  = 'X'
      i_default               = 'X'
      it_fieldcat             = it_fcat
      is_variant              = ls_variant
*     is_variant              = p_layout
    TABLES
      t_outtab                = it_final[]
    EXCEPTIONS
      program_error           = 1
      OTHERS                  = 2.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
*
*layout code*
*
*data: gs_variant like disvariant.
*gs_variant-report = sy-report.
*then pass gs_variant to the IS_VARAINT parameter of the ALV_GRID.
*
*layout code end


ENDFORM.                    " DISPLAY_DATA


*&---------------------------------------------------------------------*
*&      Form  user_command
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->RF_UCOMM   text
*      -->RS         text
*----------------------------------------------------------------------*

FORM user_command USING r_ucomm       LIKE sy-ucomm
                        rs_selfield  TYPE slis_selfield.

  CASE rs_selfield-fieldname.

    WHEN 'VBELN'.
      READ TABLE it_final INDEX rs_selfield-tabindex INTO wa_final.
      IF sy-subrc = 0.
        SET PARAMETER ID 'VLM' FIELD wa_final-vbeln.
        CALL TRANSACTION 'VL33N' AND SKIP FIRST SCREEN.

      ENDIF.
    WHEN 'EBELN'.
      READ TABLE it_final INDEX rs_selfield-tabindex INTO wa_final.
      IF sy-subrc = 0.
        SET PARAMETER ID 'BES' FIELD wa_final-ebeln.
        CALL TRANSACTION 'ME23N' AND SKIP FIRST SCREEN.
      ENDIF.
*
    WHEN 'MBLNR'.
      READ TABLE it_final INDEX rs_selfield-tabindex INTO
      wa_final.
      IF sy-subrc = 0.
        SET PARAMETER ID 'MBN' FIELD wa_final-mblnr.
        CALL TRANSACTION 'MIGO' AND SKIP FIRST SCREEN.
      ENDIF.
  ENDCASE.

ENDFORM.                    "user_command




*&---------------------------------------------------------------------

*&      Form  FILL_FIELD_CATALOG
*&---------------------------------------------------------------------

*       text
*----------------------------------------------------------------------

*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------


FORM fill_field_catalog .
  wa_fcat-fieldname   = 'VBELN'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Inbound No'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname = 'VBELP'.
  wa_fcat-tabname  = 'IT_FINAL'.
  wa_fcat-seltext_m  = 'Inbound Item no'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat.

  wa_fcat-fieldname   = 'ERDAT'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Inbound Entry Date'.
*  wa_fcat-seltext_m   = 'Inbound Doc Date'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'IOENTDT'.
  wa_fcat-tabname     = 'IT_FINAL'.
*  wa_fcat-seltext_m   = 'Inbound Entry Date'.
*   wa_fcat-seltext_m   = 'Inbound delivery Date'
  wa_fcat-seltext_m   = 'Inbound Posting Date'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'MENGE'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Inbound Qty'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'EBELN'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'PO Number'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname = 'EBELP'.
  wa_fcat-tabname   = 'IT_FINAL'.
  wa_fcat-seltext_m = 'Item no of PO'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat.



  wa_fcat-fieldname   = 'POQNTY'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'PO Qty'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'BEDAT'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Purchase Order Date'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'NETWR'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Purchase Amount'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

*
  wa_fcat-fieldname   = 'BUDAT'.
  wa_fcat-tabname     = 'IT_FINAL'.
*  wa_fcat-seltext_m   = 'GRN Entry Date'.
  wa_fcat-seltext_m   = 'GRN posting Date'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.


  wa_fcat-fieldname   = 'MBLNR'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'GRN No'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.


  wa_fcat-fieldname   = 'ZEILE'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'GRN Item'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'ERFMG'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'GRN Qty'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

*
  wa_fcat-fieldname   = 'BLDAT'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'GRN Entry Date'.
*  wa_fcat-seltext_m   = 'GRN  Date'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.


*
  wa_fcat-fieldname   = 'DMBTR'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'GRN value'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.
*
  wa_fcat-fieldname   = 'AUFNR'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Internal Order No'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'ZRGSINO'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Gate No'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.
*
  wa_fcat-fieldname   = 'ZRGDATE1'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Gate Date'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.
*
  wa_fcat-fieldname   = 'LIFNR'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Vendor Code'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.
*
  wa_fcat-fieldname   = 'NAME1'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Vendor Name'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.
*
  wa_fcat-fieldname   = 'MATNR'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Material Code'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'MAKTX'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Material Desc'.
  APPEND wa_fcat TO it_fcat.
  CLEAR  wa_fcat.

  wa_fcat-fieldname   = 'KOSTL'.
  wa_fcat-tabname     = 'IT_FINAL'.
  wa_fcat-seltext_m   = 'Cost Centre'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat.


*
  wa_fcat-fieldname = 'NODELAYS'.
  wa_fcat-tabname = 'it_final'.
  wa_fcat-seltext_m = 'No of Delays'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat.


ENDFORM.                    " FILL_FIELD_CATALOG
