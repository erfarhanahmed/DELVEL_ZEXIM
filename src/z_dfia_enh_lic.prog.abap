*&---------------------------------------------------------------------*
*& Report  ZENH_LIC                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  Z_DFIA_ENH_LIC.

************************************************************************
* Program                : ZENH_LIC                                    *
* Creation Date          : 09-AUG-2004                                 *
* Program Title          : Application Form for LICENCE ENHANCEMENT    *
* Program Author         : Rajeswara Rao                               *
* Program Type           : Form                                        *
************************************************************************
* Technical Specification:                                             *
* Unit Test Case         :                                             *
* Source Code Review     :                                             *
* Transport No.          :                                             *
************************************************************************
* Program Description    : Application Form for LICENCE ENHANCEMENT    *
*                                                                      *
*                                                                      *
************************************************************************
* Inputs                                                               *
*    Tables              :                                             *
*    Parameters          : Company Code,                               *
*                          Application Number                          *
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


*----------------------------------------------------------------------*
* Table Declaration                                                    *
*----------------------------------------------------------------------*

TABLES : zprofile.

*----------------------------------------------------------------------*
*  Types Declaration
*----------------------------------------------------------------------*

TYPES : BEGIN OF t_zprofile,
           bukrs    TYPE  zprofile-bukrs,
           butxt    TYPE  zprofile-butxt,
           ort01    TYPE  zprofile-ort01,
           city1    TYPE  zprofile-city1,
           po_box   TYPE  zprofile-po_box,
           land1    TYPE  zprofile-land1,
           zcode    TYPE  zprofile-zcode,
           zsign    TYPE  zprofile-zsign,
           zdesg    TYPE  zprofile-zdesg,
           zort01   TYPE  zprofile-zort01,
           zland1   TYPE  zprofile-zland1,
           zcity1   TYPE  zprofile-zcity1,
           zpo_box  TYPE  zprofile-zpo_box,
           zemail   TYPE  zprofile-zemail,
           ztel     TYPE  zprofile-ztel,
        END OF t_zprofile,

        BEGIN OF t_zadvmrh,
           bukrs    TYPE  zadvmrh-bukrs,
           zapno    TYPE  zadvmrh-zapno,
           zalno    TYPE  zadvmrh-zalno,
           zlsdt    TYPE  zadvmrh-zlsdt,
           zflno    TYPE  zadvmrh-zflno,
           zfldt    TYPE  zadvmrh-zfldt,
           zcifusd  TYPE  zadvmrh-zcifusd,
           zfobusd  TYPE  zadvmrh-zfobusd,
        END OF t_zadvmrh,

        BEGIN OF t_zadvmri,
           bukrs    TYPE  zadvmri-bukrs,
           zapno    TYPE  zadvmri-zapno,
           zflno    TYPE  zadvmri-zflno,
           maktx    TYPE  zadvmri-maktx,
           matgrp   TYPE  zadvmri-matgrp,
           fkimg    TYPE  zadvmri-fkimg,
           zmeins   TYPE  zadvmri-zmeins,
           zrate    TYPE  zadvmri-zrate,
           zcifusd  TYPE  zadvmri-zcifusd,
        END OF t_zadvmri,

        BEGIN OF t_zadveh,
           bukrs    TYPE  zadvmrh-bukrs,
           zapno    TYPE  zadvmrh-zapno,
           zalno    TYPE  zadvmrh-zalno,
           zcifusd  TYPE  zadvmrh-zcifusd,
           zfobusd  TYPE  zadvmrh-zfobusd,
           zvaladd  TYPE  zadvmrh-zvaladd,
           zddno    TYPE  zadvmrh-zddno,
           zddat    TYPE  zadvmrh-zddat,
           zissue   TYPE  zadvmrh-zissue,
           zfee     TYPE  zadvmrh-zfee,
           zreason  TYPE  zadvmrh-zreason,
        END OF t_zadveh,

        BEGIN OF t_zadvei,
           bukrs    TYPE  zadvmi-bukrs,
           zapno    TYPE  zadvmi-zapno,
           zflno    TYPE  zadvmi-zflno,
           maktx    TYPE  zadvmi-maktx,
           matgrp   TYPE  zadvmi-matgrp,
           fkimg    TYPE  zadvmi-fkimg,
           zmeins   TYPE  zadvmi-zmeins,
           zrate    TYPE  zadvmi-zrate,
           zcifusd  TYPE  zadvmi-zcifusd,
        END OF t_zadvei,

        BEGIN OF t_help,
           zalno    TYPE  zadveh-zalno,
           zapno    TYPE  zadveh-zapno,
           zflno    TYPE  zadveh-zflno,
           maktx    TYPE  zadveh-maktx,
           fkimg    TYPE  zadveh-fkimg,
        END OF t_help,

        BEGIN OF t_zimlic,
           zalno    TYPE  zimlic-zalno,
           matgrp   TYPE  zimlic-matgrp,
           fkimg    TYPE  zimlic-fkimg,
        END OF t_zimlic,

        BEGIN OF t_zimlic1,
           zalno    TYPE  zimlic-zalno,
           zapno    TYPE  zadvmrh-zapno,
           matgrp   TYPE  zimlic-matgrp,
           fkimg    TYPE  zimlic-fkimg,
        END OF t_zimlic1.
*----------------------------------------------------------------------*
*  Internal Tables Declaration                                         *
*----------------------------------------------------------------------*
DATA : i_zprofile   TYPE  STANDARD TABLE OF t_zprofile,
       i_zadvmrh    TYPE  STANDARD TABLE OF t_zadvmrh,
       i_zadvmri     TYPE  STANDARD TABLE OF t_zadvmri,
       i_zadveh     TYPE  STANDARD TABLE OF t_zadveh,
       i_zadvei     TYPE  STANDARD TABLE OF t_zadvei,
       i_help       TYPE  TABLE OF t_help,
       i_zimlic     TYPE  STANDARD TABLE OF t_zimlic,
       i_zimlic1    TYPE  STANDARD TABLE OF t_zimlic,
       i_zimlic2    TYPE  STANDARD TABLE OF t_zimlic1,
       i_final      TYPE  STANDARD TABLE OF zenh_lic.

*----------------------------------------------------------------------*
*  Workarea Declarations                                               *
*----------------------------------------------------------------------*
DATA : wa_zprofile  TYPE  t_zprofile,
       wa_zadvmrh   TYPE  t_zadvmrh,
       wa_zadvmri    TYPE  t_zadvmri,
       wa_zadveh    TYPE  t_zadveh,
       wa_zadvei    TYPE  t_zadvei,
       wa_zimlic    TYPE  t_zimlic,
       wa_zimlic1   TYPE  t_zimlic,
       wa_zimlic2   TYPE  t_zimlic1,
       wa_final     TYPE  zenh_lic.

*---------------------------------------------------------------------*
* DECLARATION OF GLOBAL DATA                                          *
*---------------------------------------------------------------------*
DATA: v_fm_name   TYPE   RS38L_FNAM,
      W_REPID     TYPE   sy-repid,
      P_REPID     TYPE   tdsfname VALUE 'ZENH_SF',
      w_dynnr     LIKE   sy-dynnr.

DATA: v_ztype     TYPE   zadvmrh-ztype,
      v_zvaladd   TYPE   zadvmrh-zvaladd.
DATA : v_zalno   TYPE  zadvmrh-zalno.
DATA : v_bukrs   TYPE  zadvmrh-bukrs.


*----------------------------------------------------------------------*
*  Selection Screen                                                    *
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
   PARAMETERS: p_bukrs LIKE zadvmh-bukrs OBLIGATORY.
   PARAMETERS: p_zalno LIKE zadvmrh-zalno OBLIGATORY.
SELECTION-SCREEN END OF BLOCK blk.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_zalno.
   w_repid = sy-repid.
   w_dynnr = sy-dynnr.

   IF sy-subrc IS INITIAL.
      SELECT zalno
             zapno
             zflno
             maktx
             fkimg
        FROM zadveh
        INTO CORRESPONDING FIELDS OF TABLE i_help
        where zlity = 'DFIA'.
   ENDIF.

*  Function Module
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynnr
      dynprofield  = 'P_ZALNO'
      window_title = 'Select Specification'
      value_org    = 'S'
    TABLES
      value_tab    = i_help.
  IF sy-subrc <> 0.
  ENDIF.

  AT SELECTION-SCREEN ON p_bukrs.
  CLEAR v_bukrs.
     SELECT SINGLE bukrs
              FROM zadvmrh
              INTO v_bukrs
             WHERE bukrs = p_bukrs.
     IF v_bukrs IS INITIAL.
        MESSAGE 'Enter a valid Company Code' TYPE 'E'.
     ENDIF.

  AT SELECTION-SCREEN ON p_zalno.
  CLEAR v_zalno.
     SELECT SINGLE zalno
              FROM zadvmrh
              INTO v_zalno
             WHERE zalno = p_zalno
             and   zlity = 'DFIA'.
     IF v_zalno IS INITIAL.
        MESSAGE 'Enter a valid Licence Number' TYPE 'E'.
     ENDIF.

START-OF-SELECTION.
  PERFORM get_data.
*--------------------------------------------------------------------*
* END OF SELECTION event                                             *
*--------------------------------------------------------------------*
END-OF-SELECTION.

*--------------------------------------------------------------------*
* For Passing the data to the SMARTFORMS Layout                      *
*--------------------------------------------------------------------*
  PERFORM form_display.

*--------------------------------------------------------------------*
*  FORM get_data                                                     *
*--------------------------------------------------------------------*
FORM get_data.
   SELECT SINGLE ztype
            FROM zadvmrh
            INTO v_ztype
           WHERE zalno = p_zalno
             AND bukrs = p_bukrs.
   IF v_ztype EQ 'E'.
      SELECT bukrs
             zapno
             zalno
             zlsdt
             zflno
             zfldt
             zocifusd
             zofobusd
        FROM zadvmrh
        INTO TABLE i_zadvmrh
       WHERE zalno = p_zalno
         AND bukrs = p_bukrs.
      IF NOT i_zadvmrh IS INITIAL.
         SELECT bukrs
                zapno
                zflno
                maktx
                matgrp
                zofkimg
                zmeins
                zorate
                zocifusd
           FROM zadvmri
           INTO TABLE i_zadvmri
            FOR ALL ENTRIES IN i_zadvmrh
          WHERE zapno = i_zadvmrh-zapno
            AND zalno = i_zadvmrh-zalno.
      ENDIF.
   ELSE.
      SELECT bukrs
             zapno
             zalno
             zlsdt
             zflno
             zfldt
             zcifusd
             zfobusd
        FROM zadvmrh
        INTO TABLE i_zadvmrh
       WHERE zalno = p_zalno
         AND bukrs = p_bukrs.
      IF NOT i_zadvmrh IS INITIAL.
         SELECT bukrs
                zapno
                zflno
                maktx
                matgrp
                fkimg
                zmeins
                zrate
                zcifusd
           FROM zadvmri
           INTO TABLE i_zadvmri
            FOR ALL ENTRIES IN i_zadvmrh
          WHERE zapno = i_zadvmrh-zapno
            AND zalno = i_zadvmrh-zalno.
      ENDIF.
   ENDIF.
   SELECT zvaladd
     FROM zadvmh
     INTO v_zvaladd
      FOR ALL ENTRIES IN i_zadvmrh
    WHERE bukrs = i_zadvmrh-bukrs
      AND zapno = i_zadvmrh-zapno.
   ENDSELECT.

   SELECT zalno
          fkimg
          matgrp
     FROM zimlic
     INTO CORRESPONDING FIELDS OF TABLE i_zimlic
    WHERE zalno = p_zalno.

   LOOP AT i_zimlic INTO wa_zimlic.
      COLLECT wa_zimlic INTO i_zimlic1.
   ENDLOOP.

   LOOP AT i_zimlic1 INTO wa_zimlic1.
      READ TABLE i_zadvmrh INTO wa_zadvmrh WITH KEY
                                        zalno = wa_zimlic1-zalno.
      IF sy-subrc IS INITIAL.
         MOVE wa_zadvmrh-zapno TO wa_zimlic2-zapno.
         MOVE wa_zadvmrh-zalno TO wa_zimlic2-zalno.
      ENDIF.
      MOVE wa_zimlic1-fkimg  TO  wa_zimlic2-fkimg.
      MOVE wa_zimlic1-matgrp TO  wa_zimlic2-matgrp.
      APPEND wa_zimlic2 TO i_zimlic2.
      CLEAR wa_zimlic1.
      CLEAR wa_zimlic2.
      CLEAR wa_zadvmrh.
   ENDLOOP.

   IF NOT i_zadvmrh IS INITIAL.
      SELECT bukrs
             zapno
             zalno
             zcifusd
             zfobusd
             zvaladd
             zddno
             zddat
             zissue
             zfee
             zreason
        FROM zadveh
        INTO CORRESPONDING FIELDS OF TABLE i_zadveh
         FOR ALL ENTRIES IN i_zadvmrh
       WHERE zapno = i_zadvmrh-zapno
         AND zflno = i_zadvmrh-zflno
         AND bukrs = i_zadvmrh-bukrs.
      IF NOT i_zadveh IS INITIAL.
         SELECT bukrs
                zapno
                zflno
                maktx
                matgrp
                fkimg
                zmeins
                zrate
                zcifusd
           FROM zadvei
           INTO CORRESPONDING FIELDS OF TABLE i_zadvei
            FOR ALL ENTRIES IN i_zadveh
          WHERE zapno = i_zadveh-zapno
            AND zalno = i_zadveh-zalno
            AND bukrs = i_zadveh-bukrs.

         SELECT bukrs
                butxt
                ort01
                city1
                po_box
                land1
                zcode
                zsign
                zdesg
                zort01
                zland1
                zcity1
                zpo_box
                zemail
                ztel
           FROM zprofile
           INTO CORRESPONDING FIELDS OF TABLE i_zprofile
            FOR ALL ENTRIES IN i_zadvmrh
          WHERE bukrs = i_zadvmrh-bukrs.
      ENDIF.
   ENDIF.

   LOOP AT i_zadvmri INTO wa_zadvmri.
        READ TABLE i_zadvei INTO wa_zadvei WITH KEY
                                        bukrs = wa_zadvmri-bukrs
                                        zapno = wa_zadvmri-zapno
                                        zflno = wa_zadvmri-zflno.
        IF sy-subrc IS INITIAL.
           MOVE wa_zadvei-bukrs    TO  wa_final-bukrs.
           MOVE wa_zadvei-zapno    TO  wa_final-zapno.
           MOVE wa_zadvei-zflno    TO  wa_final-zflno.
           MOVE wa_zadvei-maktx    TO  wa_final-maktx.
           MOVE wa_zadvei-matgrp   TO  wa_final-matgrp.
           MOVE wa_zadvei-zmeins   TO  wa_final-zmeins.
           MOVE wa_zadvei-zrate    TO  wa_final-zrate.
           MOVE wa_zadvei-zcifusd  TO  wa_final-zicifusd.

           MOVE wa_zadvmri-fkimg   TO  wa_final-ofkimg.
           MOVE wa_zadvmri-zrate   TO  wa_final-zorate.
           MOVE wa_zadvmri-zcifusd TO  wa_final-ziocifusd.
        ENDIF.
       APPEND wa_final TO i_final.
       CLEAR : wa_final,
               wa_zadvmri,
               wa_zadvei.
   ENDLOOP.

   LOOP AT i_final INTO wa_final.
        READ TABLE i_zadvmrh INTO wa_zadvmrh WITH KEY
                                             bukrs = wa_final-bukrs
                                             zapno = wa_final-zapno
                                             zflno = wa_final-zflno.
        IF sy-subrc IS INITIAL.
           MOVE wa_zadvmrh-zfldt    TO  wa_final-zfldt.
           MOVE wa_zadvmrh-zalno    TO  wa_final-zalno.
           MOVE wa_zadvmrh-zlsdt    TO  wa_final-zlsdt.
           MOVE wa_zadvmrh-zcifusd  TO  wa_final-zocifusd.
           MOVE wa_zadvmrh-zfobusd  TO  wa_final-zofobusd.
           MOVE v_zvaladd           TO  wa_final-zovaladd.
        ENDIF.
        READ TABLE i_zadveh INTO wa_zadveh WITH KEY
                                             bukrs = wa_final-bukrs
                                             zapno = wa_final-zapno.
        IF sy-subrc IS INITIAL.
           MOVE wa_zadveh-zcifusd   TO  wa_final-zcifusd.
           MOVE wa_zadveh-zfobusd   TO  wa_final-zfobusd.
           MOVE wa_zadveh-zvaladd   TO  wa_final-zvaladd.
           MOVE wa_zadveh-zfee      TO  wa_final-zfee.
           MOVE wa_zadveh-zddno     TO  wa_final-zddno.
           MOVE wa_zadveh-zddat     TO  wa_final-zddat.
           MOVE wa_zadveh-zissue    TO  wa_final-zissue.
           MOVE wa_zadveh-zreason   TO  wa_final-zreason.
        ENDIF.
        READ TABLE i_zprofile INTO wa_zprofile WITH KEY
                                           bukrs = wa_final-bukrs.
        IF sy-subrc IS INITIAL.
           MOVE wa_zprofile-bukrs TO wa_final-bukrs.
           MOVE wa_zprofile-butxt TO wa_final-butxt.
           MOVE wa_zprofile-ort01 TO wa_final-ort01.
           MOVE wa_zprofile-city1 TO wa_final-city1.
           MOVE wa_zprofile-po_box TO wa_final-po_box.
           MOVE wa_zprofile-land1 TO wa_final-land1.
           MOVE wa_zprofile-zcode TO wa_final-zcode.
           MOVE wa_zprofile-zsign TO wa_final-zsign.
           MOVE wa_zprofile-zdesg TO wa_final-zdesg.
           MOVE wa_zprofile-zort01 TO wa_final-zort01.
           MOVE wa_zprofile-zland1 TO wa_final-zland1.
           MOVE wa_zprofile-zcity1 TO wa_final-zcity1.
           MOVE wa_zprofile-zpo_box TO wa_final-zpo_box.
           MOVE wa_zprofile-zemail TO wa_final-zemail.
           MOVE wa_zprofile-ztel TO wa_final-ztel.
        ENDIF.
        MODIFY i_final FROM wa_final.
        CLEAR wa_final.
        CLEAR wa_zprofile.
        CLEAR wa_zadvmrh.
        CLEAR wa_zadvei.
   ENDLOOP.

   LOOP AT i_final INTO wa_final.
        READ TABLE i_zimlic2 INTO wa_zimlic2 WITH KEY
                                           zapno = wa_final-zapno
                                           matgrp = wa_final-matgrp.
         IF sy-subrc IS INITIAL.
            MOVE wa_zimlic2-fkimg TO wa_final-fkimg.
         ENDIF.
         MODIFY i_final FROM wa_final.
         CLEAR wa_final.
         CLEAR wa_zimlic2.
   ENDLOOP.


***REFRESH : i_zadvmrh,
***          i_zadvmh,
***          i_zprofile,
***          i_zadvmi.

ENDFORM.

*--------------------------------------------------------------------*
*  FORM form_display                                                 *
*--------------------------------------------------------------------*
FORM form_display.
CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
  EXPORTING
    formname                 = P_REPID
*   VARIANT                  = ' '
*   DIRECT_CALL              = ' '
 IMPORTING
   FM_NAME                  = V_FM_NAME
* EXCEPTIONS
*   NO_FORM                  = 1
*   NO_FUNCTION_MODULE       = 2
*   OTHERS                   = 3
          .
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.
   CALL FUNCTION V_FM_NAME
*    EXPORTING
*      ARCHIVE_INDEX              =
*      ARCHIVE_INDEX_TAB          =
*      ARCHIVE_PARAMETERS         =
*      CONTROL_PARAMETERS         =
*      MAIL_APPL_OBJ              =
*      MAIL_RECIPIENT             =
*      MAIL_SENDER                =
*      OUTPUT_OPTIONS             =
*      USER_SETTINGS              = 'X'
*    IMPORTING
*      DOCUMENT_OUTPUT_INFO       =
*      JOB_OUTPUT_INFO            =
*      JOB_OUTPUT_OPTIONS         =
     TABLES
       i_final                    = i_final
*    EXCEPTIONS
*      FORMATTING_ERROR           = 1
*      INTERNAL_ERROR             = 2
*      SEND_ERROR                 = 3
*      USER_CANCELED              = 4
*      OTHERS                     = 5
             .
   IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
   ENDIF.
ENDFORM.
