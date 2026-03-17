*&---------------------------------------------------------------------*
*& Report  Z_EMS_GSP
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_ems_gsp.

*DATA : fm_name TYPE rs38l_fnam.
*
*SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
*PARAMETERS : p_vbeln   TYPE  vbrk-vbeln OBLIGATORY.
*SELECTION-SCREEN END OF BLOCK b1.
*
*START-OF-SELECTION.
*
*  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
*    EXPORTING
*      formname           = 'Z_SD_SSF_GSP2'
*    IMPORTING
*      fm_name            = fm_name
*    EXCEPTIONS
*      no_form            = 1
*      no_function_module = 2
*      OTHERS             = 3.
*  IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.
*
*  CALL FUNCTION  fm_name     "   '/1BCDWB/SF00000077'
*    EXPORTING
*      p_vbeln          = p_vbeln
*    EXCEPTIONS
*      formatting_error = 1
*      internal_error   = 2
*      send_error       = 3
*      user_canceled    = 4
*      OTHERS           = 5.
*
*  IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

****************************************************added on 18.01.2014

TABLES: vbrk,
        vbrp,
        adrc,
        t001w,
        t005u,
        j_1imocust,
        j_1imtchid,
        j_1ichidtx,
        zadvmuth,
        zadvmuth1,
        zadvmuth2.
*----------------------------------------------------------------------*
*                       Types                                          *
*----------------------------------------------------------------------*
TYPES: BEGIN OF ty_vbrk,
       vbeln TYPE vbrk-vbeln, "2
       knumv TYPE vbrk-knumv, "10
       fkdat TYPE vbrk-fkdat, "12
       inco1 TYPE vbrk-inco1, "20
       inco2 TYPE vbrk-inco2, "21
       lcnum TYPE vbrk-lcnum,
       END OF ty_vbrk,

       BEGIN OF ty_vbrp,
       vbeln TYPE vbrp-vbeln, "2
       posnr TYPE vbrp-posnr, "3
       vgbel TYPE vbrp-vgbel,
       matnr TYPE vbrp-matnr, "31
       werks TYPE vbrp-werks, "43
       END OF ty_vbrp,

       BEGIN OF ty_konv,
       knumv TYPE konv-knumv,
       kposn TYPE konv-kposn,
       kschl TYPE konv-kschl,
       kwert TYPE konv-kwert,
       kbetr TYPE konv-kbetr,
       END OF ty_konv,

       BEGIN OF ty_t001w,
       werks TYPE t001w-werks,
       kunnr TYPE t001w-kunnr,
       adrnr TYPE t001w-adrnr,
       END OF ty_t001w,

       BEGIN OF ty_adrc,
       addrnumber TYPE adrc-addrnumber, "2
       name1      TYPE adrc-name1,      "7
       city1      TYPE adrc-city1,      "13
       city2      TYPE adrc-city2,      "14
       str_suppl1 TYPE adrc-str_suppl1, "43
       country    TYPE adrc-country,    "50
       region     TYPE adrc-region,     "52
       END OF ty_adrc,

       BEGIN OF ty_t005u,
       land1   TYPE t005u-land1,
       bland   TYPE t005u-bland,
       bezei   TYPE t005u-bezei,
       END OF ty_t005u,

       BEGIN OF ty_t005t,
       land1  TYPE t005t-land1,
       landx  TYPE t005t-landx,
       END OF ty_t005t,

       BEGIN OF ty_j_1imocust,
       kunnr       TYPE j_1imocust-kunnr,
       j_1ilstno   TYPE j_1imocust-j_1ilstno,
       END OF ty_j_1imocust,

       BEGIN OF ty_j_1imtchid,
       matnr      TYPE j_1imtchid-matnr,
       werks      TYPE j_1imtchid-werks,
       j_1ichid   TYPE j_1imtchid-j_1ichid,
       END OF ty_j_1imtchid,

       BEGIN OF ty_j_1ichidtx,
       j_1ichid TYPE j_1ichidtx-j_1ichid,
       j_1icht1 TYPE j_1ichidtx-j_1icht1,
       END OF ty_j_1ichidtx,

       BEGIN OF ty_zadvitm,
       vbeln       TYPE zadvitm-vbeln,
       arktx       TYPE zadvitm-arktx,
       mpack     TYPE zadvitm-mpack,
       MRKNO     TYPE ZADVITM-MRKNO,
       no_of_carts TYPE zadvitm-no_of_carts,
       END OF ty_zadvitm,

       BEGIN OF ty_zvbak,
       vbeln    TYPE zvbak-vbeln,
       remarks1 TYPE zvbak-remarks1,
       remarks2 TYPE zvbak-remarks2,
       remarks3 TYPE zvbak-remarks3,
       remarks4 TYPE zvbak-remarks4,
       END OF ty_zvbak,


       BEGIN OF ty_zadvmuth,
       vbeln     TYPE zadvmuth-vbeln,
       zsname    TYPE zadvmuth-zsname,
       zstras    TYPE zadvmuth-zstras,
       zstreet3  TYPE zadvmuth-zstreet3,
       zchnst    TYPE zadvmuth-zchnst,
       zsort     TYPE zadvmuth-zsort,
       zpcar     TYPE zadvmuth-zpcar,
       zsland1   TYPE zadvmuth-zsland1,
       zload     TYPE zadvmuth-zload,
       ntgew     TYPE zadvmuth-ntgew,
       brgew     TYPE zadvmuth-brgew,
       zpacks    TYPE zadvmuth-zpacks,
       zidesc    TYPE zadvmuth-zidesc,
       zcbm      TYPE zadvmuth-zcbm,
       palno     TYPE zadvmuth-palno,
       zsregio   TYPE zadvmuth-zsregio,
       zairno    TYPE zadvmuth-zairno,
       END OF ty_zadvmuth,

       BEGIN OF ty_zadvmuth1,
       vbeln     TYPE zadvmuth1-vbeln,
       portl1    TYPE zadvmuth1-portl1,
       portl2    TYPE zadvmuth1-portl2,
       portl3    TYPE zadvmuth1-portl3,
       portl4    TYPE zadvmuth1-portl4,
       modeoftr  TYPE zadvmuth1-modeoftr,
       zairno1   TYPE zadvmuth1-zairno1,
       zairdat1  TYPE zadvmuth1-zairdat1,
       END OF ty_zadvmuth1,

       BEGIN OF ty_zadvmuth2,
       vbeln TYPE zadvmuth2-vbeln,
       ship1 TYPE zadvmuth2-ship1,
       ship2 TYPE zadvmuth2-ship2,
       END OF ty_zadvmuth2,

        BEGIN OF t_likp,
        vbeln      TYPE likp-vbeln,
        ztrnam     TYPE likp-ztrnam,
        zdrum_type TYPE likp-zdrum_type,
        END OF t_likp.



*----------------------------------------------------------------------*
*                       Internal tables                                *
*----------------------------------------------------------------------*
DATA : it_vbrk       TYPE TABLE OF ty_vbrk,
       it_vbrp       TYPE TABLE OF ty_vbrp,
       it_konv       TYPE TABLE OF ty_konv,
       it_t001w      TYPE TABLE OF ty_t001w,
       it_adrc       TYPE TABLE OF ty_adrc,
       it_t005u      TYPE TABLE OF ty_t005u,
       it_t005t      TYPE TABLE OF ty_t005t,
       it_j_1imocust TYPE TABLE OF ty_j_1imocust,
       it_j_1imtchid TYPE TABLE OF ty_j_1imtchid,
       it_j_1ichidtx TYPE TABLE OF ty_j_1ichidtx,
       it_zadvmuth   TYPE TABLE OF ty_zadvmuth,
       it_zadvmuth1  TYPE TABLE OF ty_zadvmuth1,
       it_zadvmuth2  TYPE TABLE OF ty_zadvmuth2,
       it_item       TYPE TABLE OF zstr_gsp_item,
       it_zadvitm    TYPE TABLE OF ty_zadvitm,
       it_zvbak      TYPE TABLE OF ty_zvbak,
       it_tline      TYPE TABLE OF tline WITH HEADER LINE,
       i_likp     TYPE TABLE OF t_likp.

*----------------------------------------------------------------------*
*                       work area                                      *
*----------------------------------------------------------------------*
DATA : wa_vbrk       TYPE  ty_vbrk,
       wa_vbrp       TYPE  ty_vbrp,
       wa_konv       TYPE  ty_konv,
       wa_konv_temp  TYPE  ty_konv,
       wa_t001w      TYPE  ty_t001w,
       wa_adrc       TYPE  ty_adrc,
       wa_t005u      TYPE  ty_t005u,
       wa_t005t      TYPE  ty_t005t,
       wa_j_1imocust TYPE  ty_j_1imocust,
       wa_j_1imtchid TYPE  ty_j_1imtchid,
       wa_j_1ichidtx TYPE  ty_j_1ichidtx,
       wa_zadvmuth   TYPE  ty_zadvmuth,
       wa_zadvmuth1  TYPE  ty_zadvmuth1,
       wa_zadvmuth2  TYPE  ty_zadvmuth2,
       wa_header     TYPE  zstr_gsp_header,
       wa_item       TYPE  zstr_gsp_item,
       wa_zadvitm    TYPE  ty_zadvitm,
       wa_zvbak      TYPE  ty_zvbak,
       wa_stxh       TYPE  stxh,
       wa_tline      TYPE  tline,
       w_likp     TYPE t_likp.

DATA  : v1 TYPE string,
        v2 TYPE string,
        v3 TYPE string,
        v4 TYPE string,
        v5 TYPE string,
        v6 TYPE string,
        v TYPE string.


*----------------------------------------------------------------------*
*                       work variables                                 *
*----------------------------------------------------------------------*
DATA : flag,
       flag1,
       flag2 TYPE n LENGTH 1,
       v_posnr TYPE vbrp-posnr,
       fm_name TYPE rs38l_fnam,
       zp05_kwert TYPE konv-kwert,
       zp05_kbetr TYPE konv-kbetr,
       zp06_kwert TYPE konv-kwert,
       zp06_kbetr TYPE konv-kbetr,
       zf02_kwert TYPE konv-kwert,
       zf02_kbetr TYPE konv-kbetr,
       zi02_kwert TYPE konv-kwert,
       zi02_kbetr TYPE konv-kbetr.


*----------------------------------------------------------------------*
*                       Selection Screen                               *
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME.
PARAMETERS: p_vbeln TYPE vbrk-vbeln,
            p_date  TYPE sy-datum OBLIGATORY.

SELECTION-SCREEN END OF BLOCK b1.
*----------------------------------------------------------------------*
*                      Start of Selection                              *
*----------------------------------------------------------------------*
START-OF-SELECTION.
* Get Data from Database Tables
  PERFORM get_data.
* Process Internal tables
  PERFORM process_data.
* display output
  PERFORM display_data.
*----------------------------------------------------------------------*
*                      End of Selection                                *
*----------------------------------------------------------------------*
END-OF-SELECTION.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .
  SELECT vbeln
         knumv
         fkdat
         inco1
         inco2
         lcnum
  FROM vbrk
  INTO TABLE it_vbrk
  WHERE vbeln = p_vbeln.

  SELECT vbeln
         posnr
         vgbel
         matnr
         werks
  FROM vbrp
  INTO TABLE it_vbrp
  WHERE vbeln = p_vbeln.

  IF it_vbrp IS NOT INITIAL.
    SELECT werks
           kunnr
           adrnr
    FROM t001w
    INTO TABLE it_t001w
    FOR ALL ENTRIES IN it_vbrp
    WHERE werks = it_vbrp-werks.
*BREAK pmg-bp.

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

      SELECT kunnr
             j_1ilstno
      FROM j_1imocust
      INTO TABLE it_j_1imocust
      FOR ALL ENTRIES IN it_t001w
      WHERE kunnr = it_t001w-kunnr.
    ENDIF.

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

  SELECT vbeln
         zsname
         zstras
         zstreet3
         zchnst
         zsort
         zpcar
         zsland1
         zload
         ntgew
         brgew
         zpacks
         zidesc
         zcbm
         palno
         zsregio
         zairno
  FROM zadvmuth
  INTO TABLE it_zadvmuth
  WHERE vbeln  = p_vbeln.

  SELECT vbeln
         portl1
         portl2
         portl3
         portl4
         modeoftr
         zairno1
         zairdat1
  FROM zadvmuth1
  INTO TABLE it_zadvmuth1
  WHERE vbeln = p_vbeln.

  SELECT vbeln
         ship1
         ship2
  FROM zadvmuth2
  INTO TABLE it_zadvmuth2
  WHERE vbeln = p_vbeln.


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
         remarks2
         remarks3
         remarks4
         FROM zvbak
         INTO TABLE it_zvbak
         FOR ALL ENTRIES IN it_vbrk
         WHERE vbeln = it_vbrk-vbeln.

  SELECT vbeln
         ztrnam
         zdrum_type
         FROM likp
         INTO TABLE i_likp
         FOR ALL ENTRIES IN it_vbrp
         WHERE vbeln = it_vbrp-vgbel.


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
        wa_header-inco1 = wa_vbrk-inco1.
        wa_header-inco2 = wa_vbrk-inco2.
        wa_header-lcnum = wa_vbrk-lcnum.

      ENDIF.

      READ TABLE i_likp INTO w_likp WITH KEY vbeln = wa_vbrp-vgbel.
      IF sy-subrc IS INITIAL.
        MOVE : w_likp-ztrnam     TO wa_header-ztrnam,
               w_likp-zdrum_type TO wa_header-zdrum_type.
      ENDIF.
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


      READ TABLE it_t001w INTO wa_t001w WITH KEY werks = wa_vbrp-werks.
      IF sy-subrc IS INITIAL.
        READ TABLE it_adrc INTO wa_adrc WITH KEY
                                           addrnumber = wa_t001w-adrnr.
        IF sy-subrc IS INITIAL.
          wa_header-name1      = wa_adrc-name1.
          wa_header-str_suppl1 = wa_adrc-str_suppl1.
          wa_header-city1 = wa_adrc-city1.
          wa_header-city2 = wa_adrc-city2.

          READ TABLE it_t005u INTO wa_t005u WITH KEY
                         land1 = wa_adrc-country bland = wa_adrc-region.
          IF sy-subrc IS INITIAL.
            wa_header-bezei = wa_t005u-bezei.
          ENDIF.

          READ TABLE it_t005t INTO wa_t005t WITH KEY
                                                land1 = wa_adrc-country.
          IF sy-subrc IS INITIAL.
            wa_header-landx = wa_t005t-landx.
          ENDIF.
        ENDIF.

        READ TABLE it_j_1imocust INTO wa_j_1imocust WITH KEY
                                                 kunnr = wa_t001w-kunnr.
        IF sy-subrc IS INITIAL.
          wa_header-j_1ilstno = wa_j_1imocust-j_1ilstno.
        ENDIF.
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

      READ TABLE it_zadvmuth1 INTO wa_zadvmuth1 WITH KEY
                                                        vbeln = p_vbeln.
      IF sy-subrc IS INITIAL.
        wa_header-modeoftr = wa_zadvmuth1-modeoftr.
        wa_header-zairdat1 = wa_zadvmuth1-zairdat1.
        wa_header-zairno1  = wa_zadvmuth1-zairno1.
        wa_header-portl1  = wa_zadvmuth1-portl1.
        wa_header-portl2  = wa_zadvmuth1-portl2.
        wa_header-portl3  = wa_zadvmuth1-portl3.
        wa_header-portl4  = wa_zadvmuth1-portl4.

      ENDIF.

      READ TABLE it_zadvmuth2 INTO wa_zadvmuth2 WITH KEY
                                                        vbeln = p_vbeln.
      IF sy-subrc IS INITIAL.
        wa_header-ship1 = wa_zadvmuth2-ship1.
        wa_header-ship2 = wa_zadvmuth2-ship2.

      ENDIF.
    ENDIF.

    READ TABLE it_zadvmuth INTO wa_zadvmuth WITH KEY vbeln = p_vbeln.
    IF sy-subrc IS INITIAL.
      wa_header-zsname     = wa_zadvmuth-zsname.
      wa_header-zstras     = wa_zadvmuth-zstras.
      wa_header-zstreet3   = wa_zadvmuth-zstreet3.
      wa_header-zchnst     = wa_zadvmuth-zchnst.
      wa_header-zsort      = wa_zadvmuth-zsort.
      wa_header-zpcar      = wa_zadvmuth-zpcar.
      wa_header-zsland1    = wa_zadvmuth-zsland1.
      wa_header-zload    = wa_zadvmuth-zload.
      wa_header-brgew      = wa_zadvmuth-brgew.
      wa_header-ntgew      = wa_zadvmuth-ntgew.
      wa_header-zpacks     = wa_zadvmuth-zpacks.
      wa_header-zidesc     = wa_zadvmuth-zidesc.
      wa_header-zcbm       = wa_zadvmuth-zcbm.
      wa_header-palno      = wa_zadvmuth-palno.
*      wa_header-zairno1    = wa_zadvmuth-zairno.

      READ TABLE it_zadvitm INTO wa_zadvitm WITH KEY vbeln = wa_zadvmuth-vbeln.
      IF sy-subrc IS INITIAL.

        wa_header-mpack  =   wa_zadvitm-mpack.
        wa_header-arktx  =   wa_zadvitm-arktx.
        wa_header-MRKNO  =   wa_zadvitm-MRKNO.
        wa_header-no_of_carts = wa_zadvitm-no_of_carts.
      ENDIF.

      READ TABLE it_zvbak INTO wa_zvbak WITH KEY vbeln = wa_vbrk-vbeln.

      wa_header-remarks1 = wa_zvbak-remarks1.
      wa_header-remarks2 = wa_zvbak-remarks2.
      wa_header-remarks3 = wa_zvbak-remarks3.
      wa_header-remarks4 = wa_zvbak-remarks4.

      SELECT SINGLE bezei
      FROM t005u
      INTO wa_header-s_bezei
      WHERE land1 = wa_zadvmuth-zsland1
      AND bland = wa_zadvmuth-zsregio
      AND spras = sy-langu.

      SELECT SINGLE landx
      FROM t005t
      INTO wa_header-s_landx
      WHERE land1 = wa_zadvmuth-zsland1
      AND spras = sy-langu.
    ENDIF.

    IF v_posnr NE wa_vbrp-posnr.

      SELECT knumv
             kposn
             kschl
             kwert
             kbetr
      FROM konv
      INTO TABLE it_konv
      WHERE knumv = wa_vbrk-knumv
      AND kposn = wa_vbrp-posnr
      AND kschl  IN ('ZP04', 'ZP05','ZP06','ZF02','ZI02').

      READ TABLE it_konv INTO wa_konv WITH KEY kschl = 'ZP04'.
      IF sy-subrc IS INITIAL.
        wa_item-kwert = wa_konv-kwert.
        wa_item-kbetr = wa_konv-kbetr.
        APPEND wa_item TO it_item.
      ENDIF.

      READ TABLE it_konv INTO wa_konv WITH KEY kschl = 'ZP05'.
      IF sy-subrc IS INITIAL .
        zp05_kwert = wa_konv-kwert.
        zp05_kbetr = wa_konv-kbetr.
      ENDIF.

      READ TABLE it_konv INTO wa_konv WITH KEY kschl = 'ZP06'.
      IF sy-subrc IS INITIAL .
        zp06_kwert = wa_konv-kwert.
        zp06_kbetr = wa_konv-kbetr.
      ENDIF.

      READ TABLE it_konv INTO wa_konv WITH KEY kschl = 'ZF02'.
      IF sy-subrc IS INITIAL .
        zf02_kwert = wa_konv-kwert.
        zf02_kbetr = wa_konv-kbetr.
      ENDIF.

      READ TABLE it_konv INTO wa_konv WITH KEY kschl = 'ZI02'.
      IF sy-subrc IS INITIAL .
        zi02_kwert = wa_konv-kwert.
        zi02_kbetr = wa_konv-kbetr.
      ENDIF.

      wa_item-kwert = zp05_kwert - zf02_kwert.
      wa_item-kbetr = zp05_kbetr - zf02_kbetr.
      IF wa_item-kwert IS NOT INITIAL OR wa_item-kbetr IS NOT INITIAL.
        APPEND wa_item TO it_item.
      ENDIF.


      wa_item-kwert = zp06_kwert - zf02_kwert - zi02_kwert.
      wa_item-kbetr = zp06_kbetr - zf02_kbetr - zi02_kbetr.
      IF wa_item-kwert IS NOT INITIAL OR wa_item-kbetr IS NOT INITIAL.
        APPEND wa_item TO it_item.
      ENDIF.


      v_posnr = wa_vbrp-posnr.

    ENDIF.
    CLEAR: flag1,
           flag2.
  ENDLOOP.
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
  break pmg-abap02.
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = 'Z_SD_SSF_GSP2'
*     VARIANT            = ' '
*     DIRECT_CALL        = ' '
    IMPORTING
      fm_name            = fm_name
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.


  CALL FUNCTION fm_name
    EXPORTING
      wa_header = wa_header
      p_date    = p_date
    TABLES
      it_item   = it_item.
ENDFORM.                    " DISPLAY_DATA


**********************end added
