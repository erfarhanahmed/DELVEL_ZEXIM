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
**  IF advritab-lines > c_0.
**    advritab-lines = advritab-lines + c_1.
**  ENDIF.
ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_TAB  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_tab OUTPUT.
*--Obtaining the Item Number from ZADLR table.
SELECT ITEM FROM ZADLR INTO V_ITEM1 WHERE ZALNO = WA_ADVRH-ZALNO.
ENDSELECT.
*--Obtaining the Number of months from ZADLR table.
SELECT SINGLE znomo FROM ZADLR INTO V_znomo1 WHERE
                                         ZALNO = WA_ADVRH-ZALNO.
 IF NOT WA_ADVRH-ZALNO EQ SPACE.
    LOOP AT SCREEN.
       IF SCREEN-NAME = 'WA_ADVRH-ZALNO'.
          SCREEN-INPUT = 0.
          MODIFY screen.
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

  IF V_ITEM1 EQ SPACE OR v_item1 EQ 1.
*--Looping the Internal table SCREEN.
    LOOP AT SCREEN.
*--Hiding the fields of Revalidation 2 Details.
      IF SCREEN-NAME = 'WA_ADLR-ZEXPDAT'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZAPDAT'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZFEE'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZDDNO'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZDDAT'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZISSUE'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZREASON'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'DETAILS_2'.
        SCREEN-ACTIVE = 0.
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
  ENDLOOP.
ENDIF.
IF WA_ADVRH-ZALNO EQ SPACE .
*--Looping the Internal table SCREEN.
    LOOP AT SCREEN.
*--Hiding the fields of Revalidation 2 Details.
      IF SCREEN-NAME = 'WA_ADLR-ZEXPDAT'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZAPDAT'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZFEE'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZDDNO'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZDDAT'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZISSUE'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'WA_ADLR-ZREASON'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'DETAILS_2'.
        SCREEN-ACTIVE = 0.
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
  ENDLOOP.
ENDIF.

ENDMODULE.                 " MODIFY_TAB  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module set_cursor output.
*--cursor is set to the last field that has been entered before
*--Any PAI action
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

endmodule.                 " set_cursor  OUTPUT
