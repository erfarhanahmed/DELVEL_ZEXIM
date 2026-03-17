*&---------------------------------------------------------------------*
*& Report  Z_EMS_COF
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_ems_cof.

*DATA : fm_name TYPE rs38l_fnam.

*DATA : v_form   TYPE  tdsfname VALUE 'Z_SD_SSF_COF1',
*       v_fmname  TYPE  rs38l_fnam.
*
*
*SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
*PARAMETERS : p_vbeln   TYPE  vbrk-vbeln OBLIGATORY.
*SELECTION-SCREEN END OF BLOCK b1.



*  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
*    EXPORTING
*      formname           =  v_form  "'Z_SD_SSF_COF1'
*    IMPORTING
*      fm_name            = v_fmname  "fm_name
*    EXCEPTIONS
*      no_form            = 1
*      no_function_module = 2
*      OTHERS             = 3.
*  IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.
*
**  CALL FUNCTION  v_fmname "fm_name     "   '/1BCDWB/SF00000077'
**    EXPORTING
**      p_vbeln          = p_vbeln
**    EXCEPTIONS
**      formatting_error = 1
**      internal_error   = 2
**      send_error       = 3
**      user_canceled    = 4
**      OTHERS           = 5.
**
**  IF sy-subrc <> 0.
*** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
***         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
**  ENDIF.
*
*  CALL FUNCTION v_fmname  "'/1BCDWB/SF00000094'
*    EXPORTING
**     ARCHIVE_INDEX              =
**     ARCHIVE_INDEX_TAB          =
**     ARCHIVE_PARAMETERS         =
**     CONTROL_PARAMETERS         =
**     MAIL_APPL_OBJ              =
**     MAIL_RECIPIENT             =
**     MAIL_SENDER                =
**     OUTPUT_OPTIONS             =
**     USER_SETTINGS              = 'X'
*      p_vbeln                    = p_vbeln
**   IMPORTING
**     DOCUMENT_OUTPUT_INFO       =
**     JOB_OUTPUT_INFO            =
**     JOB_OUTPUT_OPTIONS         =
**   EXCEPTIONS
**     FORMATTING_ERROR           = 1
**     INTERNAL_ERROR             = 2
**     SEND_ERROR                 = 3
**     USER_CANCELED              = 4
**     OTHERS                     = 5
*            .
*  IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.



*********************************************added by 0n 18.01.2014

TABLES:vbrk,
       vbrp,
       vbkd,
       t001w,
       adrc,
       t005u,
       t005t,
       akkp,
       j_1imtchid,
       j_1ichidtx,
       zadvmuth,
       zadvmuth1,
       zadvmuth2,
       zvbak,
       stxh.

*----------------------------------------------------------------------*
*                       Constants                                      *
*----------------------------------------------------------------------*
*----------------------------------------------------------------------*
*                       Types                                          *
*----------------------------------------------------------------------*
TYPES: BEGIN OF ty_vbrk,
       vbeln TYPE vbrk-vbeln,
       fkdat TYPE vbrk-fkdat,
       netwr TYPE vbrk-netwr,
       lcnum TYPE vbrk-lcnum,
       END OF ty_vbrk,

       BEGIN OF ty_vbrp,
       vbeln TYPE vbrp-vbeln,
       posnr TYPE vbrp-posnr,
       fkimg TYPE vbrp-fkimg,
       vrkme TYPE vbrp-vrkme,
       VGBEL TYPE vbrp-VGBEL,
       aubel TYPE vbrp-aubel,
       aupos TYPE vbrp-aupos,
       matnr TYPE vbrp-matnr,
       werks TYPE vbrp-werks,
       END OF ty_vbrp,

       BEGIN OF ty_vbkd,
       vbeln TYPE vbkd-vbeln,
       posnr TYPE vbkd-posnr,
       bstkd TYPE vbkd-bstkd,
       END OF ty_vbkd,

       BEGIN OF ty_t001w,
       werks TYPE t001w-werks,
       adrnr TYPE t001w-adrnr,
       END OF ty_t001w,

       BEGIN OF ty_adrc,
       addrnumber TYPE adrc-addrnumber,
       name1      TYPE adrc-name1,
       city1      TYPE adrc-city1,
       city2      TYPE adrc-city2,
       str_suppl1 TYPE adrc-str_suppl1,
       country    TYPE adrc-country,
       region     TYPE  adrc-region,
       END OF ty_adrc,

       BEGIN OF ty_t005u,
       land1 TYPE t005u-land1,
       bland TYPE t005u-bland,
       bezei TYPE t005u-bezei,
       END OF ty_t005u,

       BEGIN OF ty_t005t,
       land1 TYPE t005t-land1,
       landx TYPE t005t-landx,
       END OF ty_t005t,

       BEGIN OF ty_akkp,
       lcnum TYPE akkp-lcnum,
       komme TYPE akkp-komme,
       aidat TYPE akkp-aidat,
       tsste TYPE akkp-tsste,
       END OF ty_akkp,

       BEGIN OF ty_j_1imtchid,
       matnr    TYPE j_1imtchid-matnr,
       werks    TYPE j_1imtchid-werks,
       j_1ichid TYPE j_1imtchid-j_1ichid,
       END OF ty_j_1imtchid,

       BEGIN OF ty_j_1ichidtx,
       j_1ichid TYPE j_1ichidtx-j_1ichid,
       j_1icht1 TYPE j_1ichidtx-j_1icht1,
       END OF ty_j_1ichidtx,

       BEGIN OF ty_zadvmuth,
       bukrs     TYPE zadvmuth-bukrs,
       vbeln      TYPE zadvmuth-vbeln,
       zsname     TYPE zadvmuth-zsname,
       zsort      TYPE zadvmuth-zsort,
       zstras     TYPE zadvmuth-zstras,
       zstreet3   TYPE zadvmuth-zstreet3,
       zspstl     TYPE zadvmuth-zspstl,
       zsregio    TYPE zadvmuth-zsregio,
       zsland1    TYPE zadvmuth-zsland1,
       zdest      TYPE zadvmuth-zdest,
       znname     TYPE zadvmuth-znname,
       zncity     TYPE zadvmuth-zncity,
       znstras    TYPE zadvmuth-znstras,
       znstreet3  TYPE zadvmuth-znstreet3,
       znhnst     TYPE zadvmuth-znhnst,
       znpcod     TYPE zadvmuth-znpcod,
       znregio    TYPE zadvmuth-znregio,
       znland1    TYPE zadvmuth-znland1,
       zload      TYPE zadvmuth-zload,
       zrvplace   TYPE zadvmuth-zrvplace,
       zvessel    TYPE zadvmuth-zvessel,
       zpcar      TYPE zadvmuth-zpcar,
       zsbno      TYPE zadvmuth-zsbno,
       zsbdat     TYPE zadvmuth-zsbdat,
       zpdis      TYPE zadvmuth-zpdis,
       NTGEW      TYPE zadvmuth-NTGEW,
       brgew      TYPE zadvmuth-brgew,
       zchnst     TYPE zadvmuth-zchnst,
       zblno1     TYPE zadvmuth-zblno1,
       zbldat1    TYPE zadvmuth-zbldat1,
       zcontno1   TYPE zadvmuth-zcontno1,
       zblno3     TYPE zadvmuth-zblno3,
       zcttst     TYPE zadvmuth-zcttst,
       palno      TYPE zadvmuth-palno,
       zidesc     TYPE zadvmuth-zidesc,
       zcbm       TYPE zadvmuth-zcbm,
       END OF ty_zadvmuth,

       BEGIN OF ty_zadvmuth1,
       vbeln      TYPE zadvmuth1-vbeln,
       conl1      TYPE zadvmuth1-conl1,
       conl2      TYPE zadvmuth1-conl2,
       conl3      TYPE zadvmuth1-conl3,
       conl4      TYPE zadvmuth1-conl4,
       portl1     TYPE zadvmuth1-portl1,
       portl2     TYPE zadvmuth1-portl2,
       portl3     TYPE zadvmuth1-portl3,
       portl4     TYPE zadvmuth1-portl4,
       zianame    TYPE zadvmuth1-zianame,
       ziaort     TYPE zadvmuth1-ziaort,
       ziastreet2 TYPE zadvmuth1-ziastreet2,
       ziastreet3 TYPE zadvmuth1-ziastreet3,
       ziastras   TYPE zadvmuth1-ziastras,
       ziapstl    TYPE zadvmuth1-ziapstl,
       ziaregio   TYPE zadvmuth1-ziaregio,
       zialand1   TYPE zadvmuth1-zialand1,
       modeoftr   TYPE zadvmuth1-modeoftr,
       END OF ty_zadvmuth1,

       BEGIN OF ty_zadvmuth2,
       vbeln TYPE zadvmuth2-vbeln,
       ship1 TYPE zadvmuth2-ship1,
       ship2 TYPE zadvmuth2-ship2,
       END OF ty_zadvmuth2,

       BEGIN OF ty_zvbak,
       vbeln    TYPE zvbak-vbeln,
       remarks1 TYPE zvbak-remarks1,
       END OF ty_zvbak,

       BEGIN OF ty_zadvitm,
       vbeln     TYPE zadvitm-vbeln,
       arktx     TYPE zadvitm-arktx,
       mpack     TYPE zadvitm-mpack,
       MRKNO     TYPE zadvitm-MRKNO,
       no_of_carts TYPE zadvitm-no_of_carts,
       END OF ty_zadvitm.

********************************************added on 23.01.2014
TYPES : BEGIN OF ty_zprofile,
        bukrs    TYPE zprofile-bukrs,
        butxt    TYPE zprofile-butxt,
        po_box   TYPE zprofile-po_box,
        ort01    TYPE zprofile-ort01,
        address2 TYPE zprofile-address2,
        city2    TYPE zprofile-city2,
        land1    TYPE zprofile-land1,
        END OF ty_zprofile,

        BEGIN OF t_likp,
        vbeln      TYPE likp-vbeln,
        ztrnam     TYPE likp-ztrnam,
        zdrum_type TYPE likp-zdrum_type,
        END OF t_likp.

********************************************end added

*----------------------------------------------------------------------*
*                       Internal tables                                *
*----------------------------------------------------------------------*
DATA : it_vbrk          TYPE TABLE OF ty_vbrk,
       it_vbrp          TYPE TABLE OF ty_vbrp,
       it_vbkd          TYPE TABLE OF ty_vbkd,
       it_t001w         TYPE TABLE OF ty_t001w,
       it_adrc          TYPE TABLE OF ty_adrc,
       it_t005u         TYPE TABLE OF ty_t005u,
       it_akkp          TYPE TABLE OF ty_akkp,
       it_state_cons    TYPE TABLE OF ty_t005u,
       it_state_n1      TYPE TABLE OF ty_t005u,
       it_state_n2      TYPE TABLE OF ty_t005u,
       it_t005t         TYPE TABLE OF ty_t005t,
       it_cntr_cons     TYPE TABLE OF ty_t005t,
       it_cntr_n1       TYPE TABLE OF ty_t005t,
       it_cntr_n2       TYPE TABLE OF ty_t005t,
       it_zadvmuth      TYPE TABLE OF ty_zadvmuth,
       it_zadvmuth1     TYPE TABLE OF ty_zadvmuth1,
       it_zadvmuth2     TYPE TABLE OF ty_zadvmuth2,
       it_zadvitm       TYPE TABLE OF ty_zadvitm,
       it_zvbak         TYPE TABLE OF ty_zvbak,
       it_j_1imtchid    TYPE TABLE OF ty_j_1imtchid,
       it_j_1ichidtx    TYPE TABLE OF ty_j_1ichidtx,
       it_item          TYPE TABLE OF zst_coo_item,
       it_item1         TYPE TABLE OF zst_coo_item,
       it_tline         TYPE TABLE OF tline WITH HEADER LINE,
       it_tline_1       TYPE TABLE OF tline,
       it_tline_2       TYPE TABLE OF tline,
       it_zprofile      TYPE TABLE OF ty_zprofile,
       i_likp     TYPE TABLE OF t_likp.


DATA  : v1 TYPE string,
        v2 TYPE string,
        v3 TYPE string,
        v4 TYPE string,
        v5 TYPE string,
        v6 TYPE string,
        v TYPE string.
*----------------------------------------------------------------------*
*                       work area                                      *
*----------------------------------------------------------------------*
DATA : wa_vbrk        TYPE  ty_vbrk,
       wa_vbrp        TYPE  ty_vbrp,
       wa_vbkd        TYPE  ty_vbkd,
       wa_t001w       TYPE  ty_t001w,
       wa_adrc        TYPE  ty_adrc,
       wa_t005u       TYPE  ty_t005u,
       wa_akkp        TYPE  ty_akkp,
       wa_state_cons  TYPE  ty_t005u,
       wa_state_n1    TYPE  ty_t005u,
       wa_state_n2    TYPE  ty_t005u,
       wa_t005t       TYPE  ty_t005t,
       wa_cntr_cons   TYPE  ty_t005t,
       wa_cntr_n1     TYPE  ty_t005t,
       wa_cntr_n2     TYPE  ty_t005t,
       wa_zadvmuth    TYPE  ty_zadvmuth,
       wa_zadvmuth1   TYPE  ty_zadvmuth1,
       wa_zadvmuth2   TYPE  ty_zadvmuth2,
       wa_zvbak       TYPE  ty_zvbak,
       wa_j_1imtchid  TYPE  ty_j_1imtchid,
       wa_j_1ichidtx  TYPE  ty_j_1ichidtx,
       wa_header      TYPE  zst_coo_header,
       wa_item        TYPE  zst_coo_item,
       wa_item1       TYPE  zst_coo_item,
       wa_tline       TYPE  tline,
       wa_tline_1     TYPE  tline,
       wa_tline_2     TYPE  tline,
       wa_zadvitm     TYPE  ty_zadvitm,
       wa_zprofile    TYPE  ty_zprofile,
       w_likp     TYPE t_likp.
*----------------------------------------------------------------------*
*                       work variables                                 *
*----------------------------------------------------------------------*
DATA :fm_name  TYPE rs38l_fnam,
      flag,
      v_tdname TYPE stxh-tdname,
      wa_stxh  TYPE stxh,
      v_lcnum  TYPE vbrk-lcnum.
*----------------------------------------------------------------------*
*                       Field Symbols                                  *
*----------------------------------------------------------------------*
*----------------------------------------------------------------------*
*                       Selection Screen                               *
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME.
PARAMETERS: p_vbeln TYPE vbrk-vbeln,
            p_date  TYPE sy-datum OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b1.
*----------------------------------------------------------------------*
*                       INITIALIZATION                                 *
*----------------------------------------------------------------------*
INITIALIZATION.
*----------------------------------------------------------------------*
*                      Start of Selection                              *
*----------------------------------------------------------------------*
START-OF-SELECTION.
  PERFORM get_data.
  PERFORM process_data.

END-OF-SELECTION.

  PERFORM display_data.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM  get_data .
  SELECT vbeln
         fkdat
         netwr
         lcnum
  FROM vbrk
  INTO TABLE it_vbrk
  WHERE vbeln = p_vbeln.

  SELECT vbeln
         posnr
         fkimg
         vrkme
         vgbel
         aubel
         aupos
         matnr
         werks
  FROM vbrp
  INTO TABLE it_vbrp
  WHERE vbeln = p_vbeln.

  IF it_vbrp IS NOT INITIAL.
    SELECT vbeln
           posnr
           bstkd
    FROM vbkd
    INTO TABLE it_vbkd
    FOR ALL ENTRIES IN it_vbrp
    WHERE vbeln = it_vbrp-aubel.

    SELECT werks
           adrnr
    FROM t001w
    INTO TABLE it_t001w
    FOR ALL ENTRIES IN it_vbrp
    WHERE werks = it_vbrp-werks.

    IF it_t001w IS NOT INITIAL.
      SELECT addrnumber
             name1
             city1
             city2
             str_suppl1
             country
             region
      FROM adrc
      INTO TABLE it_adrc
      FOR ALL ENTRIES IN it_t001w
      WHERE addrnumber = it_t001w-adrnr.

      IF it_adrc IS NOT INITIAL.
        SELECT land1
               bland
               bezei
        FROM t005u
        INTO TABLE it_t005u
        FOR ALL ENTRIES IN it_adrc
        WHERE land1 = it_adrc-country
        AND bland = it_adrc-region
        AND spras = sy-langu.

        SELECT land1
               landx
          FROM t005t
          INTO TABLE it_t005t
          FOR ALL ENTRIES IN it_adrc
          WHERE land1 = it_adrc-country
          AND spras = sy-langu.
      ENDIF.

    ENDIF.

    SELECT bukrs
           vbeln
           zsname
           zsort
           zstras
           zstreet3
           zspstl
           zsregio
           zsland1
           zdest
           znname
           zncity
           znstras
           znstreet3
           znhnst
           znpcod
           znregio
           znland1
           zload
           zrvplace
           zvessel
           zpcar
           zsbno
           zsbdat
           zpdis
           NTGEW
           brgew
           zchnst
           zblno1
           zbldat1
           zcontno1
           zblno3
           zcttst
           palno
           zidesc
           zcbm
   FROM zadvmuth
   INTO TABLE it_zadvmuth
   FOR ALL ENTRIES IN it_vbrp
   WHERE vbeln = it_vbrp-vbeln.

    IF it_zadvmuth IS NOT INITIAL.
      SELECT land1
             landx
      FROM t005t
      INTO TABLE it_cntr_cons
      FOR ALL ENTRIES IN it_zadvmuth
      WHERE land1 = it_zadvmuth-zsland1
      AND spras = sy-langu.

      SELECT land1
             bland
             bezei
      FROM t005u
      INTO TABLE it_state_cons
      FOR ALL ENTRIES IN it_zadvmuth
      WHERE land1 = it_zadvmuth-zsland1
      AND bland = it_zadvmuth-zsregio
      AND spras = sy-langu.

      SELECT land1
             landx
      FROM t005t
      INTO TABLE it_cntr_n1
      FOR ALL ENTRIES IN it_zadvmuth
      WHERE land1 = it_zadvmuth-znland1
      AND spras = sy-langu.

      SELECT land1
             bland
             bezei
      FROM t005u
      INTO TABLE it_state_n1
      FOR ALL ENTRIES IN it_zadvmuth
      WHERE land1 = it_zadvmuth-znland1
      AND bland = it_zadvmuth-znregio
      AND spras = sy-langu.
    ENDIF.

    SELECT vbeln
           conl1
           conl2
           conl3
           conl4
           portl1
           portl2
           portl3
           portl4
           zianame
           ziaort
           ziastreet2
           ziastreet3
           ziastras
           ziapstl
           ziaregio
           zialand1
           modeoftr
    FROM zadvmuth1
    INTO TABLE it_zadvmuth1
    FOR ALL ENTRIES IN it_vbrp
    WHERE vbeln = it_vbrp-vbeln.

    IF it_zadvmuth1 IS NOT INITIAL.
      SELECT land1
             landx
      FROM t005t
      INTO TABLE it_cntr_n2
      FOR ALL ENTRIES IN it_zadvmuth1
      WHERE land1 = it_zadvmuth1-zialand1
      AND spras = sy-langu.

      SELECT land1
             bland
             bezei
      FROM t005u
      INTO TABLE it_state_n2
      FOR ALL ENTRIES IN it_zadvmuth1
      WHERE land1 = it_zadvmuth1-zialand1
      AND bland = it_zadvmuth1-ziaregio
      AND spras = sy-langu.
    ENDIF.

    SELECT vbeln
           ship1
           ship2
    FROM zadvmuth2
    INTO TABLE it_zadvmuth2
    FOR ALL ENTRIES IN it_vbrp
    WHERE vbeln = it_vbrp-vbeln.


    SELECT  vbeln
            arktx
            mpack
            MRKNO
          no_of_carts
          FROM zadvitm
          INTO TABLE it_zadvitm
          FOR ALL ENTRIES IN it_zadvmuth
          WHERE vbeln = it_zadvmuth-vbeln.

    SELECT vbeln
           remarks1
    FROM zvbak
    INTO TABLE it_zvbak
    FOR ALL ENTRIES IN it_vbrp
    WHERE vbeln = it_vbrp-vbeln.

    SELECT matnr
           werks
           j_1ichid
    FROM j_1imtchid
    INTO TABLE it_j_1imtchid
    FOR ALL ENTRIES IN it_vbrp
    WHERE matnr = it_vbrp-matnr
    AND werks = it_vbrp-werks.

    IF it_j_1imtchid IS NOT INITIAL.
      SELECT j_1ichid
             j_1icht1
      FROM j_1ichidtx
      INTO TABLE it_j_1ichidtx
      FOR ALL ENTRIES IN it_j_1imtchid
      WHERE j_1ichid = it_j_1imtchid-j_1ichid.
    ENDIF.
  ENDIF.

  IF it_vbrk IS NOT INITIAL.
    SELECT lcnum
           komme
           aidat
           tsste
    FROM akkp
    INTO TABLE it_akkp
    FOR ALL ENTRIES IN it_vbrk
    WHERE lcnum = it_vbrk-lcnum.
  ENDIF.

********************************added on 23.01.2014
  IF it_zadvmuth IS NOT INITIAL.
    SELECT bukrs
           butxt
           po_box
           ort01
           address2
           city2
           land1
           FROM zprofile
           INTO TABLE it_zprofile
           FOR ALL ENTRIES IN it_zadvmuth
           WHERE bukrs = it_zadvmuth-bukrs.


  ENDIF.

  SELECT vbeln
         ztrnam
         zdrum_type
         FROM likp
         INTO TABLE i_likp
         FOR ALL ENTRIES IN it_vbrp
         WHERE vbeln = it_vbrp-vgbel.

***********************************end added

ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM process_data .
  LOOP AT it_vbrp INTO wa_vbrp.
    IF flag IS INITIAL.
      READ TABLE it_vbrk INTO wa_vbrk WITH KEY vbeln = p_vbeln.
      IF sy-subrc IS INITIAL.
        wa_header-vbeln = wa_vbrk-vbeln.
        wa_header-fkdat = wa_vbrk-fkdat.
        wa_header-netwr = wa_vbrk-netwr.
        v_lcnum = wa_vbrk-lcnum.
      ENDIF.


      READ TABLE i_likp INTO w_likp WITH KEY vbeln = wa_vbrp-vgbel.
      IF sy-subrc IS INITIAL.
        MOVE : w_likp-ztrnam     TO wa_item-ztrnam,

               w_likp-zdrum_type TO wa_item-zdrum_type.

       endif.
*****************************************************for header text
        SELECT SINGLE *
        FROM stxh
        INTO wa_stxh
        WHERE tdname = wa_vbrk-vbeln
        AND   tdid    = '0006'
        AND   tdspras = 'E'
        AND   tdobject = 'VBBK'.

        CLEAR : it_tline.

        IF wa_stxh IS NOT INITIAL.
          CALL FUNCTION 'READ_TEXT'
           EXPORTING
*         CLIENT                        = SY-MANDT
            id                            = '0006'
            language                      = 'E'
            name                          = wa_stxh-tdname
            object                        = 'VBBK'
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

        LOOP AT it_tline .  ""INTO wa_tline.
          IF sy-tabix = 1.
            v1 = it_tline-tdline.
          ELSEIF sy-tabix = 2.
            v2 = it_tline-tdline.
          ELSEIF sy-tabix = 3.
            v3 = it_tline-tdline.
          ELSEIF sy-tabix = 4.
            v4 = it_tline-tdline.
          ELSEIF sy-tabix = 5.
            v5 = it_tline-tdline.
          ELSEIF sy-tabix = 6.
            v6 = it_tline-tdline.
          ENDIF.

        ENDLOOP.

        CONCATENATE v1 v2 v3 v4 v5 v6 INTO v.
        wa_header-tdline = v.

        CLEAR : v1,v2,v3,v4,v5,v6,v.
******************************************************End added





*        READ TABLE it_akkp INTO wa_akkp with key lcnum = wa_vbrk-lcnum.
*        IF sy-subrc is INITIAL.
*          CALL FUNCTION 'CACS_TIMESTAMP_GET_DATE'
*            EXPORTING
*              i_timestamp       = wa_akkp-aidat
*           IMPORTING
*             E_DATE            = wa_header-aidat
**             E_TIME            =
*                    .
*
*          CALL FUNCTION 'CACS_TIMESTAMP_GET_DATE'
*            EXPORTING
*              i_timestamp       = wa_akkp-tsste
*           IMPORTING
*             E_DATE            = wa_header-tsste
**             E_TIME            =
*                    .
*
*
*          wa_header-komme = wa_akkp-komme.
*        ENDIF.
*      ENDIF.

*      SELECT SINGLE *
*      FROM stxh
*      INTO wa_stxh
*      WHERE TDNAME = wa_vbrk-lcnum
*      AND   TDID    = '0001'
*      AND   TDSPRAS = 'E'
*      AND   TDOBJECT = 'AKKP'.
*CLEAR : it_tline_1.
*      IF wa_stxh is NOT INITIAL.
*
*        CALL FUNCTION 'READ_TEXT'
*         EXPORTING
**         CLIENT                        = SY-MANDT
*          id                            = '0001'
*          language                      = 'E'
*          NAME                          = wa_stxh-tdname
*          OBJECT                        = 'AKKP'
**         ARCHIVE_HANDLE                = 0
**         LOCAL_CAT                     = ' '
**         IMPORTING
**         HEADER                        =
**         OLD_LINE_COUNTER              =
*         TABLES
*          lines                         = it_tline_1
**        EXCEPTIONS
**         ID                            = 1
**         LANGUAGE                      = 2
**         NAME                          = 3
**         NOT_FOUND                     = 4
**         OBJECT                        = 5
**         REFERENCE_CHECK               = 6
**         WRONG_ACCESS_TO_ARCHIVE       = 7
**         OTHERS                        = 8
*              .
*         IF sy-subrc <> 0.
**               Implement suitable error handling here
*         ENDIF.
*      ENDIF.
*      CLEAR wa_stxh.
*
*      SELECT SINGLE *
*      FROM stxh
*      INTO wa_stxh
*      WHERE TDNAME = wa_vbrk-lcnum
*      AND   TDID    = '0002'
*      AND   TDSPRAS = 'E'
*      AND   TDOBJECT = 'AKKP'.
*CLEAR : it_tline_2.
*      IF wa_stxh is NOT INITIAL.
*       CALL FUNCTION 'READ_TEXT'
*        EXPORTING
**         CLIENT                        = SY-MANDT
*          id                            = '0002'
*          language                      = 'E'
*          NAME                          = wa_stxh-tdname
*          OBJECT                        = 'AKKP'
**         ARCHIVE_HANDLE                = 0
**         LOCAL_CAT                     = ' '
**        IMPORTING
**         HEADER                        =
**         OLD_LINE_COUNTER              =
*         TABLES
*          lines                         = it_tline_2
**        EXCEPTIONS
**         ID                            = 1
**         LANGUAGE                      = 2
**         NAME                          = 3
**         NOT_FOUND                     = 4
**         OBJECT                        = 5
**         REFERENCE_CHECK               = 6
**         WRONG_ACCESS_TO_ARCHIVE       = 7
**         OTHERS                        = 8
*             .
*        IF sy-subrc <> 0.
**         Implement suitable error handling here
*        ENDIF.
*
*      ENDIF.

        READ TABLE it_t001w INTO wa_t001w WITH KEY werks = wa_vbrp-werks.
        IF sy-subrc IS INITIAL.
          READ TABLE it_adrc INTO wa_adrc WITH KEY
                                              addrnumber = wa_t001w-adrnr.
          IF sy-subrc IS INITIAL.
            wa_header-name1       = wa_adrc-name1.
            wa_header-city1       = wa_adrc-city1.
            wa_header-city2       = wa_adrc-city2.
            wa_header-str_suppl1  = wa_adrc-str_suppl1.

            READ TABLE it_t005u INTO wa_t005u WITH KEY
                          land1 = wa_adrc-country  bland = wa_adrc-region.
            IF sy-subrc IS INITIAL.
              wa_header-bezei = wa_t005u-bezei.
            ENDIF.

            READ TABLE it_t005t INTO wa_t005t WITH KEY
                                                  land1 = wa_adrc-country.
            IF sy-subrc IS INITIAL.
              wa_header-landx = wa_t005t-landx.
            ENDIF.
          ENDIF.
        ENDIF.

        READ TABLE it_zadvmuth INTO wa_zadvmuth WITH KEY
                                                    vbeln = wa_vbrp-vbeln.
        IF sy-subrc IS INITIAL.
          wa_header-vbeln     = wa_zadvmuth-vbeln      .
          wa_header-zdest     = wa_zadvmuth-zdest      .
          wa_header-zsname    = wa_zadvmuth-zsname     .
          wa_header-zsort     = wa_zadvmuth-zsort      .
          wa_header-zstras    = wa_zadvmuth-zstras     .
          wa_header-zstreet3  = wa_zadvmuth-zstreet3   .
          wa_header-zspstl    = wa_zadvmuth-zspstl     .
          wa_header-znname    = wa_zadvmuth-znname     .
          wa_header-znstras   = wa_zadvmuth-znstras    .
          wa_header-znstreet3 = wa_zadvmuth-znstreet3  .
          wa_header-znhnst    = wa_zadvmuth-znhnst     .
          wa_header-zncity    = wa_zadvmuth-zncity     .
          wa_header-znpcod    = wa_zadvmuth-znpcod     .
          wa_header-zload     = wa_zadvmuth-zload      .
          wa_header-zrvplace  = wa_zadvmuth-zrvplace   .
          wa_header-zvessel   = wa_zadvmuth-zvessel    .
          wa_header-zpcar     = wa_zadvmuth-zpcar      .
          wa_header-zsbno     = wa_zadvmuth-zsbno      .
          wa_header-zsbdat    = wa_zadvmuth-zsbdat     .
          wa_header-zpdis     = wa_zadvmuth-zpdis      .
          wa_header-brgew     = wa_zadvmuth-brgew      .
          wa_item-brgew     = wa_zadvmuth-brgew      .
          wa_header-NTGEW    = wa_zadvmuth-NTGEW     .
          wa_header-zchnst    = wa_zadvmuth-zchnst     .
          wa_header-zcontno1  = wa_zadvmuth-zcontno1   .
          wa_header-zblno3    = wa_zadvmuth-zblno3     .
          wa_header-zblno1    = wa_zadvmuth-zblno1     .
          wa_header-zbldat1   = wa_zadvmuth-zbldat1    .
          wa_header-zcttst    = wa_zadvmuth-zcttst     .
          wa_header-palno     = wa_zadvmuth-palno      .
          wa_header-zcbm      = wa_zadvmuth-zcbm       .
          wa_header-zidesc    = wa_zadvmuth-zidesc       .
          wa_header-zsregio   = wa_zadvmuth-zsregio.

          wa_header-zsland1   = wa_zadvmuth-zsland1.

          READ TABLE it_cntr_cons INTO wa_cntr_cons WITH KEY
                                              land1 = wa_zadvmuth-zsland1.
          IF sy-subrc IS INITIAL.
            wa_header-zslandx = wa_cntr_cons-landx.
          ENDIF.

          READ TABLE it_zadvitm INTO wa_zadvitm WITH KEY vbeln = wa_zadvmuth-vbeln.
          IF sy-subrc IS INITIAL.
            wa_header-mpack  =   wa_zadvitm-mpack.
            wa_header-arktx  =   wa_zadvitm-arktx.
            wa_header-MRKNO  =   wa_zadvitm-MRKNO.
            wa_header-no_of_carts = wa_zadvitm-no_of_carts.
          ENDIF.

          READ TABLE it_cntr_n1 INTO wa_cntr_n1 WITH KEY
                                              land1 = wa_zadvmuth-znland1.
          IF sy-subrc IS INITIAL.
            wa_header-znlandx = wa_cntr_n1-landx.
          ENDIF.

          READ TABLE it_state_cons INTO wa_state_cons WITH KEY
            land1 = wa_zadvmuth-zsland1  bland = wa_zadvmuth-zsregio.
          IF sy-subrc IS INITIAL.
            wa_header-zsstate = wa_state_cons-bezei.
          ENDIF.

          READ TABLE it_state_n1 INTO wa_state_n1 WITH KEY
                  land1 = wa_zadvmuth-znland1 bland = wa_zadvmuth-znregio.
          IF sy-subrc IS INITIAL.
            wa_header-znstate = wa_state_n1-bezei.
          ENDIF.
        ENDIF.

*BREAK pmg-bp.
*******************added on 23.01.2014
        READ TABLE it_zprofile INTO wa_zprofile WITH KEY bukrs = wa_zadvmuth-bukrs.
        IF sy-subrc IS INITIAL.
          MOVE : wa_zprofile-bukrs    TO wa_header-bukrs,
                 wa_zprofile-butxt    TO wa_header-butxt,
                 wa_zprofile-po_box   TO wa_header-po_box,
                 wa_zprofile-ort01    TO wa_header-ort01,
                 wa_zprofile-address2 TO wa_header-address2,
                 wa_zprofile-city2    TO wa_header-city2,
                 wa_zprofile-land1    TO wa_header-land1.
        ENDIF.
***********************

        READ TABLE it_zadvmuth1 INTO wa_zadvmuth1 WITH KEY
                                                    vbeln = wa_vbrp-vbeln.

        IF sy-subrc IS INITIAL.
          wa_header-zianame    = wa_zadvmuth1-zianame    .
          wa_header-ziaort     = wa_zadvmuth1-ziaort     .
          wa_header-ziastreet2 = wa_zadvmuth1-ziastreet2 .
          wa_header-ziastreet3 = wa_zadvmuth1-ziastreet3 .
          wa_header-ziastras   = wa_zadvmuth1-ziastras   .
          wa_header-ziapstl    = wa_zadvmuth1-ziapstl    .
          wa_header-conl1      = wa_zadvmuth1-conl1     .
          wa_header-conl2      = wa_zadvmuth1-conl2     .
          wa_header-conl3      = wa_zadvmuth1-conl3     .
          wa_header-conl4      = wa_zadvmuth1-conl4     .
          wa_header-portl1     = wa_zadvmuth1-portl1     .
          wa_header-portl2     = wa_zadvmuth1-portl2     .
          wa_header-portl3     = wa_zadvmuth1-portl3     .
          wa_header-portl4     = wa_zadvmuth1-portl4     .
          wa_header-modeoftr     = wa_zadvmuth1-modeoftr  .

          READ TABLE it_cntr_n2 INTO wa_cntr_n2 WITH KEY
                                            land1 = wa_zadvmuth1-zialand1.
          IF sy-subrc IS INITIAL.
            wa_header-zialandx = wa_cntr_n2-landx.
          ENDIF.

          READ TABLE it_state_n2 INTO wa_state_n2 WITH KEY
              land1 = wa_zadvmuth1-zialand1 bland = wa_zadvmuth1-ziaregio.
          IF sy-subrc IS INITIAL.
            wa_header-ziastate = wa_state_n2-bezei.
          ENDIF.
        ENDIF.

        READ TABLE it_zadvmuth2 INTO wa_zadvmuth2 WITH KEY
                                                          vbeln = p_vbeln.
        IF sy-subrc IS INITIAL.
          wa_header-ship1 = wa_zadvmuth2-ship1.
          wa_header-ship2 = wa_zadvmuth2-ship2.
        ENDIF.

        READ TABLE it_zvbak INTO wa_zvbak WITH KEY vbeln = wa_vbrp-vbeln.
        IF sy-subrc IS INITIAL.
          wa_header-remarks1 = wa_zvbak-remarks1.
        ENDIF.

        READ TABLE it_j_1imtchid INTO wa_j_1imtchid WITH KEY
                              matnr = wa_vbrp-matnr werks = wa_vbrp-werks.
        IF sy-subrc IS INITIAL.
          wa_header-j_1ichid = wa_j_1imtchid-j_1ichid.
          READ TABLE it_j_1ichidtx INTO wa_j_1ichidtx WITH KEY
                                        j_1ichid = wa_j_1imtchid-j_1ichid.
          IF sy-subrc IS INITIAL.
            wa_header-j_1icht1 = wa_j_1ichidtx-j_1icht1.
          ENDIF.
        ENDIF.

        LOOP AT it_tline_1 INTO wa_tline_1.
          CONCATENATE wa_header-tdline_1 wa_tline_1-tdline INTO
                                                       wa_header-tdline_1.
        ENDLOOP.

        LOOP AT it_tline_2 INTO wa_tline_2.
          CONCATENATE wa_header-tdline_2 wa_tline_2-tdline INTO
                                                       wa_header-tdline_2.
        ENDLOOP.

        CLEAR: wa_vbrk,
               wa_vbkd,
               wa_t001w,
               wa_adrc,
               wa_t005u,
               wa_t005t,
               wa_zadvmuth,
               wa_cntr_cons,
               wa_state_cons,
               wa_cntr_n1,
               wa_state_n1,
               wa_zadvmuth1,
               wa_cntr_n2,
               wa_state_n2,
               wa_zadvmuth2,
               wa_zvbak,
               wa_j_1imtchid,
               wa_j_1ichidtx,
               wa_tline_1,
               wa_tline_2.

        CLEAR: it_vbrk,
               it_t001w,
               it_adrc,
               it_t005u,
               it_t005t,
               it_zadvmuth,
               it_cntr_cons,
               it_state_cons,
               it_cntr_n1,
               it_state_n1,
               it_zadvmuth1,
               it_cntr_n2,
               it_state_n2,
               it_zadvmuth2,
               it_zvbak,
               it_j_1imtchid,
               it_j_1ichidtx,
               it_tline_1,
               it_tline_2.

        flag = 'X'.
      ENDIF.

      READ TABLE it_vbkd INTO wa_vbkd WITH KEY vbeln = wa_vbrp-aubel
                                                    posnr = wa_vbrp-aupos.
      IF sy-subrc IS INITIAL.
        wa_item-bstkd = wa_vbkd-bstkd.
      ELSE.
        READ TABLE it_vbkd INTO wa_vbkd WITH KEY vbeln = wa_vbrp-aubel.
        IF sy-subrc = 0.
          wa_item-bstkd = wa_vbkd-bstkd.
        ENDIF.
      ENDIF.
      wa_item-fkimg = wa_vbrp-fkimg.
      wa_HEADER-fkimg = wa_vbrp-fkimg.
      wa_item-vrkme = wa_vbrp-vrkme.

      CONCATENATE wa_vbrp-vbeln wa_vbrp-posnr INTO v_tdname.

      CLEAR wa_stxh.

      SELECT SINGLE *
      FROM stxh
      INTO  wa_stxh
      WHERE  tdname = v_tdname
      AND   tdid    = '0001'
      AND   tdspras = 'E'
      AND   tdobject = 'VBBP'.
      CLEAR : it_tline.
      IF wa_stxh IS NOT INITIAL.
        CALL FUNCTION 'READ_TEXT'
         EXPORTING
*       CLIENT                        = SY-MANDT
           id                            = '0001'
           language                      = 'E'
           name                          = v_tdname
           object                        = 'VBBP'
*       ARCHIVE_HANDLE                = 0
*       LOCAL_CAT                     = ' '
*      IMPORTING
*       HEADER                        =
*       OLD_LINE_COUNTER              =
          TABLES
           lines                         = it_tline
*      EXCEPTIONS
*       ID                            = 1
*       LANGUAGE                      = 2
*       NAME                          = 3
*       NOT_FOUND                     = 4
*       OBJECT                        = 5
*       REFERENCE_CHECK               = 6
*       WRONG_ACCESS_TO_ARCHIVE       = 7
*       OTHERS                        = 8
                .
        IF sy-subrc <> 0.
*       Implement suitable error handling here
        ENDIF.
      ENDIF.
      CLEAR wa_item-tdline.
      LOOP AT it_tline INTO wa_tline.

        CONCATENATE wa_item-tdline wa_tline-tdline INTO wa_item-tdline.
*      move wa_tline-tdline to wa_item-tdline..

      ENDLOOP.
      wa_item-aubel = wa_vbrp-aubel.
      wa_item-aupos = wa_vbrp-aupos.

      APPEND wa_item TO it_item.
      CLEAR:wa_vbrp,
            wa_vbkd,
            wa_tline.

    ENDLOOP.

    DATA: v2 TYPE vbrp-fkimg,
          flag(1) TYPE c.
    SORT it_item BY aubel aupos.
    LOOP AT it_item INTO wa_item.
      AT NEW aupos.
        v2 = wa_item-fkimg.
        CLEAR : wa_item-fkimg.
      ENDAT.

      v2 = v2 + wa_item-fkimg.

      AT END OF aupos.
        flag = 'X'.
      ENDAT.
      IF flag = 'X'.
        wa_item-fkimg = v2.
        MOVE-CORRESPONDING wa_item TO wa_item1.
        APPEND wa_item1 TO it_item1.
        CLEAR : wa_item1,v2,flag.
      ENDIF.
    ENDLOOP.
    REFRESH : it_item.
    it_item[] = it_item1[].
  ENDFORM.                    " PROCESS_DATA
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_data .
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname                 = 'Z_SD_SSF_COF1'
*     VARIANT                  = ' '
*     DIRECT_CALL              = ' '
   IMPORTING
     fm_name                  = fm_name
*   EXCEPTIONS
*     NO_FORM                  = 1
*     NO_FUNCTION_MODULE       = 2
*     OTHERS                   = 3
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  CALL FUNCTION fm_name
    EXPORTING
      wa_header = wa_header
      v_lcnum   = v_lcnum
      p_date    = p_date
    TABLES
*     it_header = it_header
      it_item   = it_item.
ENDFORM.                    " DISPLAY_DATA

*********************************************end added
