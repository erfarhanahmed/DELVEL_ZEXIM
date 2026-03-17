*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3001_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
  LOOP AT SCREEN.
    IF screen-group1 = 'GP'.
      IF v_flag = c_1.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.      " IF SCREEN-GROUP1 = 'GP'.
    IF screen-group1 = 'GP1'.
*      IF zadvmuth-to_bank = 'X'.
      screen-input = 1.
      MODIFY SCREEN.
*      ELSE.
*        CLEAR : zadvmuth-zcname, zadvmuth-zcadd1, zadvmuth-zcadd2,
*        zadvmuth-zcadd3, zadvmuth-zctel, zadvmuth-zcfax, zadvmuth-zcswift,
*        zadvmuth-zcattn_per.
*        screen-input = 0.
*        MODIFY SCREEN.
*      ENDIF.
    ENDIF.
    IF zadvmuth-to_bank = 'X'.
*    Commented on 18.02.2009
*      IF screen-name = 'ZADVMUTH-ZCNAME' OR screen-name = 'ZADVMUTH-ZCADD1'
*         OR screen-name = 'ZADVMUTH-ZCADD2' OR screen-name = 'ZADVMUTH-ZCADD3'.
*        screen-required = 1.
*        MODIFY SCREEN.
*      ENDIF.
*    End Comment on 18.02.2009
    ELSE.
      IF screen-name = 'ZADVMUTH-ZCNAME' OR screen-name = 'ZADVMUTH-ZCADD1'
         OR screen-name = 'ZADVMUTH-ZCADD2' OR screen-name = 'ZADVMUTH-ZCADD3'.
        screen-required = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.
ENDMODULE.                 " STATUS_0110  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  get_cOUNTRY_DESC  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_country_desc OUTPUT.


  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zsland1
                                              bland = zadvmuth-zsregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl1.
  ELSE.
    MOVE '' TO v_landl1.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zsland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl2.
  ELSE.
    MOVE '' TO v_landl2.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zbland1
                                              bland = zadvmuth-zbregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl3.
  ELSE.
    MOVE '' TO v_landl3.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zbland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl4.
  ELSE.
    MOVE '' TO v_landl4.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-znland1
                                              bland = zadvmuth-znregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl5.
  ELSE.
    MOVE '' TO v_landl5.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-znland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl6.
  ELSE.
    MOVE '' TO v_landl6.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zcland1
                                              bland = zadvmuth-zcregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl7.
  ELSE.
    MOVE '' TO v_landl7.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zcland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl8.
  ELSE.
    MOVE '' TO v_landl8.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zaland1
                                              bland = zadvmuth-zaregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl9.
  ELSE.
    MOVE '' TO v_landl9.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zaland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl10.
  ELSE.
    MOVE '' TO v_landl10.
  ENDIF.


ENDMODULE.                 " get_cOUNTRY_DESC  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_3011_DBK_OUTPUT  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3011_dbk_output OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.

*SOC BY SS ON DATED 26-03-21
  TYPES:BEGIN OF ts_belnr_ptac,
          belnr TYPE bseg-belnr,
        END OF ts_belnr_ptac,

        BEGIN OF ts_bschl_ptac,
          bschl TYPE bseg-bschl,
        END OF ts_bschl_ptac.

  DATA :it_belnr_ptac TYPE STANDARD TABLE OF ts_belnr_ptac,
        it_bschl_ptac TYPE STANDARD TABLE OF ts_bschl_ptac,
        v_vbeln_ptac  TYPE vbrk-vbeln.

  REFRESH: it_belnr_ptac,it_bschl_ptac.
  CLEAR:v_vbeln_ptac.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth-vbeln
    IMPORTING
      output = v_vbeln_ptac.

  DATA : temp_zadvmuth1_1 TYPE zadvmuth1.
  temp_zadvmuth1_1 = zadvmuth1.


  IF zadvmuth-zlity = 'DBK'.
    SELECT SINGLE *
        INTO zadvmuth1
        FROM zadvmuth1
       WHERE vbeln EQ zadvmuth-vbeln AND zlity = 'DBK'.

    zadvmuth1-modbdate = temp_zadvmuth1_1-modbdate.  "+ BOC added By rajesh_rathod on 08.01.2024
    zadvmuth1-conl1 = temp_zadvmuth1_1-conl1.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-conl2 = temp_zadvmuth1_1-conl2.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-conl3 = temp_zadvmuth1_1-conl3.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-conl4 = temp_zadvmuth1_1-conl4.  "+ BOC added By rajesh_rathod on 09.01.2024

    zadvmuth1-portl1 = temp_zadvmuth1_1-portl1.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-portl2 = temp_zadvmuth1_1-portl2.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-portl3 = temp_zadvmuth1_1-portl3.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-portl4 = temp_zadvmuth1_1-portl4.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-vtext  = temp_zadvmuth1_1-vtext.  "+ BOC added By rajesh_rathod on 12.01.2024

    zadvmuth1-zairdat1  = temp_zadvmuth1_1-zairdat1.  "+ BOC added By rajesh_rathod on 16.01.2024
    zadvmuth1-zairno1  = temp_zadvmuth1_1-zairno1.  "+ BOC added By rajesh_rathod on 16.01.2024

          IF  temp_zadvmuth1_1 IS NOT INITIAL.
            zadvmuth1-znbname = temp_zadvmuth1_1-znbname.
          ENDIF.

          IF temp_zadvmuth1_1-znbstreet2 IS NOT INITIAL.
            zadvmuth1-znbstreet2 = temp_zadvmuth1_1-znbstreet2.
          ENDIF.

          IF temp_zadvmuth1_1-znbstreet3 IS NOT INITIAL.
            zadvmuth1-znbstreet3 = temp_zadvmuth1_1-znbstreet3.
          ENDIF.

          IF temp_zadvmuth1_1-znbort IS NOT INITIAL.
            zadvmuth1-znbort = temp_zadvmuth1_1-znbort.
          ENDIF.

          IF temp_zadvmuth1_1-znbort IS NOT INITIAL.
            zadvmuth1-znbort = temp_zadvmuth1_1-znbort.
          ENDIF.

          IF temp_zadvmuth1_1-znbswift IS NOT INITIAL.
            zadvmuth1-znbswift = temp_zadvmuth1_1-znbswift.
          ENDIF.

          IF temp_zadvmuth1_1-znbacno IS NOT INITIAL.
            zadvmuth1-znbacno = temp_zadvmuth1_1-znbacno.
          ENDIF.

*          IF temp_zadvmuth1_1-ZBOEDT IS NOT INITIAL.
*            zadvmuth1-znbacno = temp_zadvmuth1_1-ZBOEDT.
*          ENDIF.
          "+ eco By Rajesh_Rathod on 06.01.2024
IF TEMP_ZADVMUTH1_1-EDBKA IS NOT INITIAL.
zadvmuth1-edbka = TEMP_ZADVMUTH1_1-EDBKA.
ENDIF.

IF ZADVMUTH1-BDBK1 IS NOT INITIAL.
ZADVMUTH1-BDBK1 = TEMP_ZADVMUTH1_1-BDBK1.
ENDIF.

IF ZADVMUTH1-BDBK2 IS NOT INITIAL.
ZADVMUTH1-BDBK2 = TEMP_ZADVMUTH1_1-BDBK2.
ENDIF.

IF TEMP_ZADVMUTH1_1-ZBOEDT IS NOT INITIAL.
            zadvmuth1-ZBOEDT = TEMP_ZADVMUTH1_1-ZBOEDT.
          ENDIF.
"+ BOC added by rajesh_rathod 16.03.2024
IF ZADVMUTH1-BDBK3 IS NOT INITIAL.
ZADVMUTH1-BDBK3 = TEMP_ZADVMUTH1_1-BDBK3.
ENDIF.
"+ EOC added by rajesh_rathod 16.03.2024

    IF v_vbeln_ptac IS NOT INITIAL.        " +Commited  By Rajesh_Rathod on 20.09.2023
*  IF v_vbeln_ptac IS INITIAL.             " +BOC added By Rajesh_Rathod on 20.09.2023
      SELECT belnr
        FROM bkpf
        INTO TABLE it_belnr_ptac
        WHERE xblnr = v_vbeln_ptac.
      IF sy-subrc = 0.
        SELECT bschl
               FROM bseg
               INTO TABLE it_bschl_ptac
               FOR ALL ENTRIES IN it_belnr_ptac
               WHERE belnr = it_belnr_ptac-belnr
               AND   bschl = '40'
               AND ( hkont = '0024540100' OR
                     hkont = '0024540110' OR
                     hkont = '0024540111' OR
                     hkont = '0024540112' OR
*                     hkont = '0024540150' OR   " +BOC Added By Rajesh_Rathod on 20.09.2023
                     hkont = '0032010151' OR   " +BOC Added By Rajesh_Rathod on 20.09.2023
                     hkont = '0024540113'). "Added by chakradhar 19-04-2022
        IF sy-subrc NE 0.
          REFRESH :it_bschl_ptac.
        ELSE.

          LOOP AT SCREEN.
            IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac IS NOT INITIAL.   " +Commited  By Rajesh_Rathod on 20.09.2023
*        IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac IS INITIAL.        " +BOC Added By Rajesh_Rathod on 20.09.2023
              screen-input = 0.
            ENDIF.
            IF ( screen-name = 'ZADVMUTH1-EDBKA' or
                 screen-name = 'ZADVMUTH1-BDBK1' or
                 screen-name = 'ZADVMUTH1-BDBK2' or
                 screen-name = 'ZADVMUTH1-BDBK3' ) and  it_bschl_ptac IS NOT INITIAL.
             screen-input = 0.
            ENDIF.
            MODIFY SCREEN.
          ENDLOOP.

        ENDIF.
      ENDIF.

*
    ENDIF.
  ENDIF.

  IF zadvmuth-zlity = 'RODT' and 1 = 2.
    SELECT SINGLE *
        INTO zadvmuth1
        FROM zadvmuth1
       WHERE vbeln EQ zadvmuth-vbeln AND zlity = 'RODT'.


    "+ BOC added by rajesh_rathod on 08.01.2024

    DATA : temp_No3 TYPE t173t-bezei.

    SELECT SINGLE modeoftr FROM zadvmuth1 INTO zadvmuth1-modeoftr WHERE  vbeln EQ zadvmuth-vbeln
                                                                   AND zlity  = 'DBK'.

    temp_No3 = zadvmuth1-modeoftr.
    IF temp_no3 CA '1234567890'.
      SELECT SINGLE bezei
        FROM t173t
        INTO @data(wa-bezei3) WHERE vsart = @temp_No3 .

      zadvmuth1-modeoftr =  wa-bezei3.
    ENDIF.
    "+ BOC added by rajesh_rathod on 08.01.2024

*    zadvmuth1-modbdate = temp_zadvmuth1_1-modbdate.  "+ BOC added By rajesh_rathod on 08.01.2024
    zadvmuth1-conl1 = temp_zadvmuth1_1-conl1.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-conl2 = temp_zadvmuth1_1-conl2.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-conl3 = temp_zadvmuth1_1-conl3.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-conl4 = temp_zadvmuth1_1-conl4.  "+ BOC added By rajesh_rathod on 09.01.2024

    zadvmuth1-portl1 = temp_zadvmuth1_1-portl1.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-portl2 = temp_zadvmuth1_1-portl2.  "+ BOC added By rajesh_rathod on 09.01.2024
    zadvmuth1-portl3 = temp_zadvmuth1_1-portl3.  "+ BOC added By rajesh_rathod on 11.01.2024
    zadvmuth1-portl4 = temp_zadvmuth1_1-portl4.  "+ BOC added By rajesh_rathod on 11.01.2024
    zadvmuth1-vtext = temp_zadvmuth1_1-vtext.  "+ BOC added By rajesh_rathod on 12.01.2024

    zadvmuth1-zairdat1 = temp_zadvmuth1_1-zairdat1.  "+ BOC added By rajesh_rathod on 12.01.2024
    zadvmuth1-zairno1 = temp_zadvmuth1_1-zairno1.  "+ BOC added By rajesh_rathod on 12.01.2024

 IF  temp_zadvmuth1_1 IS NOT INITIAL.
            zadvmuth1-znbname = temp_zadvmuth1_1-znbname.
          ENDIF.

          IF temp_zadvmuth1_1-znbstreet2 IS NOT INITIAL.
            zadvmuth1-znbstreet2 = temp_zadvmuth1_1-znbstreet2.
          ENDIF.

          IF temp_zadvmuth1_1-znbstreet3 IS NOT INITIAL.
            zadvmuth1-znbstreet3 = temp_zadvmuth1_1-znbstreet3.
          ENDIF.

          IF temp_zadvmuth1_1-znbort IS NOT INITIAL.
            zadvmuth1-znbort = temp_zadvmuth1_1-znbort.
          ENDIF.

          IF temp_zadvmuth1_1-znbort IS NOT INITIAL.
            zadvmuth1-znbort = temp_zadvmuth1_1-znbort.
          ENDIF.

          IF temp_zadvmuth1_1-znbswift IS NOT INITIAL.
            zadvmuth1-znbswift = temp_zadvmuth1_1-znbswift.
          ENDIF.

          IF temp_zadvmuth1_1-znbacno IS NOT INITIAL.
            zadvmuth1-znbacno = temp_zadvmuth1_1-znbacno.
          ENDIF.
          "+ eco By Rajesh_Rathod on 06.01.2024

 ENDIF. "added by farhan on dated 20.02.2024

    IF v_vbeln_ptac IS NOT INITIAL AND zadvmuth-zlity = 'RODT'.        " +Commited  By Rajesh_Rathod on 20.09.2023
*  IF v_vbeln_ptac IS INITIAL.             " +BOC added By Rajesh_Rathod on 20.09.2023
      SELECT belnr
        FROM bkpf
        INTO TABLE it_belnr_ptac
        WHERE xblnr = v_vbeln_ptac.
      IF sy-subrc = 0.
        SELECT bschl
               FROM bseg
               INTO TABLE it_bschl_ptac
               FOR ALL ENTRIES IN it_belnr_ptac
               WHERE belnr = it_belnr_ptac-belnr
               AND   bschl = '40'
               AND ( hkont = '0024540100' OR
                     hkont = '0024540110' OR
                     hkont = '0024540111' OR
                     hkont = '0024540112' OR
                     hkont = '0024540150' OR   " +BOC Added By Rajesh_Rathod on 20.09.2023  GL For RODTEP
                     hkont = '0032010151' ) . " +BOC Added By Rajesh_Rathod on 20.09.2023
*                     hkont = '0024540113'). "Added by chakradhar 19-04-2022
        IF sy-subrc NE 0.

          REFRESH :it_bschl_ptac.
        ELSE.
          LOOP AT SCREEN.
            IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac IS NOT INITIAL.   " +Commited  By Rajesh_Rathod on 20.09.2023
*      IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac Is INITIAL.        " +BOC Added By Rajesh_Rathod on 20.09.2023
              screen-input = 0.
            ENDIF.
             IF ( screen-name = 'ZADVMUTH1-EDBKA' or
                 screen-name = 'ZADVMUTH1-BDBK1' or
                 screen-name = 'ZADVMUTH1-BDBK2' or
                 screen-name = 'ZADVMUTH1-BDBK3' ) and  it_bschl_ptac IS NOT INITIAL.
             screen-input = 0.
            ENDIF.
            MODIFY SCREEN.
          ENDLOOP.

        ENDIF.
      ENDIF.

*
    ENDIF.
*  ENDIF. "commented by farhan on dated 20.02.2024


*if vbeln is not INITIAL.
*    SELECT *
*      INTO TABLE @DATA(zadvmuth3)
*      FROM zadvmuth1
*     WHERE vbeln EQ @zadvmuth-vbeln AND zlity IN ( 'RODT' , 'DBK' ).
*      IF sy-subrc = 0.
*        DESCRIBE TABLE  zadvmuth3 LINES DATA(zadvmuth4).
*        IF zadvmuth4 = 2.
*
*          LOOP AT SCREEN.
*            IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac IS NOT INITIAL.   " +Commited  By Rajesh_Rathod on 20.09.2023
**      IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac Is INITIAL.        " +BOC Added By Rajesh_Rathod on 20.09.2023
*              screen-input = 0.
*            ENDIF.
*            MODIFY SCREEN.
*          ENDLOOP.
*        ENDIF.
*      ENDIF.




*EOC BY SS ON DATED 26-03-21

  LOOP AT i_invdet INTO wa_invdet.
    BREAK spddev01.

    IF zadvmuth-zlity = 'DBK'.

      SELECT SINGLE MAX( validfr ) FROM zdbksr INTO v_datefrom
      WHERE validfr LE zadvmuth-lexpdt
      AND   matnr  EQ  wa_invdet-matnr  .

      SELECT SINGLE zdbrate
                    FROM zdbksr INTO v_dbkrate
                                WHERE validfr = v_datefrom
                                 AND   matnr  EQ  wa_invdet-matnr.
      IF sy-subrc IS INITIAL.
        IF  v_fobinr1 = '0.00'.
          v_dbkamount1  = ( zadvmuth-zspfob * zadvmuth-zspex * v_dbkrate ) / 100   .
        ELSE.
          v_dbkamount1  = ( v_fobinr1 * v_dbkrate ) / 100.
        ENDIF.
      ENDIF.

      SELECT SINGLE zvalcap FROM zdbksr INTO v_dbkvalue
                                WHERE validfr = v_datefrom
                                AND   matnr  EQ  wa_invdet-matnr.
      IF sy-subrc IS INITIAL.

        v_dbkamount2  = wa_invdet-fkimg * v_dbkvalue  .

      ENDIF.

      "+ BOC Added By Rajesh_Rathod on 14.09.2023

    ELSEIF zadvmuth-zlity = 'RODT'.
      SELECT SINGLE MAX( validfr ) FROM zrodtep INTO v_datefrom
                                  WHERE validfr LE zadvmuth-lexpdt
                                  AND   matnr  EQ  wa_invdet-matnr  .
      SELECT SINGLE zdbrate
                 FROM zrodtep INTO v_dbkrate
                             WHERE validfr = v_datefrom
                              AND   matnr  EQ  wa_invdet-matnr.

      IF sy-subrc IS INITIAL.
        IF  v_fobinr1 = '0.00'.
          v_dbkamount1  = ( zadvmuth-zspfob * zadvmuth-zspex * v_dbkrate ) / 100   .
        ELSE.
          v_dbkamount1  = ( v_fobinr1 * v_dbkrate ) / 100.
        ENDIF.
      ENDIF.

      SELECT SINGLE zvalcap FROM zrodtep INTO v_dbkvalue
                            WHERE validfr = v_datefrom
                            AND   matnr  EQ  wa_invdet-matnr.
      IF sy-subrc IS INITIAL.
        v_dbkamount2  = wa_invdet-fkimg * v_dbkvalue  .
      ENDIF.
    ENDIF.
    "+ EOC Added By Rajesh_Rathod on 14.09.2023

  ENDLOOP.
***************************************comment on 04.02.2014
*  IF v_dbkamount1 LE v_dbkamount2 .
*    MOVE v_dbkamount1 TO zadvmuth1-edbka.
*  ELSEIF  v_dbkamount2 LT v_dbkamount1 .
*    MOVE v_dbkamount2 TO zadvmuth1-edbka.
*  ELSEIF  v_dbkamount1 = v_dbkamount2 .
*    MOVE v_dbkamount1 TO zadvmuth1-edbka.
*  ENDIF.
*
*  zadvmuth1-bdbk1 = zadvmuth1-edbka - zadvmuth1-scra1.
*  zadvmuth1-bdbk2 = zadvmuth1-bdbk1 - zadvmuth1-scra2.
*  zadvmuth1-bdbk3 = zadvmuth1-bdbk2 - zadvmuth1-scra3.

*****************************end comment


ENDMODULE.                 " STATUS_3011_DBK_OUTPUT  OUTPUT
