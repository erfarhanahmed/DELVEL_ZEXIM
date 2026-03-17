*&---------------------------------------------------------------------*
*& Report  ZFI_AXIS_LOGMENT_DP
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZFI_SBI_COVERL_DP.

TABLES:VBRK.

DATA:  L_FM_NAME          TYPE RS38L_FNAM VALUE IS INITIAL,
       CONTROL            TYPE SSFCTRLOP,
       ARCHIVE_PARAMETERS TYPE ARC_PARAMS,
       OUTPUT_OPTIONS     TYPE SSFCOMPOP,
       PRINTER            TYPE SSFCOMPOP-TDDEST.
DATA:v_fmname   TYPE rs38l_fnam.
PARAMETERS:P_VBELN TYPE VBRK-VBELN MATCHCODE OBJECT ZLODGEMENT_SH,
           ADD TYPE STRING LOWER CASE.

START-OF-SELECTION.

*FORM entry USING return_code us_screen.

*  P_VBELN = NAST-OBJKY.

    CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname = 'ZFI_BANK_LODGEMENT1'
    IMPORTING
      fm_name  = v_fmname.

  CALL FUNCTION   v_fmname
    EXPORTING
      LV_VBELN     = p_vbeln
      ADD          = ADD
*      TABLES
.

 IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
