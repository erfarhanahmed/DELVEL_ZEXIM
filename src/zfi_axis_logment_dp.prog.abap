*&---------------------------------------------------------------------*
*& Report  ZFI_AXIS_LOGMENT_DP
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZFI_AXIS_LOGMENT_DP.

TABLES:VBRK.

DATA:  L_FM_NAME          TYPE RS38L_FNAM VALUE IS INITIAL,
       CONTROL            TYPE SSFCTRLOP,
       ARCHIVE_PARAMETERS TYPE ARC_PARAMS,
       OUTPUT_OPTIONS     TYPE SSFCOMPOP,
       PRINTER            TYPE SSFCOMPOP-TDDEST.
DATA:v_fmname   TYPE rs38l_fnam.
PARAMETERS:P_VBELN TYPE VBRK-VBELN MATCHCODE OBJECT ZLODGEMENT_SH OBLIGATORY,
            credacc type char30 DEFAULT '911020044126091 / 004010300021395 ' LOWER CASE,
            advpay  type char20 DEFAULT '1394FIR201921' LOWER CASE,
            bankadd  type string LOWER CASE,
            inst type string LOWER CASE.
*           LOD TYPE CHAR255 LOWER CASE,
*           PLIST_D TYPE CHAR30 LOWER CASE,
*           CORI  TYPE CHAR30 LOWER CASE,
*           GSP  TYPE CHAR30 LOWER CASE,
*           INSP  TYPE CHAR30 LOWER CASE,
*           INSAU TYPE CHAR30 LOWER CASE,
*           draft type char30 LOWER CASE,
*           BANK  TYPE CHAR30 LOWER CASE,
*           ECGC   TYPE CHAR30 LOWER CASE.
START-OF-SELECTION.

*FORM entry USING return_code us_screen.

*  P_VBELN = NAST-OBJKY.

    CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname = 'ZSF_AXIS_LODGEMENT'   "'ZFI_AXIS_LOGMENT
    IMPORTING
      fm_name  = v_fmname.

  CALL FUNCTION   v_fmname
    EXPORTING
      LV_VBELN     = p_vbeln
      credaccno    = credacc
      advpayref    = advpay
      bankadd     = bankadd
      inst        =  inst

*      TABLES
.

 IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
