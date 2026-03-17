*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT2_3002_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  modify_description  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_description INPUT.
  zinvdet-value = zinvdet-rate * zinvdet-fkimg.
  MODIFY i_invdet FROM zinvdet INDEX zinvtab-current_line.
ENDMODULE.                 " modify_description  INPUT
*&---------------------------------------------------------------------*
*&      Module  DO_PAI  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE do_pai INPUT.
  DATA : v_temp TYPE c.
  IF rad1 = 'X'.
    zadvmuth-zpsel = 'D'.
  ELSEIF rad2 = 'X'.
    zadvmuth-zpsel = 'C'.
  ELSEIF rad3 = 'X'.
    zadvmuth-zpsel = 'T'.
  ENDIF.


  LOOP AT i_advitm INTO wa_advitm.
    IF wa_advitm-alt_value IS NOT INITIAL.
      v_modinvamt = v_modinvamt + wa_advitm-alt_value.
      v_temp = 'X'.
    ELSE.
      v_modinvamt = v_modinvamt + wa_advitm-bill_value.
    ENDIF.
  ENDLOOP.

  CLEAR zadvmuth1-modinvamt.
  IF v_temp = 'X'.
    zadvmuth1-modinvamt = v_modinvamt.
    CLEAR v_temp.
  ENDIF.
  CLEAR v_modinvamt.

ENDMODULE.                 " DO_PAI  INPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_TC  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_tc INPUT.
  IF wa_advitm-vbeln IS NOT INITIAL AND wa_advitm-posnr IS NOT INITIAL.
*    v_modinvamt = v_modinvamt + wa_advitm-alt_value.
    wa_advitm-tarwt = wa_advitm-brgew - wa_advitm-ntgew.
    wa_advitm-alt_value = wa_advitm-alt_price * wa_advitm-fkimg.
    MODIFY i_advitm FROM wa_advitm INDEX zinvtab-current_line.
  ENDIF.
ENDMODULE.                 " MODIFY_TC  INPUT
*&---------------------------------------------------------------------*
*&      Module  CHECK_WT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_wt INPUT.
  IF wa_advitm-vbeln IS NOT INITIAL AND wa_advitm-posnr IS NOT INITIAL.
    IF wa_advitm-brgew IS NOT INITIAL AND wa_advitm-ntgew IS INITIAL.
      MESSAGE 'Enter Net Weight' TYPE 'E'.
    ENDIF.
    IF wa_advitm-brgew IS INITIAL AND wa_advitm-ntgew IS NOT INITIAL.
      MESSAGE 'Enter Gross Weight' TYPE 'E'.
    ENDIF.
    IF wa_advitm-brgew IS NOT INITIAL AND wa_advitm-ntgew IS NOT INITIAL.
      IF ( wa_advitm-brgew GE wa_advitm-ntgew ).
        wa_advitm-tarwt = wa_advitm-brgew - wa_advitm-ntgew.
      ELSE.
        MESSAGE 'Gross Weight is lesser than Net Weight' TYPE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.

ENDMODULE.                 " CHECK_WT  INPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_BACKDATA  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_backdata INPUT.
  MOVE: rate_dec5 TO wa_advitm-bill_price,
        value_dec5 TO wa_advitm-bill_value.
ENDMODULE.                 " MOVE_BACKDATA  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_fetch_lc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_fetch_lc INPUT.
  DATA: temp_kunnr TYPE kunnr.



  MOVE: zadvmuth1-fdnum TO v_lcnum.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = v_lcnum
    IMPORTING
      output = v_lcnum.

  READ TABLE i_partner INTO wa_partner WITH KEY vbeln = zadvmuth-vbeln
                                parvw = 'RE'.
  IF sy-subrc = 0.
    MOVE: wa_partner-kunnr TO temp_kunnr.
  ENDIF.
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth1-fdnum
    IMPORTING
      output = zadvmuth1-fdnum.

  SELECT SINGLE lcnum
                axdat
                aidat
                wrtak
               waers
         FROM akkp
         INTO wa_akkp
         WHERE lcnum = zadvmuth1-fdnum
         AND kunnr = temp_kunnr.


  IF sy-subrc NE 0.
    MESSAGE 'Check LC number' TYPE 'E'.
  ELSE.
    SELECT SINGLE baanr
           FROM akkb
           INTO zadvmuth1-lcno
           WHERE lcnum = zadvmuth1-fdnum.
    zadvmuth1-lcvdt = wa_akkp-axdat+0(8).
    zadvmuth1-lcodt = wa_akkp-aidat+0(8).
    PERFORM get_lc_details.
  ENDIF.
ENDMODULE.                 " check_fetch_lc  INPUT
