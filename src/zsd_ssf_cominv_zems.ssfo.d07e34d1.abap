*BREAK pmg-bp.


*---Getting the Product No and DEPB No based on Material Number

SELECT SINGLE maktx FROM makt INTO v_mat1 WHERE matnr = wa_vbrp-matnr
                                    AND  spras = sy-langu.

CLEAR : w_zadvitm.

READ TABLE i_zadvitm INTO w_zadvitm
                     WITH KEY vbeln = wa_vbrp-vbeln
                              matnr = wa_vbrp-matnr
                              posnr = '10'.

*****Added on 21/06
IF w_zadvitm-arktx IS INITIAL.
  IF wa_final-maktx IS NOT INITIAL.
    w_zadvitm-arktx = wa_final-maktx.
  ENDIF.
ENDIF.
IF w_zadvitm-arktx NE lv_arktx.
  flag_t = 'X' .
  lv_arktx = w_zadvitm-arktx.
ENDIF.
******









