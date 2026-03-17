data: i_anla    TYPE STANDARD TABLE OF t_anla,
      i_anlz    TYPE STANDARD TABLE OF t_anlz,
      wa_anla   TYPE t_anla,
      wa_anlz   TYPE t_anlz.

FIELD-SYMBOLS: <fs_anla> type t_anla.
*Fetch data from ANLA
SELECT
bukrs
anln1
anln2
anlkl
aktiv
invnr
txt50
FROM anla
INTO TABLE i_anla
FOR ALL ENTRIES IN i_anln1
WHERE bukrs = '1000'
AND   anln1 = i_anln1-low.
IF sy-subrc = 0.
*Fetch data from ANLZ
  SELECT
  bukrs
  anln1
  anln2
  kostl
  werks
  stort
  raumn
  FROM anlz
  INTO TABLE i_anlz
  FOR ALL ENTRIES IN i_anla
  WHERE bukrs = '1000'
  AND   anln1 = i_anla-anln1
  AND   anln2 = i_anla-anln2.
  IF sy-subrc NE 0.
    REFRESH:i_anlz.
  ENDIF.

*Get Fiscal year in table I_ANLA
  LOOP AT i_anla ASSIGNING <fs_anla>.
*Get fiscal year
    CALL FUNCTION 'GET_CURRENT_YEAR'
      EXPORTING
        bukrs = '1000'
        date  = <fs_anla>-aktiv
      IMPORTING
        curry = <fs_anla>-gjahr.
  ENDLOOP.
SORT i_anla by anln2.
*Prepate final output
  LOOP AT i_anla INTO wa_anla.
    wa_output-anln1 = wa_anla-anln1.
    wa_output-anln2 = wa_anla-anln2.
    wa_output-txt50 = wa_anla-txt50.
    wa_output-invnr = wa_anla-invnr.
    wa_output-anlkl = wa_anla-anlkl.
    wa_output-aktiv = wa_anla-aktiv.

    CLEAR: wa_anlz.
    READ TABLE i_anlz INTO wa_anlz WITH KEY
    anln1 = wa_anla-anln1
    anln2 = wa_anla-anln2.
    IF sy-subrc = 0.
      wa_output-werks = wa_anlz-werks.
      wa_output-kostl = wa_anlz-kostl.
      wa_output-raumn = wa_anlz-raumn.
      wa_output-stort = wa_anlz-stort.
    ENDIF.
  SHIFT wa_output-anln1 LEFT DELETING LEADING '0'.
*  SHIFT wa_output-anln2 LEFT DELETING LEADING '0'.
  wa_output-anln2 = wa_output-anln2+3(1).
  SHIFT wa_output-anlkl  LEFT DELETING LEADING '0'.
  SHIFT wa_output-kostl  LEFT DELETING LEADING '0'.


CONCATENATE wa_output-anln1  wa_output-anln2 wa_output-txt50 wa_output-invnr  wa_output-anlkl
 wa_output-werks wa_output-kostl  INTO wa_output-V_QRCODE SEPARATED BY space.
  APPEND wa_output to i_output.
  ENDLOOP.
*  CONCATENATE LINES OF i_output
*INTO V_QRCODE SEPARATED BY cl_abap_char_utilities=>cr_lf.
ENDIF.
