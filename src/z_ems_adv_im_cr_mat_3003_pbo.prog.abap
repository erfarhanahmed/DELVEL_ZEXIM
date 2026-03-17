
*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3003_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3003  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3003 OUTPUT.
  SET PF-STATUS 'Z3003'.
  SET TITLEBAR 'Z3003'.

  SET TITLEBAR 'Z3003' WITH zadvimi-posnr.
  DESCRIBE TABLE i_imtab LINES lictab-lines.

  IF lictab-lines > 0.
    lictab-lines = lictab-lines + 1.
  ENDIF.
  SELECT SINGLE zcpid
           INTO zadvimi-zcpid
           FROM zmmast
          WHERE matnr EQ zadvimi-matnr.

*** getting accessable value from previous screen variables
**zadvimi-zacsval = ZADVIMI-ZACSVAL .

ENDMODULE.                 " STATUS_3003  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  change_table_flds_attributes  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE change_table_flds_attributes OUTPUT.
  LOOP AT SCREEN.
    IF zimtab-zlity = 'OGL'.
      IF screen-name = 'ZIMTAB-ZALNO'.
        CLEAR ZIMTAB-ZALNO.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.          "IF screen-name = 'ZIMTAB-ZALNO'

      IF screen-name = 'ZIMTAB-ZMEINS'.
        screen-input = c_one.
        MODIFY SCREEN.
*        zimtab-zmeins = 'KG'.
      ENDIF.
    ELSEIF zimtab-zlity NE ' '.
      IF screen-name = 'ZIMTAB-ZALNO'.
        screen-required = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.          "IF zimtab-zlity = 'OGL'

    IF screen-name = 'ZIMTAB-FKIMG'.
      IF zimtab-zalno IS INITIAL.
        IF zimtab-zlity NE 'OGL'.
          screen-input = c_zero.
          MODIFY SCREEN.
        ENDIF.      "IF ZIMTAB-ZLITY NE 'OGL'
      ENDIF.      "IF ZIMTAB-ZALNO = ' '.
    ENDIF.    "IF SCREEN-NAME = 'ZIMTAB-FKIIMG'

    IF zimtab-zlity = 'DEPB' AND
       NOT zimtab-zalno IS INITIAL.
      IF screen-name = 'ZIMTAB-ZMEINS'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

    IF zimtab-zlity = 'EPC' AND
       NOT zimtab-zalno IS INITIAL.
      IF SCREEN-NAME = 'ZIMTAB-ICNO'.
        SCREEN-INPUT = 1.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'ZIMTAB-ICDT'.
        SCREEN-INPUT = 1.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.
ENDMODULE.                 " change_table_flds_attributes  OUTPUT
