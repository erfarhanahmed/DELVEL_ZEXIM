*&---------------------------------------------------------------------*
*& Report  Z_DFRC_CR                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  Z_DFRC_CR .

************************************************************************
* Program                : Z_DFRC_CR                                   *
* Creation Date          : 10-AUG-2004                                 *
* Program Title          : Application Form for DFRC licence create    *
* Program Author         : Rajeswara Rao                               *
* Program Type           : Form                                        *
************************************************************************
* Technical Specification:                                             *
* Unit Test Case         :                                             *
* Source Code Review     :                                             *
* Transport No.          :                                             *
************************************************************************
* Program Description    : Application Form for DFRC Licence Create    *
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

TABLES : zprofile,
         zdfaph,
         zdfaphi,
         zdfapi,
         zmmast.

*----------------------------------------------------------------------*
*  Types Declaration
*----------------------------------------------------------------------*
*--Types declaration for Company Profile and Authorized Person
TYPES : BEGIN OF t_zprofile,
           bukrs    TYPE  zprofile-bukrs,
           butxt    TYPE  zprofile-butxt,
           ort01    TYPE  zprofile-ort01,
           address2 TYPE  zprofile-address2,
           city1    TYPE  zprofile-city1,
           po_box   TYPE  zprofile-po_box,
           land1    TYPE  zprofile-land1,
           zcode    TYPE  zprofile-zcode,
           zsign    TYPE  zprofile-zsign,
           zdesg    TYPE  zprofile-zdesg,
           zort01   TYPE  zprofile-zort01,
           zaddress2 TYPE  zprofile-zaddress2,
           zland1   TYPE  zprofile-zland1,
           zcity1   TYPE  zprofile-zcity1,
           zpo_box  TYPE  zprofile-zpo_box,
           ztel     TYPE  zprofile-ztel,
           zemail   TYPE  zprofile-zemail,
        END OF t_zprofile,

        BEGIN OF t_zdfaph,
           zapno    TYPE  zdfaph-zapno,
           bukrs    TYPE  zdfaph-bukrs,
           zfobusd  TYPE  zdfaph-zfobusd,
           zfobinr  TYPE  zdfaph-zfobinr,
           zcifusd  TYPE  zdfaph-zcifusd,
           zcifinr  TYPE  zdfaph-zcifinr,
           zvaladd  TYPE  zdfaph-zvaladd,
           zfee     TYPE  zdfaph-zfee,
           zddno    TYPE  zdfaph-zddno,
           zddat    TYPE  zdfaph-zddat,
           zissue   TYPE  zdfaph-zissue,
           zport    TYPE  zdfaph-zport,
           zsion    TYPE  zdfaph-zsion,
        END OF t_zdfaph,

        BEGIN OF t_zdfaphi,
           zapno    TYPE  zdfaphi-zapno,
           bukrs    TYPE  zdfaphi-bukrs,
           posnr    TYPE  zdfaphi-posnr,
           maktx    TYPE  zdfaphi-maktx,
           fkimg    TYPE  zdfaphi-fkimg,
           zmeins   TYPE  zdfaphi-zmeins,
           zfobinr  TYPE  zdfaphi-zfobinr,
           zfobusd  TYPE  zdfaphi-zfobusd,
        END OF t_zdfaphi,

        BEGIN OF t_zdfapi,
           zapno    TYPE  zdfapi-zapno,
           bukrs    TYPE  zdfapi-bukrs,
           maktx    TYPE  zdfapi-maktx,
           fkimg    TYPE  zdfapi-fkimg,
           zmeins   TYPE  zdfapi-zmeins,
        END OF t_zdfapi,

        BEGIN OF t_zmmast,
           maktx    TYPE  zmmast-maktx,
           zcpid    TYPE  zmmast-zcpid,
        END OF t_zmmast,

        BEGIN OF t_zapno,
           zapno    TYPE      zdfaph-zapno,
           zdate    TYPE      zdfaph-zdate,
           zfobusd  TYPE      zdfaph-zfobusd,
        END OF t_zapno.

*----------------------------------------------------------------------*
*  Internal Tables Declaration                                         *
*----------------------------------------------------------------------*
DATA : i_zprofile   TYPE  STANDARD TABLE OF t_zprofile,
       i_zdfaph     TYPE  STANDARD TABLE OF t_zdfaph,
       i_zdfaphi    TYPE  STANDARD TABLE OF t_zdfaphi,
       i_zdfapi     TYPE  STANDARD TABLE OF t_zdfapi,
       i_zmmast     TYPE  STANDARD TABLE OF t_zmmast,
       i_zmmast1    TYPE  STANDARD TABLE OF t_zmmast,
       i_zapno      TYPE  TABLE OF t_zapno,
       i_final1     TYPE  STANDARD TABLE OF zdfrc_cr1,
       i_final      TYPE  STANDARD TABLE OF zdfrc_cr.

*----------------------------------------------------------------------*
*  Workarea Declarations                                               *
*----------------------------------------------------------------------*
DATA : wa_zprofile  TYPE  t_zprofile,
       wa_zdfaph    TYPE  t_zdfaph,
       wa_zdfaphi   TYPE  t_zdfaphi,
       wa_zdfapi    TYPE  t_zdfapi,
       wa_zmmast    TYPE  t_zmmast,
       wa_zmmast1   TYPE  t_zmmast,
       wa_final1    TYPE  zdfrc_cr1,
       wa_final     TYPE  zdfrc_cr.

*---------------------------------------------------------------------*
* DECLARATION OF GLOBAL DATA                                          *
*---------------------------------------------------------------------*
DATA: v_fm_name   TYPE   RS38L_FNAM,
      W_REPID     TYPE   sy-repid,
      P_REPID     TYPE   tdsfname VALUE 'Z_DFRC_CR',
      w_dynnr     LIKE   sy-dynnr.
DATA : v_zapno    TYPE   zdfaph-zapno.
DATA : v_bukrs    TYPE   zdfaph-bukrs.
*----------------------------------------------------------------------*
*  Selection Screen                                                    *
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
   PARAMETERS: p_bukrs LIKE zdfaph-bukrs OBLIGATORY.
   PARAMETERS: p_zapno LIKE zdfaph-zapno OBLIGATORY.
SELECTION-SCREEN END OF BLOCK blk.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_zapno.
   w_repid = sy-repid.
   w_dynnr = sy-dynnr.
   SELECT zapno
          zdate
          zfobusd
     FROM zdfaph
     INTO CORRESPONDING FIELDS OF TABLE i_zapno.

*  Function Module
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZAPNO'
      dynpprog     = w_repid
      dynpnr       = w_dynnr
      dynprofield  = 'P_ZAPNO'
      window_title = 'Select Specification'
      value_org    = 'S'
    TABLES
      value_tab    = I_zapno.
  IF sy-subrc <> 0.
  ENDIF.

  AT SELECTION-SCREEN ON p_bukrs.
  CLEAR v_bukrs.
     SELECT SINGLE bukrs
              FROM zdfaph
              INTO v_bukrs
             WHERE bukrs = p_bukrs.
     IF v_bukrs IS INITIAL.
        MESSAGE 'Enter a valid Company Code' TYPE 'E'.
     ENDIF.

  AT SELECTION-SCREEN ON p_zapno.
  CLEAR v_zapno.
     SELECT SINGLE zapno
              FROM zdfaph
              INTO v_zapno
             WHERE zapno = p_zapno.
     IF v_zapno IS INITIAL.
        MESSAGE 'Enter a valid Application Number' TYPE 'E'.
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

  SELECT zapno
         bukrs
         zfobusd
         zfobinr
         zcifusd
         zcifinr
         zvaladd
         zfee
         zddno
         zddat
         zissue
         zport
         zsion
    FROM zdfaph
    INTO CORRESPONDING FIELDS OF TABLE i_zdfaph
   WHERE bukrs = p_bukrs
     AND zapno = p_zapno.
  IF sy-subrc IS INITIAL.
     SELECT bukrs
            butxt
            ort01
            address2
            city1
            po_box
            land1
            zcode
            zsign
            zdesg
            zort01
            zaddress2
            zland1
            zcity1
            zpo_box
            ztel
            zemail
       FROM zprofile
       INTO CORRESPONDING FIELDS OF TABLE i_zprofile
        FOR ALL ENTRIES IN i_zdfaph
      WHERE bukrs = i_zdfaph-bukrs.

      SELECT zapno
             bukrs
             posnr
             maktx
             fkimg
             zmeins
             zfobinr
             zfobusd
        FROM zdfaphi
        INTO CORRESPONDING FIELDS OF TABLE i_zdfaphi
         FOR ALL ENTRIES IN i_zdfaph
       WHERE zapno = i_zdfaph-zapno
         AND bukrs = i_zdfaph-bukrs.
      IF NOT i_zdfaphi IS INITIAL.
         SELECT maktx
                zcpid
           FROM zmmast
           INTO CORRESPONDING FIELDS OF TABLE i_zmmast
            FOR ALL ENTRIES IN i_zdfaphi
          WHERE maktx = i_zdfaphi-maktx.
      ENDIF.
      SELECT zapno
             bukrs
             maktx
             fkimg
             zmeins
        FROM zdfapi
        INTO CORRESPONDING FIELDS OF TABLE i_zdfapi
         FOR ALL ENTRIES IN i_zdfaph
       WHERE zapno = i_zdfaph-zapno
         AND bukrs = i_zdfaph-bukrs.
      IF NOT i_zdfapi IS INITIAL.
         SELECT maktx
                zcpid
           FROM zmmast
           INTO CORRESPONDING FIELDS OF TABLE i_zmmast1
            FOR ALL ENTRIES IN i_zdfapi
          WHERE maktx = i_zdfapi-maktx.
      ENDIF.
  ENDIF.


LOOP AT i_zdfaphi INTO wa_zdfaphi.
   READ TABLE i_zprofile INTO wa_zprofile WITH KEY
                                     bukrs = wa_zdfaphi-bukrs.
   IF sy-subrc IS INITIAL.
      MOVE wa_zprofile-butxt TO wa_final-butxt.
      MOVE wa_zprofile-ort01 TO wa_final-ort01.
      MOVE wa_zprofile-address2 TO wa_final-add2.
      MOVE wa_zprofile-city1 TO wa_final-city1.
      MOVE wa_zprofile-po_box TO wa_final-po_box.
      MOVE wa_zprofile-land1 TO wa_final-land1.
      MOVE wa_zprofile-zcode TO wa_final-zcode.
      MOVE wa_zprofile-zsign TO wa_final-zsign.
      MOVE wa_zprofile-zdesg TO wa_final-zdesg.
      MOVE wa_zprofile-zort01 TO wa_final-zort01.
      MOVE wa_zprofile-zaddress2 TO wa_final-zadd2.
      MOVE wa_zprofile-zland1 TO wa_final-zland1.
      MOVE wa_zprofile-zcity1 TO wa_final-zcity1.
      MOVE wa_zprofile-zpo_box TO wa_final-zpo_box.
      MOVE wa_zprofile-zemail  TO wa_final-zemail.
      MOVE wa_zprofile-ztel TO wa_final-ztel.
   ENDIF.
   READ TABLE i_zmmast INTO wa_zmmast WITH KEY
                                 maktx = wa_zdfaphi-maktx.
   IF sy-subrc IS INITIAL.
      MOVE wa_zmmast-zcpid TO wa_final-zcpid.
   ENDIF.
   READ TABLE i_zdfaph INTO wa_zdfaph WITH KEY
                                     bukrs = wa_zdfaphi-bukrs
                                     zapno = wa_zdfaphi-zapno.
   IF sy-subrc IS INITIAL.
      MOVE wa_zdfaph-zapno   TO wa_final-zapno.
      MOVE wa_zdfaph-bukrs   TO wa_final-bukrs.
      MOVE wa_zdfaph-zfobusd TO wa_final-zhfobusd.
      MOVE wa_zdfaph-zfobinr TO wa_final-zhfobinr.
      MOVE wa_zdfaph-zcifusd TO wa_final-zcifusd.
      MOVE wa_zdfaph-zcifinr TO wa_final-zcifinr.
      MOVE wa_zdfaph-zvaladd TO wa_final-zvaladd.
      MOVE wa_zdfaph-zfee    TO wa_final-zfee.
      MOVE wa_zdfaph-zddno   TO wa_final-zddno.
      MOVE wa_zdfaph-zddat   TO wa_final-zddat.
      MOVE wa_zdfaph-zissue  TO wa_final-zissue.
      MOVE wa_zdfaph-zport   TO wa_final-zport.
      MOVE wa_zdfaph-zsion   TO wa_final-zsion.
   ENDIF.

   MOVE wa_zdfaphi-posnr  TO wa_final-posnr.
   MOVE wa_zdfaphi-maktx  TO wa_final-maktx.
   MOVE wa_zdfaphi-fkimg  TO wa_final-fkimg.
   MOVE wa_zdfaphi-zmeins TO wa_final-zmeins.
   MOVE wa_zdfaphi-zfobinr TO wa_final-zifobinr.
   MOVE wa_zdfaphi-zfobusd TO wa_final-zifobusd.

   APPEND wa_final TO i_final.
   CLEAR wa_final.
   CLEAR wa_zdfaphi.
   CLEAR wa_zdfaph.
   CLEAR wa_zprofile.
ENDLOOP.

LOOP AT i_zdfapi INTO wa_zdfapi.
   READ TABLE i_zmmast1 INTO wa_zmmast1 WITH KEY
                                 maktx = wa_zdfapi-maktx.
   IF sy-subrc IS INITIAL.
      MOVE wa_zmmast1-zcpid TO wa_final1-zcpid.
   ENDIF.
   MOVE wa_zdfapi-maktx  TO wa_final1-maktx.
   MOVE wa_zdfapi-fkimg  TO wa_final1-fkimg.
   MOVE wa_zdfapi-zmeins TO wa_final1-zmeins.

   APPEND wa_final1 TO i_final1.
   CLEAR wa_final1.
   CLEAR wa_zdfapi.
ENDLOOP.

ENDFORM.

*--------------------------------------------------------------------*
*  FORM form_display                                                 *
*--------------------------------------------------------------------*
FORM form_display.
*--Calling the Function Module which will return the Function Module
*--Name of the Smartform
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

*--Calling the Function Module Generated by the Smartform

CALL FUNCTION V_FM_NAME
* EXPORTING
*   ARCHIVE_INDEX              =
*   ARCHIVE_INDEX_TAB          =
*   ARCHIVE_PARAMETERS         =
*   CONTROL_PARAMETERS         =
*   MAIL_APPL_OBJ              =
*   MAIL_RECIPIENT             =
*   MAIL_SENDER                =
*   OUTPUT_OPTIONS             =
*   USER_SETTINGS              = 'X'
* IMPORTING
*   DOCUMENT_OUTPUT_INFO       =
*   JOB_OUTPUT_INFO            =
*   JOB_OUTPUT_OPTIONS         =
  TABLES
    i_final                    =  i_final
    i_final1                   =  i_final1
* EXCEPTIONS
*   FORMATTING_ERROR           = 1
*   INTERNAL_ERROR             = 2
*   SEND_ERROR                 = 3
*   USER_CANCELED              = 4
*   OTHERS                     = 5
          .
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.
ENDFORM.
