*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3010_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  update_lictab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_lictab INPUT.
  MODIFY i_licences FROM wa_licences INDEX lictab-current_line.

ENDMODULE.                 " update_lictab  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3010  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3010 INPUT.
  CASE ok_code.
    WHEN 'OK'.
      CLEAR ok_code.

*---------------new code------------------------*
      LOOP AT i_licences INTO wa_licences WHERE sel1 EQ 'X'.
        READ TABLE i_advmuti INTO wa_advmuti WITH KEY
                                      zflno = wa_licences-zflno.
        IF sy-subrc IS INITIAL.

          MOVE wa_licences-zalno TO wa_advmuti-zalno.
          MOVE wa_licences-zflno TO wa_advmuti-zflno.
          MOVE wa_licences-bfkimg TO wa_advmuti-fkimg.
          MOVE wa_licences-bfobusd TO wa_advmuti-netwr.
          MOVE sy-datum TO wa_advmuti-zdocdt.
          MODIFY i_advmuti FROM wa_advmuti INDEX sy-tabix.

        ELSE.

          DESCRIBE TABLE i_advmuti LINES v_posnr.
          v_posnr = v_posnr * 10.
          v_posnr = v_posnr + 10.
          wa_advmuti-posnr = v_posnr.
          MOVE wa_licences-zalno TO wa_advmuti-zalno.
          MOVE wa_licences-zflno TO wa_advmuti-zflno.
          MOVE wa_licences-bfkimg TO wa_advmuti-fkimg.
          MOVE wa_licences-bfobusd TO wa_advmuti-netwr.
          MOVE sy-datum TO wa_advmuti-zdocdt.

          APPEND wa_advmuti TO i_advmuti.
          MOVE wa_licences-bfkimg TO v_pqty.
          MOVE wa_licences-afkimg TO v_lqty.
          CLEAR : wa_licences,
                  wa_advmuti.


        ENDIF.
      ENDLOOP.
      CLEAR v_posnr.

*----------end of new code----------------------*

*---------old code
*      LOOP AT i_licences INTO wa_licences WHERE sel1 EQ 'X'.
*        v_posnr = v_posnr + 10.
*        wa_advmuti-posnr = v_posnr.
*        MOVE wa_licences-zalno TO wa_advmuti-zalno.
*        MOVE wa_licences-zflno TO wa_advmuti-zflno.
*        MOVE wa_licences-bfkimg TO wa_advmuti-fkimg.
*        MOVE wa_licences-bfobusd TO wa_advmuti-netwr.
*
*        APPEND wa_advmuti TO i_advmuti.
*        MOVE wa_licences-bfkimg TO v_pqty.
*        MOVE wa_licences-afkimg TO v_lqty.
*        CLEAR : wa_licences,
*                wa_advmuti.
*      ENDLOOP.
*-----end of old code
      CLEAR v_posnr.
      LEAVE TO SCREEN 0.
    WHEN 'CANC'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3010  INPUT
