*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_PUR_CR_3000_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_Actions_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module USER_Actions_3000 input.
case ok_code.
  when 'ENTER'.
    clear ok_code.
  when 'SAVE'.
    zdepbrvh-bukrs = v_bukrs.
    zdepbrvh-ZPURIND = 'X'.
    zdepbrvh-ZLITY = 'FMS'.
    insert zdepbrvh.
    if sy-subrc is initial.
       MESSAGE s068(ZEMS) WITH zdepbrvh-ZALNO.
       LEAVE TO SCREEN 0.
    endif.
  when 'CLEAR'.
    clear: ok_code,
           zdepbrvh.
  when 'BACK'.
    clear: ok_code,
           zdepbrvh.
    LEAVE TO SCREEN 0.

  when 'EXIT'.
    clear: ok_code,
           zdepbrvh.
    LEAVE TO SCREEN 0.
  when 'CANCEL'.
    clear: ok_code,
           zdepbrvh.
    LEAVE TO SCREEN 0.
endcase.
endmodule.                 " USER_Actions_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  exit_command  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module exit_command input.

 LEAVE TO SCREEN 0.

endmodule.                 " exit_command  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module licence_chk input.
 SELECT SINGLE zalno
          FROM zdepbrvh
          INTO zdepbrvh-zalno
         WHERE BUKRS = V_BUKRS
         AND   zalno EQ zdepbrvh-zalno
         AND   ZLITY EQ 'FMS'.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbrvh-zalno
    'There is a Licence with this Number..'.
  ENDIF.

endmodule.                 " licence_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  set_expiry_date  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module set_expiry_date input.
IF NOT zdepbrvh-zlsdt IS INITIAL .
*--if the licence is issued on 1st of the month..than last day
*--of the previous month should be used to caluculate the expirty
*--date
    IF zdepbrvh-zlsdt < zdepbrvh-zfldt.
      MESSAGE e037 WITH
      'Licence Cannot Be Before File Date'.
    ELSE.
      CLEAR v_lsdt.
      v_lsdt = zdepbrvh-zlsdt.
      IF v_lsdt+6(2) = '01'.
        v_lsdt+4(2) = v_lsdt+4(2) - 1.
        IF v_lsdt+4(2) = '11'.
          v_lsdt+2(2) = v_lsdt+2(2) - 1.
        ENDIF.
      ENDIF.

      CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
        EXPORTING
          v_date       = v_lsdt
          v_months     = '12'
        IMPORTING
          e_date       = zdepbrvh-zexdat
        EXCEPTIONS
          not_positive = 1
          OTHERS       = 2.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

    ENDIF.
  ENDIF.
endmodule.                 " set_expiry_date  INPUT
*&---------------------------------------------------------------------*
*&      Module  calc_prolos  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module calc_prolos input.

 zdepbrvh-ZPRLO = zdepbrvh-ZDEPBAMT - zdepbrvh-ZAMTPAID.

endmodule.                 " calc_prolos  INPUT

*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module EXIT input.
  CASE OK_CODE.
    WHEN 'EXIT'.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
  ENDCASE.
endmodule.                 " EXIT  INPUT
