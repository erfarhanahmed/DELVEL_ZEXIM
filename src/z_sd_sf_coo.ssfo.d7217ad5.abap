
SELECT SINGLE * FROM zadvmuth
                INTO wa_zadvmuth_vbeln
               WHERE vbeln = p_vbeln.


SELECT SINGLE * FROM zadvitm
                INTO wa_zadvitm
               WHERE vbeln = p_vbeln.

READ TABLE it_vbrp INTO wa_vbrp
               WITH KEY vbeln = p_vbeln.

SELECT vbelv
       posnv
       FROM vbfa
       INTO (v_net,
             v_gross )
UP TO 1 ROWS
WHERE vbeln    = p_vbeln
AND   vbtyp_v  = 'J'.
ENDSELECT.

*break pmg-abap02.

SELECT        *
              FROM zlipsbd INTO
  table it_zlipsbd

              WHERE vbeln   =  v_net.


              loop at it_zlipsbd into wa_zlipsbd.

               v_grosswt = v_grosswt + wa_zlipsbd-grosswt.
               v_netwt  = v_netwt + wa_zlipsbd-netwt.

               endloop.

select single gewei
               from LIPS
               into  v_units
               where vbeln = wa_zlipsbd-vbeln.
*
  select single waerk
               from VBRK
               into  v_waerk
               where vbeln = p_vbeln.



