*BREAK-POINT.

IF LV_TCSPER11 IS NOT INITIAL.
  v_lasttot = v_lasttot + LV_TCSPER11.
ELSE.
  v_lasttot = v_lasttot + lv_tcsamt.
ENDIF.

DATA : v_amt_words1(130) TYPE c.
CALL FUNCTION 'HR_IN_CHG_INR_WRDS'
  EXPORTING
    amt_in_num   = v_lasttot
  IMPORTING
    amt_in_words = v_amt_words1
* EXCEPTIONS
*   DATA_TYPE_MISMATCH       = 1
*   OTHERS       = 2
  .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

CONCATENATE v_amt_words1 'Only'
 INTO v_amt_words1 SEPARATED BY ' '.

v_amt_words2 = v_amt_words1.












