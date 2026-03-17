clear:V_GROSSVAL1.
V_GROSSVAL1 = V_GROSSVAL.
CALL FUNCTION 'J_1IG_AMT_IN_WORDS'
  EXPORTING
    amt_in_num               = v_grossval1
IMPORTING
  AMT_IN_WORDS             = gv_tot_str
 EXCEPTIONS
  DATA_TYPE_MISMATCH       = 1
  OTHERS                   = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

concatenate gv_tot_str 'Only' into gv_tot_str1 separated by ' '.























