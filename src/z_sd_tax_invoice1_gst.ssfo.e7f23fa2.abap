*v_lasttot = v_lasttot + v_totalamount." + v_grosstotal."TOTAL AMOUNT LST
**COLUMN
**v_grosstot = v_grosstot
*
*
*
*data : V_AMT_WORDS1(130) type c.
*CALL FUNCTION 'HR_IN_CHG_INR_WRDS'
*  EXPORTING
*    amt_in_num               = v_lasttot
* IMPORTING
*   AMT_IN_WORDS             = V_AMT_WORDS1
** EXCEPTIONS
**   DATA_TYPE_MISMATCH       = 1
**   OTHERS                   = 2
*          .
*IF sy-subrc <> 0.
** Implement suitable error handling here
*ENDIF.
*
*CONCATENATE v_amt_words1 'Only'
* INTO v_amt_words1 SEPARATED BY ' '.
*
*
*v_amt_words2 = v_amt_words1.








