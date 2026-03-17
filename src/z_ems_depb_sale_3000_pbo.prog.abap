*&---------------------------------------------------------------------*
*&  Include           Z_EMS_DEPB_SALE_3000_PBO
*&---------------------------------------------------------------------*


*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z3000'.
  SET TITLEBAR 'Z3000'.

  DESCRIBE TABLE i_dbtab  LINES depbtab-lines.

  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-name = 'ZDEPBRVH-ZALNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.

*--If Licence Number is Entered then Enabling the Sales Details
      IF NOT zdepbrvh-zalno IS INITIAL.

*--Enabling the Buyer Field and It is Required
        IF screen-name = 'ZDEPBRVH-BUYER'.
          screen-input = 1.
          screen-required = 1.
          MODIFY SCREEN.
        ENDIF.
*--If Buyer is Not Initial

        IF NOT ZDEPBRVH-BUYER IS INITIAL.

          IF SCREEN-NAME = 'ZDEPBRVH-STAX'.
            SCREEN-INPUT = 1.
            MODIFY SCREEN.
          ENDIF.
*--Enabling the Sold Amount Field and It is Required
          IF screen-name = 'ZDEPBRVH-ZFOBSO'.
            screen-input = 1.
            screen-required = 1.
            MODIFY SCREEN.
          ENDIF.
        ENDIF.

        IF NOT ZDEPBRVH-ZFOBSO IS INITIAL.
*--Enabling the Amount Realized Field and It is Required
          IF screen-name = 'ZDEPBRVH-ZFOBRI'.
            screen-input = 1.
            screen-required = 1.
            MODIFY SCREEN.
          ENDIF.
        ENDIF.
*--If Profit or Loss Not equal to Initial then
*--Making Check Number, Check Date fields mandatory
        IF NOT ZDEPBRVH-ZPRLO IS INITIAL.
*--Enabling the Check Number Field and It is Required
          IF screen-name = 'ZDEPBRVH-ZCHKNO'.
            screen-input = 1.
            screen-required = 1.
            MODIFY SCREEN.
          ENDIF.
*--Enabling the Check Date Field and It is Required
          IF screen-name = 'ZDEPBRVH-ZCHKDT'.
            screen-input = 1.
            screen-required = 1.
            MODIFY SCREEN.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDLOOP.
  IF zdepbrvh-ztrans = 'X'.
    MOVE 'Transferrable' TO v_tran.
  ELSE.
    MOVE 'Not Transferrable' TO v_tran.
  ENDIF.
*--setting pf status

ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

ENDMODULE.                 " SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  update_tab_control  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*MODULE update_tab_control OUTPUT.
*--to change the attributes of table control
*--if the document exists in the database than
*--it is grayes
*----------to be done---------------*
*    LOOP AT SCREEN.
*      IF v_flag = c_1.
*        IF NOT zdbtab-vbeln IS INITIAL.
*          IF screen-name = 'ZDBTAB-VBELN'.
*            screen-input = c_0.
*            IF depbtab-current_line LE v_tlines.
*              MODIFY SCREEN.
*            ENDIF.
*          ENDIF.
*        ENDIF.
*      ENDIF.
*    ENDLOOP.
*ENDMODULE.                 " update_tab_control  OUTPUT
