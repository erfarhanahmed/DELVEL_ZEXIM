break pmg-ps02.

TABLES:stxh.

CLEAR : wa_zboe.

SELECT SINGLE *
         FROM zboe
         INTO wa_zboe
        WHERE vbeln EQ p_vbeln.




















