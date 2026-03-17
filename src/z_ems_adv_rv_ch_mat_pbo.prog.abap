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
*{   REPLACE        APDK902315                                        1
*\*  IF advritab-lines > c_0.
*\*    advritab-lines = advritab-lines + c_1.
*\*  ENDIF.
  IF advritab-lines > c_0.
    advritab-lines = advritab-lines + c_1.
  ENDIF.
*}   REPLACE

  IF advritab-lines EQ 0.
    SUBTRACT c_1 FROM advritab-lines.
  ENDIF.

  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.      "IF SCREEN-GROUP1 = 'gp

      IF screen-name = 'WA_ADVRH-ZALNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.      "if screen-name = 'WA_ADVRH-ZALNO'
    ENDIF.    "IF V_FLAG = 1

*--if licence is with norms than sion fields is active
*--else it is deactivated.
*--if not with norms than matarial field is input enabled
*--else not
    IF wa_advrh-zwithn = ' '.
      IF screen-name = 'WA_ADVRH-ZSION'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.

    ELSE.
      IF screen-name = 'WA_ADVRH-ZSION'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.

      IF screen-name = 'WA_ADVRH-MATGRP'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.

      IF screen-name = 'WA_ADVRH-MATNR'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

      IF NOT WA_ADVRH-ZFLNO IS INITIAL.
*--If file Number is not Initial Then
*--Licence Number is Required
        IF screen-name = 'WA_ADVRH-ZALNO'.
          screen-required = 1.
          MODIFY SCREEN.
        ENDIF.
*--Licence Date is Required
        IF screen-name = 'WA_ADVRH-ZLSDT'.
          screen-required = 1.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.

  ENDLOOP.

ENDMODULE.                 " STATUS_3000  OUTPUT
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
*&---------------------------------------------------------------------*
*&      Module  CHANGE_TAB_ATTRIBUTES  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE change_tab_attributes OUTPUT.
  LOOP AT SCREEN.
    IF wa_advrh-zwithn = 'X'.
      IF screen-name = 'WA_ADVRI-MATGRP'.
*{   REPLACE        APDK902315                                        1
*\        screen-input = c_zero.
*        screen-input = c_zero.
*}   REPLACE
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " CHANGE_TAB_ATTRIBUTES  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_3001  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module STATUS_3001 output.

*--Setting the PF Status
  SET PF-STATUS 'ZPLANT'.
*--Setting the Title Bar
  SET TITLEBAR 'ZPLANT'.
  REFRESH: i_plant.


*--Obtaining the plant Details

*  read table i_advrh into wa_advmrh with key bukrs = v_bukrs
*                                              zflno = wa_advrh-zflno.

  SELECT * FROM zaplant
    INTO TABLE i_aplant
    where bukrs = v_bukrs and
          zapno = wa_advrh-zapno.

  loop at i_aplant into wa_aplant.
    move wa_aplant-werks to wa_plant-werks.
    read table i_temp into wa_temp with key bukrs = v_bukrs
                                            werks = wa_aplant-werks.
    if sy-subrc is initial.
      move wa_temp-name1 to wa_plant-name1.
      append wa_plant to i_plant.
    endif.
  endloop.

  DESCRIBE TABLE i_plant LINES planttab-lines.
  planttab-lines = planttab-lines + 1.


endmodule.                 " STATUS_3001  OUTPUT
