
PROCESS BEFORE OUTPUT.
  MODULE status_0110.
  MODULE set_cursor.
  MODULE get_country_desc.

PROCESS AFTER INPUT.
  MODULE get_cursor.
* MODULE USER_COMMAND_0110.
*field zadvmuth-ZCNAME module mandt_cname on request.

  CHAIN.
    FIELD: zadvmuth-zcname,
           zadvmuth-zcadd1,
           zadvmuth-zcadd2,
           zadvmuth-zcadd3,
           zadvmuth-zctel,
           zadvmuth-zcfax,
           zadvmuth-zcswift,
           zadvmuth-zcattn_per MODULE chk_tobank ON CHAIN-INPUT.
  ENDCHAIN.

  CHAIN.
    FIELD : zadvmuth-zsregio,
            zadvmuth-zsland1 MODULE get_desc2 ON CHAIN-INPUT.
  ENDCHAIN.
  CHAIN.
    FIELD : zadvmuth-zbregio,
            zadvmuth-zbland1 MODULE get_desc4 ON CHAIN-INPUT.
  ENDCHAIN.
  CHAIN.
    FIELD : zadvmuth-znregio,
          zadvmuth-znland1 MODULE get_desc6 ON CHAIN-INPUT.
  ENDCHAIN.
*chain.
*FIELD : zadvmuth-zcregio,
*      zadvmuth-zcland1 MODULE get_desc8 on chain-INPUT.
*endchain.

  CHAIN.
    FIELD : zadvmuth-zaregio ,
            zadvmuth-zaland1 MODULE get_desc10 ON CHAIN-INPUT.
  ENDCHAIN.

*chain.
*FIELD : zadvmuth1-zNBregio ,
*        zadvmuth1-zNBland1 MODULE get_desc11 on chain-INPUT.
*endchain.

  CHAIN.
    FIELD : zadvmuth1-ziaregio ,
            zadvmuth1-zialand1 MODULE get_desc12 ON CHAIN-INPUT.
  ENDCHAIN.

PROCESS ON VALUE-REQUEST.
  FIELD: zadvmuth1-znbname MODULE f4_name.

  FIELD: zadvmuth1-zinbname MODULE f4_nam.

