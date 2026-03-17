*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z_EMS_DFIA_REV_CR'.
  SET TITLEBAR 'Z_EMS_DFIA_RV_CR'.
  DESCRIBE TABLE i_advri LINES advritab-lines.
ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_TAB  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_tab OUTPUT.
*--Obtaining the Item Number from ZADLR table.
  SELECT item FROM zadlr INTO v_item1 WHERE zalno = wa_advrh-zalno.
  ENDSELECT.
*--Obtaining the Number of months from ZADLR table.
  SELECT SINGLE znomo FROM zadlr INTO v_znomo1 WHERE
                                           zalno = wa_advrh-zalno.
  IF NOT wa_advrh-zalno EQ space.
    LOOP AT SCREEN.
      IF screen-name = 'WA_ADVRH-ZALNO'.
        screen-input = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ELSE.
    LOOP AT SCREEN.
      IF screen-name = 'WA_ADLR1-ZREC'.
        screen-input = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

*--If the Application is with SION then Hyding the field Approved
*--Quantity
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

*--If ItemNumber eq SPACE (I.e for first Revalidation)
*--Screen fields for second revalidation must be Hide.
  IF v_item1 EQ space.
*--Looping the Internal table SCREEN.
    LOOP AT SCREEN.
*--If the Licence Number is Empty then all fields should be
*-- in display mode.
      IF wa_advrh-zalno IS INITIAL.
        IF screen-name = 'WA_ADLR-ZNOMO'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'V_REV2'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR1-ZAPDAT'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR1-ZFEE'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR1-ZDDNO'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR1-ZDDAT'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR1-ZISSUE'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR1-ZREASON'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR-ZEDATE'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.

*--Hiding the fields of Revalidation 2 Details.
        IF screen-name = 'WA_ADLR-ZEXPDAT'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR-ZAPDAT'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR-ZFEE'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR-ZDDNO'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR-ZDDAT'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR-ZISSUE'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADLR-ZREASON'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'DETAILS_2'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.

*--Hyding the Revalidation Received2 Check Box
        IF screen-name = 'WA_ADLR-ZREC'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
*--Hyding the Date2  Field
        IF screen-name = 'WA_ADLR-ZRDATE'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
*--Hyding the Date2  Label
        IF screen-name = 'ZRDATE2'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.
*--If details 2 are absent then hyding the Fields
  IF v_item1 EQ 1 AND ( v_znomo1 EQ '12' OR v_znomo1 EQ '6').
    LOOP AT SCREEN.
      IF screen-name = 'WA_ADLR-ZNOMO'.
        screen-input = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'WA_ADLR-ZEXPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'WA_ADLR-ZAPDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'WA_ADLR-ZFEE'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'WA_ADLR-ZDDNO'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'WA_ADLR-ZDDAT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'WA_ADLR-ZISSUE'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'WA_ADLR-ZREASON'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'DETAILS_2'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hyding the Revalidation Received2 Check Box
      IF screen-name = 'WA_ADLR-ZREC'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hyding the Date2  Check Box
      IF screen-name = 'WA_ADLR-ZRDATE'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
*--Hyding the Date2  Label
      IF screen-name = 'ZRDATE2'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

  IF wa_adlr1-zrec EQ 'X'.
    LOOP AT SCREEN.
      IF screen-name = 'WA_ADLR1-ZRDATE'.
        screen-input = 1.
        screen-required = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

  IF wa_adlr-zrec EQ 'X'.
    LOOP AT SCREEN.
      IF screen-name = 'WA_ADLR-ZRDATE'.
        screen-input = 1.
        screen-required = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

  IF v_item1 EQ 2 AND v_znomo1 EQ '6'.
    LOOP AT SCREEN.
      IF screen-name = 'WA_ADLR-ZNOMO'.
        screen-input = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDMODULE.                 " MODIFY_TAB  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
*--cursor is set to the last field that has been entered before
*--Any PAI action
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

ENDMODULE.                 " set_cursor  OUTPUT
