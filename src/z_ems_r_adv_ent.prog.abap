*&---------------------------------------------------------------------*
*& Report  Z_EMS_R_ADV_ENT_                                            *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  z_ems_r_adv_ent MESSAGE-ID zems.
TABLES : zadvmrh,
         zadvmri,
         zadvmuti,
         zimlic.
TYPE-POOLS : slis.
*----------------------------------------------------------------------*
*--declaration of types
*----------------------------------------------------------------------*
TYPES : BEGIN OF t_zadvmrh,
            zalno      LIKE    zadvmrh-zalno,
            zlsdt      LIKE    zadvmrh-zlsdt,
            maktx      LIKE    zadvmrh-maktx,
            fkimg      LIKE    zadvmrh-fkimg,
            zmeins     LIKE    zadvmrh-zmeins,
            zfobusd    LIKE    zadvmrh-zfobusd,
            zfobinr    LIKE    zadvmrh-zfobinr,
            zexdat     LIKE    zadvmrh-zexdat,
        END OF t_zadvmrh,

        BEGIN OF t_zadvmri,
           zalno       LIKE    zadvmri-zalno,
           matgrp      LIKE    zadvmri-matgrp,
           maktx       LIKE    zadvmri-maktx,
           fkimg       LIKE    zadvmri-fkimg,
           zmeins      LIKE    zadvmri-zmeins,
           zcifusd     LIKE    zadvmri-zcifusd,
        END OF t_zadvmri,

        BEGIN OF t_zadvmuti,
           vbeln      LIKE    zadvmuti-vbeln,
           posnr      LIKE    zadvmuti-posnr,
           zalno      LIKE    zadvmuti-zalno,
           zflno      LIKE    zadvmuti-zflno,
           fkimg      LIKE    zadvmuti-fkimg,
           netwr      LIKE    zadvmuti-netwr,
        END OF t_zadvmuti,

        BEGIN OF t_local,
           zalno      LIKE    zadvmuti-zalno,
           zflno      LIKE    zadvmuti-zflno,
           vbeln      LIKE    zadvmuti-vbeln,
           fkimg      LIKE    zadvmuti-fkimg,
        END OF t_local,

        BEGIN OF t_zimlic,
           zalno      LIKE    zimlic-zalno,
           matgrp     LIKE    zimlic-matgrp,
           fkimg      LIKE    zimlic-fkimg,
        END OF t_zimlic,

        BEGIN OF t_collect,
           zalno      LIKE    zadvmrh-zalno,
           zcifusd    LIKE    zadvmri-zcifusd,
           imcifusd   LIKE    zadvmri-zcifusd,
        END OF t_collect.

DATA :  BEGIN OF i_final OCCURS 0,
           zalno      LIKE    zadvmrh-zalno,
           zlsdt      LIKE    zadvmrh-zlsdt,
           matgrp     LIKE    zadvmri-matgrp,
           imaktx     LIKE    zadvmri-maktx,
           ifkimg     LIKE    zadvmri-fkimg,
           elgqty     LIKE    zadvmri-fkimg,
           impqty     LIKE    zadvmri-fkimg,
           bimpqty    LIKE    zadvmri-fkimg,
           belgqty    LIKE    zadvmri-fkimg,
           zexdat     LIKE    zadvmrh-zexdat,
           zcifusd    LIKE    zadvmri-zcifusd,
           imcifusd   LIKE    zadvmri-zcifusd,
           bacifusd   LIKE    zadvmri-zcifusd,
           tlicval    LIKE    zadvmri-zcifusd,
           ulicval    LIKE    zadvmri-zcifusd,
           blicval    LIKE    zadvmri-zcifusd,
           emaktx     LIKE    zadvmrh-maktx,
           efkimg     LIKE    zadvmrh-fkimg,
           expqty     LIKE    zadvmrh-fkimg,
           balqty     LIKE    zadvmrh-fkimg,
        END OF i_final,

        BEGIN OF i_lichelp OCCURS 0,
          zalno    LIKE  zadvmrh-zalno,
          zflno    LIKE  zadvmrh-zflno,
          maktx    LIKE  zadvmrh-maktx,
          fkimg    LIKE  zadvmrh-fkimg,
       END OF i_lichelp.
*----------------------------------------------------------------------*
*--declaration of constants
*----------------------------------------------------------------------*
CONSTANTS : c_1        TYPE        i        VALUE      1,
            c_x        TYPE        c        VALUE      'X',
            c_space    TYPE        c        VALUE      ' ',
            c_0        TYPE        i        VALUE      0.

*----------------------------------------------------------------------*
*--declaration of internal tables
*----------------------------------------------------------------------*
DATA : i_zadvmrh        TYPE       TABLE OF t_zadvmrh,
       i_zadvmri        TYPE       TABLE OF t_zadvmri,
       i_zadvmuti       TYPE       TABLE OF t_zadvmuti,
       i_local          TYPE       TABLE OF t_local,
       i_exbal          TYPE       TABLE OF t_local,
       i_zimlic         TYPE       TABLE OF t_zimlic,
       i_zimlic1        TYPE       TABLE OF t_zimlic,
       i_collect        TYPE       TABLE OF t_collect,
       i_collect1       TYPE       TABLE OF t_collect,
       i_final1         LIKE       TABLE OF i_final.

*----------------------------------------------------------------------*
*--declaration of work areas
*----------------------------------------------------------------------*
DATA : wa_zadvmrh       TYPE       t_zadvmrh,
       wa_zadvmri       TYPE       t_zadvmri,
       wa_zadvmuti      TYPE       t_zadvmuti,
       wa_local         TYPE       t_local,
       wa_exbal         TYPE       t_local,
       wa_zimlic        TYPE       t_zimlic,
       wa_zimlic1       TYPE       t_zimlic,
       wa_collect       TYPE       t_collect,
       wa_collect1      TYPE       t_collect,
       wa_final         LIKE LINE OF i_final,
       wa_final1        LIKE       wa_final.
*----------------------------------------------------------------------*
*--declaration of work variables
*----------------------------------------------------------------------*
DATA : w_repid    LIKE  sy-repid,
       w_dynpro   LIKE  sy-dynnr,
       v_tlicval  LIKE  zadvmri-zcifusd,
       v_ulicval  LIKE  zadvmri-zcifusd,
       v_blicval  LIKE  zadvmri-zcifusd.

************************************************************************
*--DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.                *
************************************************************************

*---INTERNAL TABLE USED FOR FIELD CATALOG
DATA: it_fcat    TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV LAYOUT
      it_layo    TYPE slis_layout_alv,

*---INTERBAL TABLE USED FOR ALV HEADER.
      it_header  TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV EVENTS.
      it_fevents TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE TO SPECIFY THE SORT FIELDS
      it_sort TYPE TABLE OF slis_sortinfo_alv.

************************************************************************
*--DECLARATION OF WORK AREAS USED FOR ALV DISPLAY.                     *
************************************************************************
DATA : wa_fcat     LIKE LINE OF it_fcat,
       wa_header   LIKE LINE OF it_header,
       wa_fevents  LIKE LINE OF it_fevents,
       wa_sort     TYPE slis_sortinfo_alv.

************************************************************************
*                    SELECTION-SCREEN                                  *
************************************************************************
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
SELECT-OPTIONS :   s_zalno        FOR       zadvmrh-zalno .
SELECTION-SCREEN END OF BLOCK blk.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-low.
  REFRESH i_lichelp[].
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT zalno
         zflno
         fkimg
         maktx
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_lichelp.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-LOW'
      window_title = 'Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_lichelp[].
  IF sy-subrc <> 0.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-high.
  REFRESH i_lichelp[].
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT zalno
         zflno
         fkimg
         maktx
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_lichelp.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-HIGH'
      window_title = 'Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_lichelp[].
  IF sy-subrc <> 0.
  ENDIF.

LOAD-OF-PROGRAM.
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.

START-OF-SELECTION.
  PERFORM select_data_sh.
***BULID ALV MERGE ********
  PERFORM alv_merge_esr.
***BUILD FIELD CATALOG******
  PERFORM alv_fcat_sh.
***BULID ALV EVENTS ********
  PERFORM alv_events_esr.
***BUILD ALV DISPLAY *******
  PERFORM alv_display_esr.
*&---------------------------------------------------------------------*
*&      Form  select_data_sh
*&---------------------------------------------------------------------*
FORM select_data_sh .
  SELECT zalno                    "Licence No.
         zlsdt                    "Licence Date
         maktx                    "Material Description
         fkimg                    "Export Quantity
         zfobusd                  "FOB Usd
         zfobinr                  "FOB Inr
         zexdat                   "Expiry Date
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_zadvmrh
   WHERE zalno IN s_zalno.

  IF NOT i_zadvmrh IS INITIAL.
    SELECT zalno                  "Licence No.
           matgrp                 "Material Group
           maktx                  "Material Description
           fkimg                  "Quantity
           zmeins                 "Unit of Measure
           zcifusd                "CIF Usd
      FROM zadvmri
      INTO CORRESPONDING FIELDS OF TABLE i_zadvmri
       FOR ALL ENTRIES IN i_zadvmrh
     WHERE zalno EQ i_zadvmrh-zalno.
    SELECT zalno
           fkimg
           matgrp
      FROM zimlic
      INTO CORRESPONDING FIELDS OF TABLE i_zimlic
       FOR ALL ENTRIES IN i_zadvmrh
     WHERE zalno = i_zadvmrh-zalno.

    IF NOT i_zimlic IS INITIAL.
      LOOP AT i_zimlic INTO wa_zimlic.
        COLLECT wa_zimlic INTO i_zimlic1.
      ENDLOOP.
    ENDIF.

    SELECT vbeln
           posnr
           zalno
           zflno
           fkimg
           netwr
      FROM zadvmuti
      INTO CORRESPONDING FIELDS OF TABLE i_zadvmuti
       FOR ALL ENTRIES IN i_zadvmrh
     WHERE zalno = i_zadvmrh-zalno.
    IF NOT i_zadvmuti IS INITIAL.
      REFRESH i_local.
      LOOP AT i_zadvmuti INTO wa_zadvmuti.
        MOVE wa_zadvmuti-zflno  TO  wa_local-zflno.
        MOVE wa_zadvmuti-zalno  TO  wa_local-zalno.
        MOVE wa_zadvmuti-vbeln  TO  wa_local-vbeln.
        MOVE wa_zadvmuti-fkimg  TO  wa_local-fkimg.
        APPEND wa_local TO i_local.
        CLEAR wa_local.
        CLEAR wa_zadvmuti.
      ENDLOOP.

      LOOP AT i_local INTO wa_local.
        COLLECT wa_local INTO i_exbal.
      ENDLOOP.
    ENDIF.
  ENDIF.

  LOOP AT i_zadvmri INTO wa_zadvmri.
    READ TABLE i_zadvmrh INTO wa_zadvmrh WITH KEY
                                 zalno = wa_zadvmri-zalno.
    IF sy-subrc IS INITIAL.
      MOVE wa_zadvmrh-zalno    TO  wa_final-zalno.
      MOVE wa_zadvmrh-zlsdt    TO  wa_final-zlsdt.
      MOVE wa_zadvmri-matgrp   TO  wa_final-matgrp.
      MOVE wa_zadvmri-maktx    TO  wa_final-imaktx.
      MOVE wa_zadvmri-fkimg    TO  wa_final-ifkimg.
      MOVE wa_zadvmri-zcifusd  TO  wa_final-zcifusd.
      MOVE wa_zadvmrh-zexdat   TO  wa_final-zexdat.
      MOVE wa_zadvmrh-maktx    TO  wa_final-emaktx.
      MOVE wa_zadvmrh-fkimg    TO  wa_final-efkimg.
    ENDIF.
    APPEND wa_final TO i_final.
    CLEAR wa_final.
    CLEAR wa_zadvmrh.
    CLEAR wa_zadvmri.
  ENDLOOP.

  LOOP AT i_final INTO wa_final.
    READ TABLE i_exbal INTO wa_exbal WITH KEY zalno = wa_final-zalno.
    IF sy-subrc IS INITIAL.
      MOVE wa_exbal-fkimg TO wa_final-expqty.
    ENDIF.
    wa_final-balqty = wa_final-efkimg - wa_exbal-fkimg.
    wa_final-elgqty =
    ( wa_final-ifkimg / wa_final-efkimg ) * wa_exbal-fkimg.

    READ TABLE i_zimlic1 INTO wa_zimlic1 WITH KEY
                                   zalno = wa_final-zalno
                                   matgrp =  wa_final-matgrp.
    IF sy-subrc IS INITIAL.
      MOVE wa_zimlic1-fkimg TO wa_final-impqty.
    ENDIF.
    wa_final-bimpqty = wa_final-ifkimg - wa_final-impqty.
    wa_final-belgqty = wa_final-elgqty - wa_zimlic1-fkimg.
    wa_final-imcifusd = ( wa_final-zcifusd / wa_final-ifkimg ) *
    wa_zimlic1-fkimg.
    wa_final-bacifusd = wa_final-zcifusd - wa_final-imcifusd.
    MODIFY i_final FROM wa_final.
    CLEAR wa_final.
    CLEAR wa_exbal.
    CLEAR wa_zimlic1.
  ENDLOOP.

  LOOP AT i_final INTO wa_final.
    MOVE wa_final-zalno    TO  wa_collect-zalno.
    MOVE wa_final-zcifusd  TO  wa_collect-zcifusd.
    MOVE wa_final-imcifusd TO  wa_collect-imcifusd.
    APPEND wa_collect TO i_collect.
    CLEAR wa_collect.
  ENDLOOP.

  LOOP AT i_collect INTO wa_collect.
    COLLECT wa_collect INTO i_collect1.
  ENDLOOP.

  LOOP AT i_final INTO wa_final.
    READ TABLE i_collect1 INTO wa_collect1 WITH KEY
                                  zalno = wa_final-zalno.
    IF sy-subrc IS INITIAL.
      MOVE wa_collect1-zcifusd TO wa_final-tlicval.
      MOVE wa_collect1-imcifusd TO wa_final-ulicval.
      wa_final-blicval = wa_collect1-zcifusd - wa_collect1-imcifusd.
    ENDIF.
    MODIFY i_final FROM wa_final.
    CLEAR wa_collect1.
    CLEAR wa_final.
  ENDLOOP.
  DATA : v_flag TYPE i VALUE 0.
  LOOP AT i_final INTO wa_final.
    v_flag = 0.
    MOVE-CORRESPONDING wa_final TO wa_final1.
    AT NEW zalno.
      v_flag = 1.
      APPEND wa_final1 TO i_final1.
    ENDAT.
    IF v_flag = 0.
      CLEAR : wa_final-zalno,
              wa_final-zlsdt,
              wa_final-efkimg,
              wa_final-expqty,
              wa_final-balqty,
              wa_final-emaktx.
      APPEND wa_final TO i_final1.

    ENDIF.
  ENDLOOP.

ENDFORM.          "select_data_sh

*&---------------------------------------------------------------------*
*&      Form  ALV_MERGE_ESR
*&---------------------------------------------------------------------*
FORM alv_merge_esr .

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = w_repid
      i_internal_tabname     = 'I_FINAL'
      i_inclname             = w_repid
    CHANGING
      ct_fieldcat            = it_fcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
  IF NOT sy-subrc IS INITIAL.
  ENDIF.

ENDFORM.                    " ALV_MERGE_ESR
*&---------------------------------------------------------------------*
*&      Form  ALV_FCAT_SH
*&---------------------------------------------------------------------*
FORM alv_fcat_sh .
*********** FOR Hyding Material Group. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'MATGRP'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  ''.
    wa_fcat-key  =  ''.
    wa_fcat-no_out     = 'X'.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Licence No.. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZALNO'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Licence No.'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Date. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZLSDT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

********FOR DISPLAYING  Licenced Qty . ********************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'IFKIMG'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Licenced Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Utilized Qty. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'IMPQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Utilized Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Balance-Licenced Qty. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'BIMPQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Balance-Licenced Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Licence Value. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZCIFUSD'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Licence Value'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Utilized Value. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'IMCIFUSD'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Utilized Value'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Balance Value. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'BACIFUSD'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Balance Value'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Eligible Qty. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ELGQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Eligible Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Balance Eligible Qty. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'BELGQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Balance Eligibla Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Tot Lic Value. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'TLICVAL'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Tot Lic Value'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Tot Utilized Value. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ULICVAL'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Utilized Value'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Balance Value. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'BLICVAL'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Balance Value'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  EO Qty. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'EFKIMG'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'EO Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

********FOR DISPLAYING  Exported Quantity. ********************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'EXPQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Exported Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

*********** FOR DISPLAYING  Balance Quantity. ******************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'BALQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Balance Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

ENDFORM.                    " ALV_FCAT_SH
*&---------------------------------------------------------------------*
*&      Form  ALV_EVENTS_ESR
*&---------------------------------------------------------------------*
FORM alv_events_esr .

  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = it_fevents[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.

  READ TABLE it_fevents INTO wa_fevents WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0 .
    wa_fevents-form = 'TOPOFPAGE'.
    MODIFY it_fevents FROM wa_fevents INDEX sy-tabix.
    CLEAR wa_fevents.
  ENDIF.

  wa_header-typ  = 'H'.
  wa_header-info = 'Imports Entitlement Report'.
  APPEND wa_header TO it_header.
  CLEAR wa_header.


  it_layo-zebra = 'X'.
ENDFORM.                    " ALV_EVENTS_ESR


*&---------------------------------------------------------------------*
*&      Form  ALV_display_ESR
*&---------------------------------------------------------------------*
FORM alv_display_esr .
*--alv sort ZALNO field
*  wa_sort-spos = '1'.
*  wa_sort-fieldname = 'ZALNO'.
*  APPEND wa_sort TO it_sort.
*  CLEAR wa_sort.

***  wa_sort-spos = '2'.
***  wa_sort-fieldname = 'ZLSDT'.
***  APPEND wa_sort TO it_sort.
***  CLEAR wa_sort.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program = w_repid
      is_layout          = it_layo
      it_fieldcat        = it_fcat[]
      it_events          = it_fevents[]
      it_sort            = it_sort[]
    TABLES
      t_outtab           = i_final1[].
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    " ALV_display_ESR



*&--------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&--------------------------------------------------------------------*
FORM topofpage .
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = it_header[].

ENDFORM.                    " TOP-OF-PAGE
