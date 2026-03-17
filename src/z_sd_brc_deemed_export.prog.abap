*&---------------------------------------------------------------------*
*& Report  Z_SD_BRC_DEEMED_EXPORT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_sd_brc_deemed_export.

*--For Tables Declaration
TABLES : vbrk,zadvmuth.

*--For Varaible Declaration
DATA : v_formname TYPE tdsfname,
       v_fm_name  TYPE rs38l_fnam,
       v_var TYPE i,
       v_var1 TYPE i,

       control_parameters TYPE ssfctrlop.

DATA :  out_opt   TYPE ssfcompop.
*--For Selection Screen
SELECTION-SCREEN : BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
PARAMETERS       : vbeln LIKE vbrk-vbeln OBLIGATORY,
*                   p_text TYPE zarktx OBLIGATORY,
                   p_text1(10) OBLIGATORY.
SELECTION-SCREEN : END OF BLOCK b1.

*SELECTION-SCREEN : BEGIN OF BLOCK b2 WITH FRAME TITLE text-002.
*PARAMETERS       : c1 AS CHECKBOX.
*SELECTION-SCREEN : END OF BLOCK b2.

*--For Initialization.
INITIALIZATION.
  v_formname = text-003.
  out_opt-tddest = 'LP04'.
*--For at selection screen on
AT SELECTION-SCREEN ON vbeln.
  SELECT SINGLE *
    FROM zadvmuth
    WHERE vbeln EQ vbeln.
  IF sy-subrc IS NOT INITIAL.
    MESSAGE e001(zsd).
  ENDIF.

*--For start of selection
START-OF-SELECTION.

*--For Process data.
  PERFORM get_data.

*--For calling form
  PERFORM call_form.
*&---------------------------------------------------------------------*
*&      Form  CALL_FORM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM call_form .

  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = v_formname
    IMPORTING
      fm_name            = v_fm_name
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  CALL FUNCTION v_fm_name     "'/1BCDWB/SF00000055'
    EXPORTING
     control_parameters         = control_parameters
      vbeln                      = vbeln
      v_text1                    = p_text1
      v_var                      = v_var
   EXCEPTIONS
     formatting_error           = 1
     internal_error             = 2
     send_error                 = 3
     user_canceled              = 4
     OTHERS                     = 5
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
ENDFORM.                    " CALL_FORM
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .

*  IF c1 EQ 'X'.
*    v_var = 2.
*  ELSE.
  v_var = 1.
*  ENDIF.

ENDFORM.                    " GET_DATA
