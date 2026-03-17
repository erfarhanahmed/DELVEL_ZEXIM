*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
DATA : V_ITEM(2) TYPE C.
DATA : v_znomo(2)  TYPE c.
DATA : v_firstdate TYPE dats.
CASE ok_code.
*--when enter is pressed
  WHEN 'ENTER'.
    IF NOT WA_ADVRH-ZALNO IS INITIAL.
      select  item znomo from zadlr into (wa_adlr-ITEM,
                                          wa_adlr-znomo) where
                                          zalno = wa_advrh-zalno.
        v_item = wa_adlr-item.
        v_znomo = wa_adlr-znomo.
      endselect.
*  If first revalidation is completed,
*  the details will be in display mode
      IF v_item EQ 1 .
*-----Added by Rajesh
        select single * from zadlr into wa_adlr1 where
                                          zalno EQ wa_advrh-zalno
                                          and item  eq 1.
        MOVE wa_adlr1-zexpdat TO v_rev2.
        MOVE wa_adlr1-zedate TO wa_adlr-zedate.
*        MOVE SY-DATUM TO WA_ADLR-ZAPDAT.
      endif.
      if v_item eq 2 OR v_znomo EQ '12'.
*        message i038(zems).
*------Added by Rajesh
        select single * from zadlr into wa_adlr1 where
                                          zalno EQ wa_advrh-zalno
                                          and item  eq 1.
        MOVE wa_adlr1-zexpdat TO v_rev2.
        MOVE wa_adlr1-zedate TO wa_adlr-zedate.
        select single * from zadlr into wa_adlr where
                                          zalno EQ wa_advrh-zalno
                                          and item  eq 2.
      endif.
*--when ever licence number is entered and pressed enter than
*--data of the correspinding file number is fetched into screen
*--work area and all fields r input enabled except for the file number
      SELECT SINGLE *
               FROM zadvmrh
               INTO CORRESPONDING FIELDS OF wa_advrh
              WHERE zalno EQ wa_advrh-zalno
                AND bukrs EQ v_bukrs.
      IF sy-subrc IS INITIAL.
        SELECT *
          FROM zadvmri
          INTO CORRESPONDING FIELDS OF TABLE i_advri
         WHERE zflno EQ wa_advrh-zflno
           AND bukrs EQ v_bukrs.

        SELECT SINGLE zdesc
                 INTO v_zdesc
                 FROM zetport
                WHERE zport EQ wa_advrh-zport.
      ENDIF.
  ENDIF.

*--when back is pressed
  WHEN 'BACK'.
    CLEAR ok_code.
    CLEAR WA_ADVRH.
    CLEAR WA_ADVRI.
    refresh i_advri.
    CLEAR WA_ADLR.
    CLEAR WA_ADLR1.
    CLEAR V_REV2.
    CLEAR V_ZDESC.
    CLEAR ok_code.
    CLEAR V_ITEM.
    CLEAR V_ITEM1.
    CLEAR v_znomo.
    CLEAR v_znomo1.
    LEAVE TO SCREEN 0.
*--when refresh is pressed
  WHEN 'CLEAR'.
    CLEAR : v_flag,
            ok_code,
            wa_advrh,
            wa_advri,
            v_zdesc,
            WA_ADLR,
            WA_ADLR1,
            V_REV2,
            V_ZDESC,
            ok_code,
            V_ITEM,
            V_ITEM1,
            wa_advrifinal,
            v_znomo,
            v_znomo1.
    REFRESH : i_advri,
              i_advrifinal.

  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_cursor  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.

ENDMODULE.                 " get_cursor  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_chk INPUT.
  SELECT SINGLE zalno
           FROM zadvmrh
           INTO v_zalno
          WHERE zalno EQ wa_advrh-zalno
          and   zlity eq 'DFIA'.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH WA_ADVRH-ZALNO
    'Licence No does not Exist'.
  ENDIF.
ENDMODULE.                 " licence_chk  INPUT

*&---------------------------------------------------------------------*
*&      Module  expiry_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE expiry_chk INPUT.
  CLEAR v_zalno.
  SELECT SINGLE zalno
           FROM ZADLR
           INTO v_zalno
          WHERE zalno EQ wa_advrh-zalno.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH WA_ADVRH-ZALNO
    'Licence Not yet Revalidated'.
  ENDIF.
ENDMODULE.                 " expiry_chk  INPUT

*&---------------------------------------------------------------------*
*&      Module  bukrs_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE bukrs_chk INPUT.
  SELECT SINGLE bukrs
           FROM zprofile
           INTO v_bukrschk
          WHERE bukrs EQ v_bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH v_bukrs
    'Company Code does not Exist'.
  ENDIF.
ENDMODULE.                 " bukrs_chk  INPUT
