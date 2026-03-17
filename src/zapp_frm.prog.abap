*&---------------------------------------------------------------------*
*& Report  ZAPP_FRM                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zapp_frm.

************************************************************************
* Program                : ZAPP_FRM                                    *
* Creation Date          : 12-MAY-2004                                 *
* Program Title          : Application Form for ADVL                   *
* Program Author         : Puneet Rambal                               *
* Program Type           : Form                                        *
************************************************************************
* Technical Specification:                                             *
* Unit Test Case         :                                             *
* Source Code Review     :                                             *
* Transport No.          : O03K900167                                  *
************************************************************************
* Program Description    : Application Form for ADVL                   *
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
TABLES : zadvmh,        " Advance Licence Header
         zaplant,       " Plants against the Appliction (Details)
         zprofile.      " Company Profile

*----------------------------------------------------------------------*
* DECLARATION OF TYPES                                                 *
*----------------------------------------------------------------------*
DATA: t_zadvmh   TYPE zadvmh,
      t_zprofile TYPE zprofile.

*----------------------------------------------------------------------*
* DECLARATION OF INTERNAL TABLES                                       *
*----------------------------------------------------------------------*

* INTERNAL TABLE FOR zaplant table
DATA: it_zaplant LIKE zaplant OCCURS 0 WITH HEADER LINE.

DATA: it_zplant LIKE zplant OCCURS 0 WITH HEADER LINE.

DATA: it_zadvmi LIKE zadvmi OCCURS 0 WITH HEADER LINE.

DATA: BEGIN OF izadvmh OCCURS 0,
        zapno LIKE zadvmh-zapno,
        zdate TYPE zadvmh-zdate,
        maktx TYPE makt-maktx,
        fkimg TYPE zadvmh-fkimg,
      END OF izadvmh.

*---------------------------------------------------------------------*
* DECLARATION OF WORK AREAS                                           *
*---------------------------------------------------------------------*

*---------------------------------------------------------------------*
* DECLARATION OF GLOBAL DATA                                          *
*---------------------------------------------------------------------*
DATA: w_fm_name  TYPE rs38l_fnam,
      w_formname TYPE tdsfname,
      progname   TYPE sy-repid,
      dynnum     TYPE sy-dynnr.

*--------------------------------------------------------------------*
* DECLARATION OF SELECTION SCREEN                                    *
*--------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.

PARAMETERS: p_bukrs LIKE zadvmh-bukrs MEMORY ID comp,
            p_zapno LIKE zadvmh-zapno.

SELECTION-SCREEN END OF BLOCK blk.

*--------------------------------------------------------------------*
* AT SELECTION SCREEN event  (for F4 HELP)                           *
*--------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_zapno.
  PERFORM application_no_help.

*--------------------------------------------------------------------*
* AT SELECTION SCREEN event                                          *
*--------------------------------------------------------------------*
AT SELECTION-SCREEN.

  SELECT SINGLE * FROM zadvmh INTO t_zadvmh
                              WHERE bukrs EQ p_bukrs
                              AND   zapno EQ p_zapno
                              and   ZLITY eq 'ADVL'.

  IF sy-subrc NE 0.

    MESSAGE e036(zems) WITH 'No Data Found for the Selection Criteria'.

  ENDIF.  " if sy-subrc ne 0.

*--------------------------------------------------------------------*
* START OF SELECTION event                                           *
*--------------------------------------------------------------------*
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

*&---------------------------------------------------------------------*
*&      Form  get_data
*&---------------------------------------------------------------------*
*       for getting data from various tables
*----------------------------------------------------------------------*
*       No Formal Parameters
*----------------------------------------------------------------------*
FORM get_data.

* getting the company profile details
  SELECT SINGLE * FROM zprofile INTO t_zprofile
                                WHERE bukrs EQ p_bukrs.

* getting the plant details
  SELECT * FROM zaplant INTO TABLE it_zaplant
                                WHERE bukrs EQ p_bukrs
                                AND   zapno EQ p_zapno.

* getting the all plant details against the application & company code
  SELECT * FROM zplant INTO TABLE it_zplant
                FOR ALL ENTRIES IN it_zaplant
                                WHERE werks EQ it_zaplant-werks.

* getting the item details from ZADVMI table
  SELECT * FROM zadvmi INTO TABLE it_zadvmi
                                WHERE bukrs EQ p_bukrs
                                AND   zapno EQ p_zapno.

ENDFORM.                    " get_data
*&---------------------------------------------------------------------*
*&      Form  form_display
*&---------------------------------------------------------------------*
*       to pass the data to the smartforms layout
*----------------------------------------------------------------------*
*       no formal parameters
*----------------------------------------------------------------------*
FORM form_display.

  MOVE text-002 TO w_formname.      "ZAPP_FRM form name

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
      t_zadvmh         = t_zadvmh
      t_zprofile       = t_zprofile
    TABLES
      it_zplant        = it_zplant
      it_zadvmi        = it_zadvmi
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

ENDFORM.                    " form_display
*&---------------------------------------------------------------------*
*&      Form  application_no_HELP
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*       for F4 help
*----------------------------------------------------------------------*
FORM application_no_help.

  SELECT zapno
         ZDATE
         MAKTX
         FKIMG
    FROM zadvmh
    INTO TABLE izadvmh.

  progname = sy-repid.
  dynnum = sy-dynnr.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield    = 'ZAPNO'
      dynpprog    = progname
      dynpnr      = dynnum
      dynprofield = 'P_ZAPNO'
      value_org   = 'S'
    TABLES
      value_tab   = izadvmh.


ENDFORM.                    " application_no_HELP
