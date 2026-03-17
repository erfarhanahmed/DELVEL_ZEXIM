*&---------------------------------------------------------------------*
*&  Include           Z_EMS_DEPB_PUR_DP_3000_PAI                       *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_ACTIONS_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module USER_ACTIONS_3000 input.
case ok_code.
  when 'ENTER'.
    if zdepbrvh-ZALNO is not initial.
      select single * from zdepbrvh
                    into zdepbrvh
                    where BUKRS = V_BUKRS
                    AND   ZLITY EQ 'FMS'
                    AND   ZALNO = zdepbrvh-ZALNO.
      if sy-subrc is not initial.
        message e036 with 'No Data Found..Please Check your Entry'.
      ENDIF.
    endif.
  when 'CLEAR'.
    clear: ok_code,
           zdepbrvh.
  when 'BACK'.
    clear: ok_code,
           zdepbrvh.
    LEAVE TO SCREEN 0.

  when 'EXIT'.
    clear: ok_code,
           zdepbrvh.
    LEAVE TO SCREEN 0.
  when 'CANCEL'.
    clear: ok_code,
           zdepbrvh.
    LEAVE TO SCREEN 0.

endcase.

endmodule.                 " USER_ACTIONS_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module licence_help input.

*--getting the file numbers from application table
  SELECT zalno
         zlsdt
         zexdat
         ZDEPBAMT
    FROM zdepbrvh
    INTO TABLE i_alno
   WHERE bukrs EQ v_bukrs
   AND   ZLITY EQ 'FMS'
   AND   ZPURIND = 'X'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDEPBRVH-ZALNO'
      window_title    = 'DEPB Licence Number'
      value_org       = 'S'
    TABLES
      value_tab       = i_alno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


endmodule.                 " licence_help  INPUT

*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module EXIT input.
  CASE OK_CODE.
    WHEN 'EXIT'.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
  ENDCASE.
endmodule.                 " EXIT  INPUT
