
IF sfsy-copycount = 001.
  v_copy1 = 'ORIGINAL FOR RECIPIENT'.
ELSEIF sfsy-copycount = 002.
  v_copy1 = 'DUPLICATE FOR TRANSPORTER'.
ELSEIF sfsy-copycount = 003.
  v_copy1 = 'TRIPLICATE FOR SUPPLIER'.
ENDIF.






















