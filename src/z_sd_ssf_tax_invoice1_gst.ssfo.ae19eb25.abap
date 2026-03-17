*BREAK-POINT.
IF sfsy-copycount = 001.
  gv_copy = 'ORIGINAL FOR RECIPIENT'.
ELSEIF sfsy-copycount = 002.
  gv_copy = 'DUPLICATE FOR TRANSPORTER'.
ELSEIF sfsy-copycount = 003.
  gv_copy = 'TRIPLICATE FOR SUPPLIER'.
ELSEIF sfsy-copycount = 004.
  gv_copy = 'EXTRA COPY'.
ELSEIF sfsy-copycount = 005.
  gv_copy = 'ACKNOWLEDGEMENT COPY'.
ENDIF.




















