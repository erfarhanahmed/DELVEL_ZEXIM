*&---------------------------------------------------------------------*
*&  Include           ZXMBCU07
*&---------------------------------------------------------------------*

DATA: wa_qamb TYPE qamb.

SELECT SINGLE * FROM qamb INTO wa_qamb
                WHERE mblnr = i_mseg-mblnr
                AND   mjahr = i_mseg-mjahr
                AND   zeile = i_mseg-zeile.
 if sy-subrc = 0.

 endif.
