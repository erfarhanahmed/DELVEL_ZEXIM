
data : v_BSART type ekko-BSART.

select single BSART
         from ekko
         into v_BSART
        where ebeln = wa_head-ebeln.

  if not v_BSART is INITIAL.
   if v_bsart = 'ZNB1'.
     V_BATXT = 'DOMESTIC'.
   ELSEIF v_bsart = 'ZNB2'.
     V_BATXT = 'ENGG. & SPARES'.
   ELSEIF v_bsart = 'ZNB4'.
     V_BATXT = 'IMPORT'.
   ELSEIF v_bsart = 'ZNB8'.
     V_BATXT = 'INTER COMPANY'.
   ELSEIF v_bsart = 'ZNB9'.
     V_BATXT = 'INTER PLANT'.
   ELSEIF V_BSART = 'ZRT1'.
     V_BATXT = 'GOODS RETURN'.
   ELSEIF v_bsart = 'ZNB3'.
     V_BATXT = 'SERVICES'.
   ELSEIF v_bsart = 'ZNB6'.
     V_BATXT = 'SUB-CONTRACTING'.
   ELSEIF v_bsart = 'NB'.
     V_BATXT = 'STANDARD'.
   ELSEIF V_BSART = 'UB'.
     V_BATXT = 'STOCK TRANSFER'.
   ELSEIF v_bsart = 'ZUB1'.
     V_BATXT = 'STOCK TRANSFER'.
   ELSEIF V_BSART = 'ZNB5'.
     V_BATXT = 'CAPITAL'.
   ELSEIF V_BSART = 'ZNB7'.
     V_BATXT = 'CONSUMABLES'.
   ELSEIF V_BSART = 'EUB'.
     V_BATXT = 'DFPS'.
   ELSEIF V_BSART = 'DB'.
     V_BATXT = 'DUMMY'.
   ELSEIF V_BSART = 'FO'.
     V_BATXT = 'FRAME WORK'.
   ENDIF.

  endif.





















