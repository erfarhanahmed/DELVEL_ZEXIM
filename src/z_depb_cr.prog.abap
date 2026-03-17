*&---------------------------------------------------------------------*
*& Report  Z_DEPB_CR                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  Z_DEPB_CR .

************************************************************************
* Program                : Z_DEPB_CR                                   *
* Creation Date          : 12-AUG-2004                                 *
* Program Title          : Application Form for DEPB licence create    *
* Program Author         : Rajeswara Rao                               *
* Program Type           : Form                                        *
************************************************************************
* Technical Specification:                                             *
* Unit Test Case         :                                             *
* Source Code Review     :                                             *
* Transport No.          :                                             *
************************************************************************
* Program Description    : Application Form for DEPB Licence Create    *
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
         zdepbaph,
         zdepbapi.

*----------------------------------------------------------------------*
*  Types Declaration
*----------------------------------------------------------------------*
*--For Company Profile and Authorized person Information
TYPES : BEGIN OF t_zprofile,
           bukrs    TYPE  zprofile-bukrs,  " Company Code
           butxt    TYPE  zprofile-butxt,  " Company Name
           ort01    TYPE  zprofile-ort01,  " Address1
           address2 TYPE  zprofile-ADDRESS2," Address2
           city1    TYPE  zprofile-city1,  " City
           po_box   TYPE  zprofile-po_box, " Post Box
           land1    TYPE  zprofile-land1,  " Country Code
           zcode    TYPE  zprofile-zcode,  " IMP, EXP Code No.
           zsign    TYPE  zprofile-zsign,  " Authorized Signatory
           zdesg    TYPE  zprofile-zdesg,  " Designation
           zort01   TYPE  zprofile-zort01, " Address1
           zaddress2 TYPE  zprofile-ADDRESS2," Address2
           zland1   TYPE  zprofile-zland1, " Country
           zcity1   TYPE  zprofile-zcity1, " City
           zpo_box  TYPE  zprofile-zpo_box," Post Box
           zemail   TYPE  zprofile-zemail, " Email Address
           ztel     TYPE  zprofile-ztel,   " Tel Number
        END OF t_zprofile,
*--Types for providing F4 Help
        BEGIN OF t_help,
           zapno    TYPE  zdepbaph-zapno,  " Application Number
           zdate    TYPE  zdepbaph-zdate,  " Date
           zfobusd  TYPE  zdepbaph-zfobusd," FOB Value in USD
        END OF t_help,
*--Types to Obtain DEPB Application Header Details
        BEGIN OF t_zdepbaph,
           bukrs    TYPE  zdepbaph-bukrs,  " Plant
           zapno    TYPE  zdepbaph-zapno,  " Application Number
           zflno    TYPE  zdepbaph-zflno,  " File No.
           zfldt    TYPE  zdepbaph-zfldt,  " File Date
           zfobusd  TYPE  zdepbaph-zfobusd," FOB Value in USD
           zdpent   TYPE  zdepbaph-zdpent, " DEPB entitlement
           zfee     TYPE  zdepbaph-zfee,   " DD Amount
           zddno    TYPE  zdepbaph-zddno,  " DD number
           zddat    TYPE  zdepbaph-zddat,  " DD Date
           zissue   TYPE  zdepbaph-zissue, " Isuued by
           zport    TYPE  zdepbaph-zport,  " Port Description
           ztrans   TYPE  zdepbaph-ztrans, " Transferable
        END OF t_zdepbaph,
*--Types to Obtain DEPB Application Item Details
        BEGIN OF t_zdepbapi,
           bukrs    TYPE  zdepbapi-bukrs,  " Compant Code
           zapno    TYPE  zdepbapi-zapno,  " Application No
           zsbno    TYPE  zdepbapi-zsbno,  " Ship bill no
           zsbdat   TYPE  zdepbapi-zsbdat, " 2
           zload    TYPE  zdepbapi-zload,      "2
           zeordt   TYPE  zdepbapi-zeordt,     "3
           zbrcno   TYPE  zdepbapi-zbrcno,     "4
           zbrcdt   TYPE  zdepbapi-zbrcdt,     "4
           vbeln    TYPE  zdepbapi-vbeln,      "5
           posnr    TYPE  zdepbapi-posnr,      "6
           zpdgrp   TYPE  zdepbapi-zpdgrp,     "7
           zdbsno   TYPE  zdepbapi-zdbsno,     "8
           maktx    TYPE  zdepbapi-maktx,      "9
           waers    TYPE  zdepbapi-waers,      "10
           zbfob    TYPE  zdepbapi-zbfob,      "11
           kurrf    TYPE  zdepbapi-kurrf,      "12
           zfobinr  TYPE  zdepbapi-zfobinr,    "13
           zvuom    TYPE  zdepbapi-zvuom,      "14
           fkimg    TYPE  zdepbapi-fkimg,      "15
           zvalcap  TYPE  zdepbapi-zvalcap,    "16
           zcapval  TYPE  zdepbapi-zcapval,    "18
           zdbrate  TYPE  zdepbapi-zdbrate,    "19
           zdpent   TYPE  zdepbapi-zdpent,     "20
           zcut     TYPE  zdepbapi-zcut,       "21
           zacent   TYPE  zdepbapi-zacent,     "22
           meins    TYPE  zdepbapi-meins,
        END OF t_zdepbapi.

*----------------------------------------------------------------------*
*  Internal Tables Declaration                                         *
*----------------------------------------------------------------------*
DATA : i_zprofile   TYPE  STANDARD TABLE OF t_zprofile,
       i_help       TYPE  TABLE OF t_help,
       i_zdepbaph   TYPE  STANDARD TABLE OF t_zdepbaph,
       i_zdepbapi   TYPE  STANDARD TABLE OF T_zdepbapi,
       i_final      TYPE  STANDARD TABLE OF zdepb_cr.

*----------------------------------------------------------------------*
*  Workarea Declarations                                               *
*----------------------------------------------------------------------*
DATA : wa_zprofile  TYPE  t_zprofile,
       wa_zdepbaph  TYPE  t_zdepbaph,
       wa_zdepbapi  TYPE  t_zdepbapi,
       wa_final     TYPE  zdepb_cr.

*---------------------------------------------------------------------*
* DECLARATION OF GLOBAL DATA                                          *
*---------------------------------------------------------------------*
DATA: v_fm_name   TYPE   RS38L_FNAM,
      W_REPID     TYPE   sy-repid,
      P_REPID     TYPE   tdsfname VALUE 'Z_DEPB_CR',
      w_dynnr     LIKE   sy-dynnr.
*-- For Field Validations in Selection Screen
DATA : v_zapno    TYPE   zdepbaph-zapno.
DATA : v_bukrs    TYPE   zdepbaph-bukrs.
*----------------------------------------------------------------------*
*  Selection Screen                                                    *
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
*--Compant Code
   PARAMETERS: p_bukrs LIKE zdepbaph-bukrs OBLIGATORY.
*--Application Number
   PARAMETERS: p_zapno LIKE zdepbaph-zapno OBLIGATORY.
SELECTION-SCREEN END OF BLOCK blk.

*--Obtaining the F4 Help fields
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_zapno.
*--Passing the program name and screen number
   w_repid = sy-repid.
   w_dynnr = sy-dynnr.
*--Obtaining data from zdepbaph
   SELECT zapno
          zdate
          zfobusd
     FROM zdepbaph
     INTO CORRESPONDING FIELDS OF TABLE i_help.

* Passing the Internal table to Function Module
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZAPNO'
      dynpprog     = w_repid
      dynpnr       = w_dynnr
      dynprofield  = 'P_ZAPNO'
      window_title = 'Select Specification'
      value_org    = 'S'
    TABLES
      value_tab    = i_help.
  IF sy-subrc <> 0.
  ENDIF.
*--Validating the Company Code field in Selection screen
  AT SELECTION-SCREEN ON p_bukrs.
  CLEAR v_bukrs.
     SELECT SINGLE bukrs
              FROM zdepbaph
              INTO v_bukrs
             WHERE bukrs = p_bukrs.
*--If not a valid company code
     IF v_bukrs IS INITIAL.
*--Displaying the error message
        MESSAGE 'Enter a valid Company Code' TYPE 'E'.
     ENDIF.
*--Validating the Application Number field in Selection screen
  AT SELECTION-SCREEN ON p_zapno.
  CLEAR v_zapno.
     SELECT SINGLE zapno
              FROM zdepbaph
              INTO v_zapno
             WHERE zapno = p_zapno.
*--If not a valid Application Number
     IF v_zapno IS INITIAL.
*--Displaying the error message
        MESSAGE 'Enter a valid Application Number' TYPE 'E'.
     ENDIF.
*--------------------------------------------------------------------*
* START-OF-SELECTION event                                             *
*--------------------------------------------------------------------*
START-OF-SELECTION.
  PERFORM get_data.
*--------------------------------------------------------------------*
* END-OF-SELECTION event                                             *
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
*--Obtaining the required details from zdepbaph table
*--into i_zdepbaph table based on the selection screen fields
  SELECT bukrs
         zapno
         zflno
         zfldt
         zfobusd
         zdpent
         zfee
         zddno
         zddat
         zissue
         zport
         ztrans
    FROM zdepbaph
    INTO CORRESPONDING FIELDS OF TABLE i_zdepbaph
   WHERE bukrs = p_bukrs
     AND zapno = p_zapno.

*-- IF i_zdepbaph is not empty
  IF NOT i_zdepbaph IS INITIAL.
*-- Obtaining required data from zprofile table
*-- into i_zprofile table for all company codes in i_zdepbaph.
     SELECT bukrs
            butxt
            ort01
            ADDRESS2
            city1
            po_box
            land1
            zcode
            zsign
            zdesg
            zort01
            zADDRESS2
            zland1
            zcity1
            zpo_box
            zemail
            ztel
       FROM zprofile
       INTO CORRESPONDING FIELDS OF TABLE i_zprofile
        FOR ALL ENTRIES IN i_zdepbaph
      WHERE bukrs = i_zdepbaph-bukrs.
*-- Obtaining the Item data from zdepbapi
*-- into i_zdepbapi for all BUKRS,ZAPNO in i_zdepbaph table
      SELECT bukrs
             zapno
             zsbno
             zsbdat
             zload
             zeordt
             zbrcno
             zbrcdt
             vbeln
             posnr
             zpdgrp
             zdbsno
             maktx
             waers
             zbfob
             kurrf
             zfobinr
             zvuom
             fkimg
             zvalcap
             zcapval
             zdbrate
             zdpent
             zcut
             zacent
             meins
        FROM zdepbapi
        INTO CORRESPONDING FIELDS OF TABLE i_zdepbapi
         FOR ALL ENTRIES IN i_zdepbaph
       WHERE bukrs = i_zdepbaph-bukrs
         AND zapno = i_zdepbaph-zapno.
  ENDIF.

*-- Passing the values of coresponding fields from
*-- i_zdepbaph, i_zdepbapi, i_zprofile to i_final
*-- which will be passes to SMART Form.

LOOP AT i_zdepbapi INTO wa_zdepbapi.
   READ TABLE i_zdepbaph INTO wa_zdepbaph WITH KEY
                                     bukrs = wa_zdepbapi-bukrs
                                     zapno = wa_zdepbapi-zapno.
   IF sy-subrc IS INITIAL.
       MOVE wa_zdepbaph-zflno    TO   wa_final-zflno.
       MOVE wa_zdepbaph-zfldt    TO   wa_final-zfldt.
       MOVE wa_zdepbaph-zfobusd  TO   wa_final-zfobusd.
       MOVE wa_zdepbaph-zdpent   TO   wa_final-zdpent.
       MOVE wa_zdepbaph-zfee     TO   wa_final-zfee.
       MOVE wa_zdepbaph-zddno    TO   wa_final-zddno.
       MOVE wa_zdepbaph-zddat    TO   wa_final-zddat.
       MOVE wa_zdepbaph-zissue   TO   wa_final-zissue.
       MOVE wa_zdepbaph-zport    TO   wa_final-zport.
       MOVE wa_zdepbaph-ztrans   TO   wa_final-ztrans.
       MOVE wa_zdepbaph-bukrs    TO   wa_final-bukrs.
       MOVE wa_zdepbaph-zapno    TO   wa_final-zapno.
       MOVE wa_zdepbapi-zsbno    TO   wa_final-zsbno.
       MOVE wa_zdepbapi-zsbdat   TO   wa_final-zsbdat.
       MOVE wa_zdepbapi-zload    TO   wa_final-zload.
       MOVE wa_zdepbapi-zeordt   TO   wa_final-zeordt.
       MOVE wa_zdepbapi-zbrcno   TO   wa_final-zbrcno.
       MOVE wa_zdepbapi-zbrcdt   TO   wa_final-zbrcdt.
       MOVE wa_zdepbapi-vbeln    TO   wa_final-vbeln.
       MOVE wa_zdepbapi-posnr    TO   wa_final-posnr.
       MOVE wa_zdepbapi-zpdgrp   TO   wa_final-zpdgrp.
       MOVE wa_zdepbapi-zdbsno   TO   wa_final-zdbsno.
       MOVE wa_zdepbapi-maktx    TO   wa_final-maktx.
       MOVE wa_zdepbapi-waers    TO   wa_final-waers.
       MOVE wa_zdepbapi-zbfob    TO   wa_final-zbfob.
       MOVE wa_zdepbapi-kurrf    TO   wa_final-kurrf.
       MOVE wa_zdepbapi-zfobinr  TO   wa_final-zfobinr.
       MOVE wa_zdepbapi-zvuom    TO   wa_final-zvuom.
       MOVE wa_zdepbapi-fkimg    TO   wa_final-fkimg.
       MOVE wa_zdepbapi-zvalcap  TO   wa_final-zvalcap.
       MOVE wa_zdepbapi-zcapval  TO   wa_final-zcapval.
       MOVE wa_zdepbapi-zdbrate  TO   wa_final-zdbrate.
       MOVE wa_zdepbapi-zdpent   TO   wa_final-zidpent.
       MOVE wa_zdepbapi-zcut     TO   wa_final-zcut.
       MOVE wa_zdepbapi-zacent   TO   wa_final-zacent.
       MOVE wa_zdepbapi-meins    TO   wa_final-meins.
   ENDIF.
   READ TABLE i_zprofile INTO wa_zprofile WITH KEY
                                       bukrs = wa_zdepbapi-bukrs.
   IF sy-subrc IS INITIAL.
       MOVE wa_zprofile-bukrs TO wa_final-bukrs.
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
       MOVE wa_zprofile-zemail TO wa_final-zemail.
       MOVE wa_zprofile-ztel   TO wa_final-ztel.
   ENDIF.
   APPEND wa_final TO i_final.
   CLEAR wa_final.
   CLEAR wa_zprofile.
   CLEAR wa_zdepbaph.
   CLEAR wa_zdepbapi.
ENDLOOP.

ENDFORM.

*--------------------------------------------------------------------*
*  FORM form_display                                                 *
*--------------------------------------------------------------------*
*  Getting the Function Module Name Generated By Smart Form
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
*--Calling the Smart form and Passing i_final table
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
    i_final                    = i_final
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
