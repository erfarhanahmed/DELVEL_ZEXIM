*&---------------------------------------------------------------------*
*& Report  ZEMS_INV                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT zems_inv_new.

************************************************************************
* Program                : ZEMS_INV                                    *
* Creation Date          : 14-MAY-2004                                 *
* Program Title          : Invoice                                     *
* Program Author         : Puneet Rambal                               *
* Program Type           : Form                                        *
************************************************************************
* Technical Specification:                                             *
* Unit Test Case         :                                             *
* Source Code Review     :                                             *
* Transport No.          : O03K900171                                  *
************************************************************************
* Program Description    : Invoice                                     *
*                                                                      *
*                                                                      *
************************************************************************
* Inputs                                                               *
*    Tables              :                                             *
*    Parameters          : Billing Document Number                     *
*                                                                      *
*    External files      : N/A                                         *
* Outputs                                                              *
*    Reports             : N/A                                         *
*    Tables:             : N/A                                         *
*    Databases           : N/A                                         *
*    Screens             : N/A                                         *
*    Parameters          : N/A                                         *
*    External files      : N/A                                         *
*    Other objects       : N/A                                         *
* Return code set by ABAP: N/A                                         *
************************************************************************
* Modification ID        : N/A                                         *
* Date                   : DD-MMM-YYYY                                 *
* Author                 : N/A                                         *
* Description            : N/A                                         *
* Transport No.          : N/A                                         *
************************************************************************
* Include Name           : N/A                                         *
* Description            : N/A                                         *
* Where called from      : N/A                                         *
************************************************************************
*{   INSERT         SPDK901789                                        5
* Code Added By J.Sridhar
* Smart Form Name Changed
*}   INSERT

*----------------------------------------------------------------------*
* Table Declaration                                                    *
*----------------------------------------------------------------------*
TABLES : vbrk,          " Billing Document Header
         zadvmuth,      "
         zprofile.      " Company Profile


*----------------------------------------------------------------------*
* DECLARATION OF TYPES                                                 *
*----------------------------------------------------------------------*
DATA: t_zadvmuth TYPE zadvmuth,
      t_zadvmuti TYPE zadvmuti,
*{   DELETE         SPDK901133                                        2
*\      t_zprofile TYPE zprofile,
*}   DELETE
      t_vbrk     TYPE vbrk,
      t_vbrp     TYPE vbrp,
      t_vbkd     TYPE vbkd,
      t_konv     TYPE konv,
      t_konv1    TYPE konv,
      v_repid  TYPE  sy-repid VALUE 'ZEMS_INV',
      v_dynum  TYPE  sy-dynnr VALUE '1000'.


TYPES :  BEGIN OF t_vbeln,
          vbeln     TYPE    vbrk-vbeln,
          fkdat     TYPE    vbrk-fkdat,
          kunag     TYPE    vbrk-kunag,
          name1     TYPE    kna1-name1,
          netwr     TYPE    vbrk-netwr,
          waerk     TYPE    vbrk-waerk,
        END OF t_vbeln,

        BEGIN OF t_item,
          vbeln    TYPE      vbrk-vbeln,
          matnr    TYPE      vbrp-matnr,
          fkimg    TYPE      vbrp-fkimg,
          werks    TYPE      vbrp-werks,
          aubel    TYPE      vbrp-aubel,
        END OF t_item,

        BEGIN OF t_vbrk,
        vbeln TYPE vbrk-vbeln,
        knumv TYPE vbrk-knumv,
        waerk TYPE vbrk-waerk,
        END OF t_vbrk,

        BEGIN OF t_vbrp,
        vbeln TYPE vbrp-vbeln,
        posnr TYPE vbrp-posnr,
        matnr TYPE vbrp-matnr, "" added on 04.02.2014
        arktx TYPE vbrp-arktx,
        CHARG TYPE vbrp-CHARG, "" added on 04.02.2014
        fkimg TYPE vbrp-fkimg,
        vrkme TYPE vbrp-vrkme,
        netwr TYPE vbrp-netwr,
        vgbel TYPE vbrp-vgbel,
        vgpos TYPE vbrp-vgpos,
        werks TYPE vbrp-werks,
        meins TYPE vbrp-meins,
        END OF t_vbrp,

        BEGIN OF t_lips,
        vbeln TYPE lips-vbeln,
        posnr TYPE lips-posnr,
        charg TYPE lips-charg,
        matnr TYPE lips-matnr,
        brgew TYPE lips-brgew,
        ntgew TYPE lips-ntgew,
        hsdat TYPE lips-hsdat,
        vfdat TYPE lips-vfdat,
        uecha TYPE lips-uecha,
        END OF t_lips,

        BEGIN OF t_konv,
        knumv TYPE konv-knumv,
        kposn TYPE konv-kposn,
        kschl TYPE  konv-kschl,
        kbetr TYPE  konv-kbetr,
        kwert TYPE  konv-kwert,
        kmein TYPE  konv-kmein,
        zcif  TYPE  konv-kbetr,
        zcif1 TYPE  konv-kwert,
        END OF t_konv,


        BEGIN OF t_konv1,
        knumv TYPE konv-knumv,
        kposn TYPE konv-kposn,
        kschl TYPE  konv-kschl,
        kbetr TYPE  konv-kbetr,
        kwert TYPE  konv-kwert,
        kmein TYPE  konv-kmein,
        zcif  TYPE  konv-kbetr,
        zcif1 TYPE  konv-kwert,
        END OF t_konv1,

        BEGIN OF t_zplant,
        werks TYPE zplant-werks,
        mlno  TYPE zplant-mlno,
        END OF t_zplant,

        BEGIN OF t_t001w,
        werks  TYPE t001w-werks,
        adrnr  TYPE t001w-adrnr,
        END OF t_t001w,

        BEGIN OF t_zmatdesc,
        vbeln TYPE zmatdesc-vbeln,
        posnr TYPE zmatdesc-posnr,
        matnr TYPE zmatdesc-matnr,
        maktx TYPE zmatdesc-maktx,
        END OF t_zmatdesc,


        BEGIN OF t_adrc,
        addrnumber TYPE adrc-addrnumber,
        name1      TYPE adrc-name1,
        street     TYPE adrc-street,
        city1      TYPE adrc-city1,
        post_code1 TYPE adrc-post_code1,
        tel_number TYPE adrc-tel_number,
        fax_number TYPE adrc-fax_number,
        END OF t_adrc,

         BEGIN OF t_mch1,
         matnr TYPE mch1-matnr,
         charg TYPE mch1-charg,
         hsdat TYPE mch1-hsdat,
         vfdat TYPE mch1-vfdat,
         END OF t_mch1,

        BEGIN OF t_makt,
          matnr    TYPE      mara-matnr,
          maktx    TYPE      makt-maktx,
        END OF t_makt.

**** declaration for search help*********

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

       BEGIN OF t_vbfa,
       vbelv TYPE vbfa-vbelv,
       posnv TYPE vbfa-posnv,
       vbeln TYPE vbfa-vbeln,
       posnn TYPE vbfa-posnn,
       END OF t_vbfa.

 TYPES : BEGIN OF t_likp,
        vbeln      TYPE likp-vbeln,
        ztrnam     TYPE likp-ztrnam,
        zdrum_type TYPE likp-zdrum_type,
        END OF t_likp.


DATA : ii_vbeln     TYPE TABLE OF tt_vbeln,
       ii_vbrp      TYPE TABLE OF tt_vbrp,
       ii_kna1      TYPE TABLE OF tt_kna1,
       ii_del      TYPE TABLE OF tt_del,
       i_mytable(256) TYPE c OCCURS 0,
       i_likp     TYPE TABLE OF t_likp.

DATA : ww_vbeln     TYPE tt_vbeln,
       ww_vbrp      TYPE tt_vbrp,
       ww_kna1      TYPE tt_kna1,
       ww_del       TYPE tt_del,
       w_likp     TYPE t_likp.

data : it_tline      TYPE TABLE OF tline WITH HEADER LINE,
         wa_stxh       TYPE  stxh,
       wa_tline      TYPE  tline.

DATA  : v1 TYPE string,
        v2 TYPE string,
        v3 TYPE string,
        v4 TYPE string,
        v5 TYPE string,
        v6 TYPE string,
        v TYPE string.


**** end of declaration for search help*******

*----------------------------------------------------------------------*
* DECLARATION OF INTERNAL TABLES                                       *
*----------------------------------------------------------------------*
DATA: it_lips LIKE lips OCCURS 0 WITH HEADER LINE,
      it_vbeln  TYPE TABLE OF t_vbeln,
      it_item   TYPE TABLE OF t_item,
      it_makt   TYPE TABLE OF t_makt,
      it_t001w  TYPE STANDARD TABLE OF t_t001w,
      it_adrc   TYPE STANDARD TABLE OF t_adrc,
      i_vbrk    TYPE STANDARD TABLE OF t_vbrk,
      i_vbrp    TYPE STANDARD TABLE OF t_vbrp,
      i_lips    TYPE STANDARD TABLE OF t_lips,
      i_konv    TYPE STANDARD TABLE OF t_konv,
      i_konv1    TYPE STANDARD TABLE OF t_konv1,
      i_zplant  TYPE STANDARD TABLE OF t_zplant,
      i_vbfa    TYPE STANDARD TABLE OF t_vbfa,
      i_mch1    TYPE STANDARD TABLE OF t_mch1,
      i_zmatdesc   TYPE STANDARD TABLE OF t_zmatdesc,
      i_zadvitm    TYPE STANDARD TABLE OF zadvitm,
      i_final TYPE STANDARD TABLE OF zems_st_inv.

*---------------------------------------------------------------------*
* DECLARATION OF WORK AREAS                                           *
*---------------------------------------------------------------------*
DATA : wa_vbeln    TYPE    t_vbeln,
       wa_item     TYPE    t_item,
       wa_makt     TYPE    t_makt,
       wa_t001w    TYPE    t_t001w,
       wa_adrc     TYPE    t_adrc,
       wa_vbrk     TYPE    t_vbrk,
       wa_vbrp     TYPE    t_vbrp,
       wa_lips     TYPE    t_lips,
       wa_zplant   TYPE    t_zplant,
       wa_zmatdesc TYPE    t_zmatdesc,
       wa_konv     TYPE    t_konv,
       wa_konv1     TYPE    t_konv1,
       wa_vbfa     TYPE    t_vbfa,
       wa_mch1     TYPE    t_mch1,
       wa_final    TYPE    zems_st_inv.

*---------------------------------------------------------------------*
* DECLARATION OF GLOBAL DATA                                          *
*---------------------------------------------------------------------*
DATA: w_fm_name  TYPE rs38l_fnam,
      w_formname TYPE tdsfname,
      progname   TYPE sy-repid,
      dynnum     TYPE sy-dynnr,
      v_werks    TYPE vbrp-werks,
*{   INSERT         SPDK901133                                        1
     v_adrnr1    TYPE t001-adrnr,
     t_zprofile  TYPE zprofile, "adrc,
     t_zadvmuth1 TYPE zadvmuth1,
     t_zadvmuth2 TYPE zadvmuth2,
     v_ouputinfo TYPE ssfcrescl,
     v_ouputinfo1 TYPE ssfcrespd,
     v_ouputinfo12 TYPE ssfcresop,
     v_len_in    LIKE sood-objlen,
     i_otf       TYPE itcoo OCCURS 0 WITH HEADER LINE,
     i_tline     TYPE TABLE OF tline WITH HEADER LINE,
     filename    TYPE string,
     path        TYPE ibipparms-path,
     w_ctrlop    TYPE ssfctrlop,
     wa_spool LIKE LINE OF v_ouputinfo-spoolids,

*}   INSERT
      v_adrnr    TYPE t001w-adrnr,
      v_aubel    TYPE vbrp-aubel,
      v_zcif1    TYPE konv-kwert,
      v_zcif     TYPE konv-kbetr,
      v_regio    TYPE t001w-regio.

*--------------------------------------------------------------------*
* DECLARATION OF SELECTION SCREEN                                    *
*--------------------------------------------------------------------*
*{   DELETE         SPDK901789                                        4
*\SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
*}   DELETE
*{   INSERT         SPDK901789                                        3
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME.
*}   INSERT

PARAMETERS: p_vbeln LIKE vbrk-vbeln OBLIGATORY,
            p_date  LIKE vbrk-fkdat OBLIGATORY.

SELECTION-SCREEN END OF BLOCK blk.

*--------------------------------------------------------------------*
* INITIALIZATION event                                               *
*--------------------------------------------------------------------*
INITIALIZATION.
  MOVE sy-repid TO progname.
  MOVE sy-dynnr TO dynnum.
*{   INSERT         SPDK906717                                        1
*}   INSERT

*--------------------------------------------------------------------*
* AT SELECTION SCREEN event                                          *
*--------------------------------------------------------------------*
AT SELECTION-SCREEN.



  SELECT SINGLE * FROM vbrk INTO t_vbrk
                              WHERE vbeln EQ p_vbeln.

  IF sy-subrc NE 0.

    MESSAGE e036(zems) WITH 'No Data Found for the Selection Criteria'.

  ENDIF.  " if sy-subrc ne 0.


*--------------------------------------------------------------------*
* AT SELECTION SCREEN ON VALUE REQUEST
*--------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_vbeln.

  SELECT vbeln
          fkdat
          kunag
          netwr
          waerk
      FROM vbrk
      INTO CORRESPONDING FIELDS OF TABLE ii_vbeln
     WHERE fkart IN ('ZF50','ZF51', 'ZF52', 'ZF53').

  IF NOT ii_vbeln IS INITIAL.
    SELECT vbeln
           matnr "" added on 04.02.2014
           arktx
           charg "" added on 04.02.2014
           fkimg
           vrkme
      FROM vbrp
      INTO CORRESPONDING FIELDS OF TABLE ii_vbrp
       FOR ALL ENTRIES IN ii_vbeln
     WHERE vbeln EQ ii_vbeln-vbeln
       AND posnr EQ '10'.

    SELECT kunnr
           name1
      INTO TABLE ii_kna1
      FROM kna1
       FOR ALL ENTRIES IN ii_vbeln
     WHERE kunnr EQ ii_vbeln-kunag.

  ENDIF.
*BREAK-POINT.
*******************************************************added on 04.02.2014
  select matnr
         charg
         hsdat
         vfdat
         FROM mch1
         INTO TABLE i_mch1
         WHERE matnr = wa_vbrp-matnr
         and   charg = wa_vbrp-charg.

***************************************************end added

  LOOP AT ii_vbeln INTO ww_vbeln.
*    READ TABLE it_vbrp INTO wa_vbrp WITH KEY vbeln = wa_vbeln-vbeln.
*    IF sy-subrc IS INITIAL.
*      MOVE wa_vbrp-arktx TO wa_vbeln-arktx.
*      MOVE wa_vbrp-fkimg TO wa_vbeln-fkimg.
*      MOVE wa_vbrp-vrkme TO wa_vbeln-vrkme.
*    ENDIF.
    READ TABLE ii_kna1 INTO ww_kna1 WITH KEY kunnr = ww_vbeln-kunag.
    IF sy-subrc IS INITIAL.
      MOVE ww_kna1-name1 TO ww_vbeln-name1.
    ENDIF.
    MODIFY ii_vbeln FROM ww_vbeln.
  ENDLOOP.
**--Obtaining already assigned Billing Document Numbers
  SELECT vbeln
         fkdat
    FROM zadvmuth
    INTO TABLE ii_del.
**--Deleting NOT assigned billing documents from i_vbeln
**--to display only attached billing Documents
  LOOP AT ii_vbeln INTO ww_vbeln.
    READ TABLE ii_del INTO ww_del WITH KEY vbeln = ww_vbeln-vbeln.
    IF sy-subrc IS NOT INITIAL.
      DELETE ii_vbeln.
    ENDIF.
  ENDLOOP.
*
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'P_VBELN'
      window_title    = 'Billing Documents Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = ii_vbeln
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


*--------------------------------------------------------------------*
* START OF SELECTION event                                           *
*--------------------------------------------------------------------*
START-OF-SELECTION.

  PERFORM get_data.
*  PERFORM get_month.

*--------------------------------------------------------------------*
* END OF SELECTION event                                             *
*--------------------------------------------------------------------*
END-OF-SELECTION.

*--------------------------------------------------------------------*
* For Passing the data to the SMARTFORMS Layout                      *
*--------------------------------------------------------------------*
  PERFORM get_longtext.
  PERFORM form_display.

*&---------------------------------------------------------------------*
*&      Form  get_data
*&---------------------------------------------------------------------*
*       for getting data from various tables
*----------------------------------------------------------------------*
*       No Formal Parameters
*----------------------------------------------------------------------*
FORM get_data.

*{   DELETE         SPDK901133                                        1
*\* getting the exporter details
  SELECT SINGLE * FROM zprofile INTO t_zprofile
                                WHERE bukrs EQ t_vbrk-bukrs.
*}   DELETE
*{   INSERT         SPDK901133                                        2
* Codded Added By G ANIL KUMAR
  SELECT SINGLE adrnr FROM t001 INTO v_adrnr1 WHERE bukrs = t_vbrk-bukrs
                                              AND   spras = sy-langu.
*if sy-subrc is initial.
*select single name1
*              city1
*              post_code1
*              street
*              str_suppl3
*              country
*              sort1
*              sort2
*              time_zone
*              from adrc into (t_zprofile-name1,
*                              t_zprofile-city1,
*                              t_zprofile-post_code1,
*                              t_zprofile-street,
*                              t_zprofile-str_suppl3,
*                              t_zprofile-country,
*                              t_zprofile-sort1,
*                              t_zprofile-sort2,
*                              t_zprofile-time_zone)
*            where addrnumber = v_adrnr1.
*endif.

  SELECT SINGLE * FROM zadvmuth1 INTO t_zadvmuth1 WHERE vbeln = p_vbeln.

  SELECT SINGLE * FROM zadvmuth2 INTO t_zadvmuth2 WHERE vbeln = p_vbeln.

  SELECT * FROM zadvitm INTO TABLE i_zadvitm WHERE vbeln = p_vbeln.

* Codded Added By G ANIL KUMAR
*}   INSERT

* getting the Buyer's Order No. & date from VBKD table
  SELECT SINGLE * FROM vbrp INTO t_vbrp WHERE vbeln EQ p_vbeln.

  SELECT SINGLE * FROM vbkd INTO t_vbkd
                              WHERE vbeln EQ t_vbrp-aubel.

* getting the details from ZADVMUTH table
  SELECT SINGLE * FROM zadvmuth INTO t_zadvmuth
                              WHERE bukrs EQ t_vbrk-bukrs
                              AND   vbeln EQ p_vbeln.

* getting the details from ZADVMUTH table
  SELECT SINGLE * FROM zadvmuti INTO t_zadvmuti
                            WHERE vbeln EQ p_vbeln.



* getting the rate & amount from KONV table
  SELECT SINGLE * FROM konv INTO t_konv WHERE knumv EQ t_vbrk-knumv
                                        AND   kschl EQ 'ZP04' OR
                                              kschl EQ 'ZP05' OR
                                              kschl EQ 'ZP06'.

************kishore
  SELECT SINGLE * FROM konv INTO t_konv1 WHERE knumv EQ t_vbrk-knumv
                                         AND   kschl EQ 'VA00' OR
                                               kschl EQ 'VA01'.
********************

* getting the batch details
  SELECT * FROM lips INTO TABLE it_lips WHERE vbeln EQ t_vbrp-vgbel
                                        AND   uecha NE '0'.

********

  IF NOT p_vbeln IS INITIAL.

    SELECT SINGLE werks aubel FROM vbrp INTO (v_werks, v_aubel)
                  WHERE vbeln EQ p_vbeln.


    SELECT SINGLE adrnr regio FROM t001w INTO (v_adrnr, v_regio)
         WHERE werks EQ v_werks


         .
  ENDIF.


*SELECT VBRK~VBELN
*       VBRK~KNUMV
*       VBRP~VBELN
*       VBRP~POSNR
*       VBRP~ARKTX
*       VBRP~FKIMG
*       VBRP~VRKME
*       VBRP~NETWR
*       VBRP~VGBEL
*       VBRP~VGPOS
*       FROM VBRK AS VBRK
*       JOIN VBRP AS VBRP
*       ON   VBRK~VBELN EQ VBRP~VBELN
*       INTO CORRESPONDING FIELDS OF TABLE I_VBRP.
**       WHERE VBELN EQ P_VBELN.


  SELECT vbeln
         knumv
         FROM vbrk INTO CORRESPONDING FIELDS OF TABLE i_vbrk
         WHERE vbeln EQ p_vbeln.
*{   INSERT         SPDK907515                                        3
  IF NOT i_vbrk[] IS INITIAL.
*}   INSERT

    SELECT vbeln
           posnr
           matnr  "" 04.02.2014
           arktx
           charg  "" 04.02.2014
           fkimg
           vrkme
           netwr
           vgbel
           vgpos
           werks
           meins
           FROM vbrp INTO CORRESPONDING FIELDS OF TABLE i_vbrp
           FOR ALL  ENTRIES IN i_vbrk
           WHERE vbeln EQ i_vbrk-vbeln.
*{   INSERT         SPDK907515                                        4
  ENDIF.
*}   INSERT

  IF NOT i_vbrp[] IS INITIAL.


    SELECT vbelv
           posnv
           vbeln
           posnn
           FROM vbfa INTO CORRESPONDING FIELDS OF TABLE i_vbfa
           FOR ALL ENTRIES IN i_vbrp
           WHERE vbeln EQ i_vbrp-vbeln
           AND posnn EQ i_vbrp-posnr
           AND vbtyp_v EQ 'J'.

    SELECT vbeln
           posnr
           charg
           brgew
           ntgew
           hsdat
           vfdat
           matnr
           FROM lips INTO CORRESPONDING FIELDS OF TABLE i_lips
           FOR ALL ENTRIES IN i_vbfa
           WHERE vbeln EQ i_vbfa-vbelv
           AND posnr EQ i_vbfa-posnv.

    SELECT  knumv
            kposn
            kschl
            kbetr
            kwert
*          kmein
        FROM  konv
        INTO CORRESPONDING FIELDS OF TABLE i_konv
        FOR ALL ENTRIES IN i_vbrk
       WHERE knumv = i_vbrk-knumv.

    SELECT  knumv
            kposn
            kschl
            kbetr
            kwert
*          kmein
        FROM  konv
        INTO CORRESPONDING FIELDS OF TABLE i_konv1
        FOR ALL ENTRIES IN i_vbrk
       WHERE knumv = i_vbrk-knumv.


    SELECT werks
           mlno
           FROM zplant
           INTO CORRESPONDING FIELDS OF TABLE i_zplant
           FOR ALL ENTRIES IN i_vbrp
           WHERE werks = i_vbrp-werks.

    SELECT vbeln
           posnr
           matnr
           maktx
           FROM zmatdesc
           INTO CORRESPONDING FIELDS OF TABLE i_zmatdesc
           FOR ALL ENTRIES IN i_vbrp
           WHERE vbeln EQ i_vbrp-vbeln
           AND   posnr EQ i_vbrp-posnr.

    SELECT matnr
           charg
           hsdat
           vfdat
           FROM mch1
           INTO CORRESPONDING FIELDS OF TABLE i_mch1
           FOR ALL ENTRIES IN i_lips
           WHERE  matnr EQ i_lips-matnr
           AND  charg EQ i_lips-charg.



  ENDIF.

  SELECT vbeln
         ztrnam
         zdrum_type
         FROM likp
         INTO TABLE i_likp
         FOR ALL ENTRIES IN i_vbrp
         WHERE vbeln = i_vbrp-vgbel.

  SORT i_vbrp BY vbeln.

  LOOP AT i_vbrp INTO wa_vbrp.

*  MOVE WA_VBRP-VBELN TO WA_FINAL-VBELN.
    MOVE wa_vbrp-posnr TO wa_final-posnr.
*  MOVE WA_VBRP-ARKTX TO WA_FINAL-ARKTX.
    MOVE wa_vbrp-fkimg TO wa_final-fkimg.
    MOVE wa_vbrp-vrkme TO wa_final-vrkme.
    MOVE wa_vbrp-netwr TO wa_final-netwr.
    MOVE wa_vbrp-meins TO wa_final-meins.
*BREAK pmg-bp.
     READ TABLE i_likp INTO w_likp WITH KEY vbeln = wa_vbrp-vgbel.
    IF sy-subrc IS INITIAL.
      MOVE : w_likp-ztrnam     TO wa_final-ztrnam,
             w_likp-zdrum_type TO wa_final-zdrum_type.
      endif.

    READ TABLE i_vbfa INTO wa_vbfa WITH KEY vbeln = wa_vbrp-vbeln
                                            posnn = wa_vbrp-posnr.
    IF sy-subrc IS INITIAL.
      MOVE wa_vbfa-vbelv TO wa_final-vbelv.
      MOVE wa_vbfa-posnv TO wa_final-posnv.
      MOVE wa_vbfa-posnn TO wa_final-posnn.
    ENDIF.

    READ TABLE i_lips INTO wa_lips WITH KEY vbeln = wa_vbfa-vbelv
                                            posnr = wa_vbfa-posnv.


    IF sy-subrc IS INITIAL.
      MOVE wa_lips-vbeln TO wa_final-vbeln.
      MOVE wa_lips-posnr TO wa_final-posnr.
      MOVE wa_lips-charg TO wa_final-charg.
      MOVE wa_lips-brgew TO wa_final-brgew.
      MOVE wa_lips-ntgew TO wa_final-ntgew.
      MOVE wa_lips-hsdat TO wa_final-hsdat.
      MOVE wa_lips-vfdat TO wa_final-vfdat.
      MOVE wa_lips-matnr TO wa_final-matnr.

    ENDIF.



**************************************************added on 04.02.2014
*
*   READ TABLE i_mch1 INTO wa_mch1 WITH KEY matnr = wa_vbrp-matnr
*                                           charg = wa_vbrp-charg.
**  LOOP at i_mch1 INTO wa_mch1 WHERE matnr = wa_vbrp-matnr
**                                    and charg = wa_vbrp-charg.
*   if sy-subrc IS INITIAL.
**   move wa_mch1-charg to wa_final-charg1.
*endif.
**endloop.
*
************************************************** ***added on 03.02.2014


      SELECT SINGLE *
      FROM stxh
      INTO wa_stxh
      WHERE TDNAME = wa_vbrp-VBELN
      AND   TDID    = '0006'
      AND   TDSPRAS = 'E'
      AND   TDOBJECT = 'VBBK'.

      CLEAR : it_tline.

      IF wa_stxh is NOT INITIAL.
        CALL FUNCTION 'READ_TEXT'
         EXPORTING
*         CLIENT                        = SY-MANDT
          id                            = '0006'
          language                      = 'E'
          NAME                          = wa_stxh-tdname
          OBJECT                        = 'VBBK'
*         ARCHIVE_HANDLE                = 0
*         LOCAL_CAT                     = ' '
*         IMPORTING
*         HEADER                        =
*         OLD_LINE_COUNTER              =
         TABLES
          lines                         = it_tline
*        EXCEPTIONS
*         ID                            = 1
*         LANGUAGE                      = 2
*         NAME                          = 3
*         NOT_FOUND                     = 4
*         OBJECT                        = 5
*         REFERENCE_CHECK               = 6
*         WRONG_ACCESS_TO_ARCHIVE       = 7
*         OTHERS                        = 8
              .
         IF sy-subrc <> 0.
*               Implement suitable error handling here
         ENDIF.
      ENDIF.

      LOOP at it_tline .  ""INTO wa_tline.
        IF sy-tabix = 1.
          v1 = it_tline-tdline.
         ELSEif sy-tabix = 2.
          v2 = it_tline-tdline.
         ELSEif sy-tabix = 3.
          v3 = it_tline-tdline.
         ELSEif sy-tabix = 4.
          v4 = it_tline-tdline.
         ELSEif sy-tabix = 5.
          v5 = it_tline-tdline.
          ELSEif sy-tabix = 6.
          v6 = it_tline-tdline.
        ENDIF.

      ENDLOOP.

      CONCATENATE v1 v2 v3 v4 v5 v6 INTO v.
      wa_final-tdline = v.

      CLEAR : v1,v2,v3,v4,v5,v6,v.
******************************************************End added


    READ TABLE i_vbrk INTO wa_vbrk WITH KEY vbeln = wa_vbrp-vbeln.
    IF  sy-subrc IS INITIAL.
      MOVE wa_vbrk-knumv TO wa_final-knumv.
    ENDIF.

    READ TABLE i_zplant INTO wa_zplant WITH KEY werks = wa_vbrp-werks.

    IF sy-subrc IS INITIAL.

      MOVE wa_zplant-mlno TO wa_final-mlno.

    ENDIF.

    READ TABLE i_zmatdesc INTO wa_zmatdesc WITH KEY vbeln = wa_vbrp-vbeln
                                                   posnr = wa_vbrp-posnr.

    IF sy-subrc IS INITIAL.

      MOVE wa_zmatdesc-maktx TO wa_final-maktx.



    ENDIF.


    APPEND wa_final  TO i_final.


  ENDLOOP.

  LOOP AT i_final INTO wa_final.


    READ TABLE i_mch1 INTO wa_mch1 WITH KEY matnr = wa_final-matnr
                                            charg = wa_final-charg.

    MOVE wa_mch1-hsdat TO wa_final-hsdat.
    MOVE wa_mch1-vfdat TO wa_final-vfdat.

    MODIFY i_final FROM wa_final.

  ENDLOOP.


  SORT i_final BY vbeln posnr.
* ***KONV-KSCHL

  LOOP AT i_konv INTO wa_konv.

*  READ TABLE I_KONV INTO WA_KONV WITH KEY KNUMV = WA_FINAL-KNUMV
*                                     KPOSN = WA_FINAL-POSNR.



    IF wa_konv-kschl  EQ  'ZP04' OR
                              wa_konv-kschl EQ 'ZP05'
                               OR wa_konv-kschl EQ 'ZP06'.

      MOVE wa_konv-kbetr TO wa_final-zcif.
      MOVE wa_konv-kwert TO wa_final-zcif1.

*MOVE WA_KONV-KMEIN TO WA_FINAL-KMEIN.
*MODIFY I_FINAL FROM WA_FINAL.
    ENDIF.


    READ TABLE i_konv1 INTO wa_konv WITH KEY knumv = wa_konv-knumv.


    IF wa_konv1-kschl EQ 'VA00' OR wa_konv1-kschl EQ 'VA01'.

*MOVE WA_KONV-KBETR TO WA_FINAL-ZCIF.
      wa_final-zcif1 = wa_final-zcif1 + wa_konv1-kwert.
    ENDIF.

*CASE WA_KONV-KSCHL.
*
*      WHEN 'ZCIF'.
*
*        V_ZCIF = WA_KONV-KBETR.
*
*         WA_FINAL-ZCIF = V_ZCIF.
*
*        V_ZCIF1 = WA_KONV-KWERT.
*        WA_FINAL-ZCIF1 = V_ZCIF1.
*
*       CLEAR V_ZCIF1.
*       CLEAR V_ZCIF1.
*
*
*ENDCASE.

    MODIFY i_final FROM wa_final TRANSPORTING zcif
                                              zcif1
*                                              KMEIN
                                            WHERE knumv =
                                           wa_konv-knumv
                                       AND posnn = wa_konv-kposn.
*

    CLEAR: wa_konv.
  ENDLOOP.

ENDFORM.                    " get_data
*&---------------------------------------------------------------------*
*&      Form  form_display
*&---------------------------------------------------------------------*
*       to pass the data to the smartforms layout
*----------------------------------------------------------------------*
*       no formal parameters
*----------------------------------------------------------------------*
FORM form_display.

*{   DELETE         SPDK901133                                        1
*\  MOVE text-002 TO w_formname.      "ZEMS_INV form name
*}   DELETE
*{   INSERT         SPDK901133                                        2

** Code Added by ANIL KUMAR G

  MOVE text-003 TO w_formname.
  REFRESH v_ouputinfo-spoolids.
** Code Added by ANIL KUMAR G

*}   INSERT
*BREAK pmg-bp.
* this function is to get the name of the function module generated
* by smartform at runtime.this module returns function module name when
* name of the form is passed to it.
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = w_formname
    IMPORTING
      fm_name            = w_fm_name
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.

  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

* this fucntion module is to print the form.
  CALL FUNCTION w_fm_name
    EXPORTING
      t_vbrk           = t_vbrk
      t_vbrp           = t_vbrp
      t_konv           = t_konv
      t_zprofile       = t_zprofile
      t_vbkd           = t_vbkd
      t_zadvmuth       = t_zadvmuth
      t_zadvmuti       = t_zadvmuti
*{   INSERT         SPDK901133                                        3
      t_zadvmuth1      = t_zadvmuth1
    control_parameters = w_ctrlop

*}   INSERT
      v_werks          = v_werks
      v_adrnr          = v_adrnr
      v_aubel          = v_aubel
      v_regio          = v_regio
      t_zadvmuth2      = t_zadvmuth2
      p_date           = p_date
*      T_LIPS           = i_LIPS
*{   INSERT         SPDK902274                                        4
    IMPORTING
      document_output_info = v_ouputinfo1
      job_output_info  = v_ouputinfo
      job_output_options = v_ouputinfo12

*}   INSERT
    TABLES
      it_lips          = it_lips
      i_final          = i_final[]
      i_text           = i_mytable[]
      i_zadvitm        = i_zadvitm[]
*      i_mch1           = i_mch1     "" added 04.02.2014
    EXCEPTIONS
      formatting_error = 1
      internal_error   = 2
      send_error       = 3
      user_canceled    = 4
      OTHERS           = 5.

  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
*{   INSERT         SPDK902274                                        5

*IF P1 = 'X'.
  IF v_ouputinfo-spoolids[] IS NOT INITIAL AND v_ouputinfo12-tdimmed NE 'X'.

    CALL FUNCTION 'F4_FILENAME'
      EXPORTING
        program_name  = syst-cprog
        dynpro_number = syst-dynnr
*       FIELD_NAME    = ' '
      IMPORTING
        file_name     = path.

    IF path IS NOT INITIAL.

      READ TABLE v_ouputinfo-spoolids INTO wa_spool INDEX 1.

      SUBMIT rstxpdft4 USING SELECTION-SCREEN '1000'
                        WITH spoolno EQ wa_spool
                        WITH p_file  EQ path
                        AND RETURN.
    ENDIF.
  ENDIF.

*}   INSERT

ENDFORM.                    " form_display

*&---------------------------------------------------------------------*
*&      Form  get_longtext
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_longtext .

  DATA v_tdname LIKE stxh-tdname.
  DATA v_line_length  TYPE i.
  DATA wa_thead       LIKE thead.
  DATA: i_lines        LIKE TABLE OF tline.

  DATA:  wa_lines      LIKE LINE OF i_lines,
        wa_mytable    LIKE LINE OF i_mytable.



  wa_thead-tdid       = 'ST'.
  wa_thead-tdspras    = 'E'.
  wa_thead-tdobject   = 'TEXT'.
  wa_thead-tdname     = p_vbeln.

*--to check whether the standard text is present

  SELECT SINGLE tdname
                     FROM stxh
                     INTO v_tdname
                    WHERE tdname EQ p_vbeln
                      AND tdobject EQ 'TEXT'
                      AND tdid EQ 'ST'
                      AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
  IF sy-subrc IS INITIAL.
    CALL FUNCTION 'READ_TEXT'
      EXPORTING
        client   = sy-mandt
        id       = wa_thead-tdid
        language = wa_thead-tdspras
        name     = wa_thead-tdname
        object   = wa_thead-tdobject
      TABLES
        lines    = i_lines.
  ENDIF.

  DELETE i_lines WHERE tdline = '#'.
  LOOP AT i_lines INTO wa_lines.
    wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
    v_line_length = strlen( wa_mytable ).
    IF v_line_length > 0.
      v_line_length = v_line_length - 1.
      wa_mytable = wa_mytable+0(v_line_length).
    ENDIF.
    CLEAR v_line_length.
*           end of truncation
    APPEND wa_mytable TO i_mytable.
  ENDLOOP.


ENDFORM.                    " get_longtext
**&---------------------------------------------------------------------*
**&      Form  GET_MONTH
**&---------------------------------------------------------------------*
**       text
**----------------------------------------------------------------------*
**  -->  p1        text
**  <--  p2        text
**----------------------------------------------------------------------*
*FORM get_month .
*  BREAK pmg-bp.
*  data: lv_month TYPE string.
*   CASE p_vbeln.
*    WHEN '01'.
*      lv_month = 'JANUARY'.
*    WHEN '02'.
*      lv_month = 'FEBRUARY'.
*    WHEN '03'.
*      lv_month = 'MARCH'.
*    WHEN '04'.
*      lv_month = 'APRIL'.
*    WHEN '05'.
*      lv_month = 'MAY'.
*    WHEN '06'.
*      lv_month = 'JUNE'.
*    WHEN '07'.
*      lv_month = 'JULY'.
*    WHEN '08'.
*      lv_month = 'AUGUST'.
*    WHEN '09'.
*      lv_month = 'SEPTEMBER'.
*    WHEN '10'.
*      lv_month = 'OCTOBER'.
*    WHEN '11'.
*      lv_month = 'NOVEMBER'.
*    WHEN '12'.
*      lv_month = 'DECEMBER'.
*  ENDCASE.
*
*ENDFORM.                    " GET_MONTH
