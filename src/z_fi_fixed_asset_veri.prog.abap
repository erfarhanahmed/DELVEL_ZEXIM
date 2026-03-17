*&---------------------------------------------------------------------*
*& Report  Z_FI_FIXED_ASSET_VERI
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT z_fi_fixed_asset_veri.
************************************************************************
*                     Types Decalaration                               *
************************************************************************
TYPES:BEGIN OF t_anla,
  anln1 TYPE anla-anln1,
END OF t_anla.


data: V_QRCODE type string.
************************************************************************
*                      Data Decalaration                               *
************************************************************************
DATA: i_anla   TYPE STANDARD TABLE OF t_anla,
      i_anln1  TYPE STANDARD TABLE OF zst_anln1,
      wa_anln1 TYPE zst_anln1,
      wa_anla  TYPE t_anla,
      v_anln1  TYPE anla-anln1,
      v_fname  TYPE rs38l_fnam,
      wa_sfctr TYPE ssfctrlop,
      wa_sfcom TYPE ssfcompop.

************************************************************************
*                     Constt Decalaration                              *
************************************************************************
CONSTANTS:k_form_name TYPE tdsfname VALUE 'Z_SSF_FIX_ASSET_VERI',
          k_i         TYPE char1    VALUE 'I',
          k_eq        TYPE char2    VALUE 'EQ'.

************************************************************************
*                       Selection screen                               *
************************************************************************
SELECTION-SCREEN:BEGIN OF BLOCK b1.
*Asset Number
SELECT-OPTIONS: s_anln1 FOR v_anln1.

*Test mode
PARAMETERS:p_test AS CHECKBOX.
SELECTION-SCREEN:END OF BLOCK b1.
************************************************************************
*                       Start of selection                             *
************************************************************************
START-OF-SELECTION.
*Fetch data from ANLA
  SELECT anln1
  FROM anla
  INTO TABLE i_anla
  WHERE bukrs = '1000'
  AND   anln1 IN s_anln1.
  IF sy-subrc NE 0.
    MESSAGE 'No data found for the selection criteira' TYPE k_i.

  ELSE.

    CLEAR:wa_anln1.
    wa_anln1-sign = k_i.
    wa_anln1-opti = k_eq.
*Prepare ranges table
    LOOP AT i_anla INTO wa_anla.
      wa_anln1-low = wa_anla-anln1.
      APPEND wa_anln1 TO i_anln1.
    ENDLOOP.
      CONCATENATE LINES OF i_anln1
INTO V_QRCODE SEPARATED BY cl_abap_char_utilities=>cr_lf.




*Get function module name from SMARTFORM
    CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
      EXPORTING
        formname           = k_form_name
      IMPORTING
        fm_name            = v_fname
      EXCEPTIONS
        no_form            = 1
        no_function_module = 2
        OTHERS             = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

*Disable print preview pop-up
    IF p_test IS INITIAL.
      wa_sfcom-tddest    = sy-pdest.
      wa_sfctr-preview   = 'X'.
      wa_sfctr-no_dialog = 'X'.
    ENDIF.

*Call function module for SMARTFORM
    CALL FUNCTION v_fname
      EXPORTING
        control_parameters = wa_sfctr
        output_options     = wa_sfcom
      TABLES
        i_anln1            = i_anln1
      EXCEPTIONS
        formatting_error   = 1
        internal_error     = 2
        send_error         = 3
        user_canceled      = 4
        OTHERS             = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDIF.
