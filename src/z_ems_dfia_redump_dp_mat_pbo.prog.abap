*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z_EMS_ADV_RV_CR'.
  SET TITLEBAR 'Z_EMS_ADV_RV_CR'.
  DESCRIBE TABLE i_advri LINES advritab-lines.
  IF advritab-lines > c_0.
    advritab-lines = advritab-lines + c_1.
  ENDIF.

  IF advritab-lines EQ 0.
    SUBTRACT c_1 FROM advritab-lines.
  ENDIF.

  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-name = 'WA_ADVRH-ZALNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.      "if screen-name = 'WA_ADVRH-ZALNO'

*      IF screen-name = 'WA_ADVRH-ZRADAT' or
*         screen-name = 'WA_ADVRH-ZREDAT'.
*        screen-input = c_one.
*        MODIFY SCREEN.
*      ENDIF.       "IF screen-name 'WA_ADVRH-ZRADAT'.
    ENDIF.    "IF V_FLAG = 1

  ENDLOOP.

*--Obtaining the Item Number from ZADLR table.
  SELECT item FROM zadlr INTO v_item1 WHERE zalno = wa_advrh-zalno.
  ENDSELECT.
*--Obtaining the Number of months from ZADLR table.
  SELECT znomo FROM zadlr INTO v_znomo1 WHERE
                                           zalno = wa_advrh-zalno.
  ENDSELECT.

  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-name = 'WA_ADVRH-ZALNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.      "if screen-name = 'WA_ADVRH-ZALNO'

*      IF screen-name = 'WA_ADVRH-ZRADAT' or
*         screen-name = 'WA_ADVRH-ZREDAT'.
*        screen-input = c_one.
*        MODIFY SCREEN.
*      ENDIF.       "IF screen-name 'WA_ADVRH-ZRADAT'.
    ENDIF.    "IF V_FLAG = 1

  ENDLOOP.

  IF v_item1 EQ space.
*--Looping the Internal table SCREEN.
    LOOP AT SCREEN.
*--Hiding the Second Revalidation Details
*--Hiding the fiels Revalidation Date
      IF screen-name = 'WA_ADLR-ZEXPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Applied Date
      IF screen-name = 'WA_ADLR-ZAPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Received or Not
      IF screen-name = 'WA_ADLR-ZREC'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Received Date
      IF screen-name = 'WA_ADLR-ZRDATE'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the Lable 'Details 2'
      IF screen-name = 'DETAILS_2'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ELSEIF v_item1 EQ 1 AND v_znomo1 EQ '12'.
    LOOP AT SCREEN.
*--Hiding the Second Revalidation Details
*--Hiding the fiels Revalidation Date
      IF screen-name = 'WA_ADLR-ZEXPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Applied Date
      IF screen-name = 'WA_ADLR-ZAPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Received or Not
      IF screen-name = 'WA_ADLR-ZREC'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Received Date
      IF screen-name = 'WA_ADLR-ZRDATE'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the Lable 'Details 2'
      IF screen-name = 'DETAILS_2'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ELSEIF V_ITEM1 EQ 1 .
    LOOP AT SCREEN.
*--Hiding the Second Revalidation Details
*--Hiding the fiels Revalidation Date
      IF screen-name = 'WA_ADLR-ZEXPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Applied Date
      IF screen-name = 'WA_ADLR-ZAPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Received or Not
      IF screen-name = 'WA_ADLR-ZREC'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the fiels Revalidation Received Date
      IF screen-name = 'WA_ADLR-ZRDATE'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hiding the Lable 'Details 2'
      IF screen-name = 'DETAILS_2'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  modify_tab  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_tab OUTPUT.
  LOOP AT advritab-cols INTO wa.
    IF wa-screen-name = 'WA_ADVRI-ZAPQTY'.
      IF wa_advrh-zwithn EQ 'X'.
        wa-invisible = 'X'.
        MODIFY advritab-cols FROM wa.
        CLEAR wa.
      ELSE.
        wa-invisible = ' '.
        MODIFY advritab-cols FROM wa.
        CLEAR wa.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " modify_tab  OUTPUT
