*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  DATA : v_item(2) TYPE c.
  DATA : v_znomo(2)  TYPE c.
  DATA : v_firstdate TYPE dats.
  CASE ok_code.
*--when save is pressed
    WHEN 'SAVE'.
      IF wa_advrh-zalno IS INITIAL.
        MESSAGE i042(zems).
      ELSE.
        CLEAR v_item.
*--when ever save button is pressed than its corresponding
*--data is filled to the final internal table to insert the values
*--into the database.
        CLEAR ok_code.
        SELECT  item FROM zadlr INTO wa_adlr-item WHERE
                                              zalno = wa_advrh-zalno.
          v_item = v_item + wa_adlr-item.
        ENDSELECT.
        IF wa_adlr-item EQ 2.
          UPDATE zadlr SET zapdat = wa_adlr1-zapdat
                           zfee   = wa_adlr1-zfee
                           zddno  = wa_adlr1-zddno
                           zddat  = wa_adlr1-zddat
                           zissue = wa_adlr1-zissue
                          zreason = wa_adlr1-zreason
                             zrec = wa_adlr1-zrec
                           zrdate = wa_adlr1-zrdate
                     WHERE zalno = wa_advrh-zalno
                       AND item  = 1
                       AND bukrs = v_bukrs.
          IF sy-subrc IS INITIAL.
            UPDATE zadlr SET zapdat = wa_adlr-zapdat
                             zfee   = wa_adlr-zfee
                             zddno  = wa_adlr-zddno
                             zddat  = wa_adlr-zddat
                             zissue = wa_adlr-zissue
                            zreason = wa_adlr-zreason
                               zrec = wa_adlr-zrec
                             zrdate = wa_adlr-zrdate
                        WHERE zalno = wa_advrh-zalno
                          AND item  = 2
                          AND bukrs = v_bukrs.
            IF sy-subrc IS INITIAL.
              MESSAGE i044(zems).
              CLEAR ok_code.
              CLEAR wa_advrh.
              CLEAR wa_advri.
              REFRESH i_advri.
              CLEAR wa_adlr.
              CLEAR wa_adlr1.
              CLEAR v_rev2.
              CLEAR v_zdesc.
              CLEAR ok_code.
              CLEAR v_item.
              CLEAR v_item1.
              CLEAR v_znomo.
              CLEAR v_znomo1.
              LEAVE TO SCREEN 0.
            ENDIF.
          ENDIF.
        ELSEIF wa_adlr-item EQ 1.
          UPDATE zadlr SET zapdat = wa_adlr1-zapdat
                           zfee   = wa_adlr1-zfee
                           zddno  = wa_adlr1-zddno
                           zddat  = wa_adlr1-zddat
                           zissue = wa_adlr1-zissue
                          zreason = wa_adlr1-zreason
                             zrec = wa_adlr1-zrec
                           zrdate = wa_adlr1-zrdate
                      WHERE zalno = wa_advrh-zalno
                        AND item  = 1
                        AND bukrs = v_bukrs.
          IF sy-subrc IS INITIAL.
            MESSAGE i044(zems).
            CLEAR ok_code.
            CLEAR wa_advrh.
            CLEAR wa_advri.
            REFRESH i_advri.
            CLEAR wa_adlr.
            CLEAR wa_adlr1.
            CLEAR v_rev2.
            CLEAR v_zdesc.
            CLEAR ok_code.
            CLEAR v_item.
            CLEAR v_item1.
            CLEAR v_znomo.
            CLEAR v_znomo1.
            LEAVE TO SCREEN 0.
          ENDIF.
        ENDIF.
      ENDIF.
*--when enter is pressed
    WHEN 'ENTER'.
      IF NOT wa_advrh-zalno IS INITIAL.
        SELECT  item znomo FROM zadlr INTO (wa_adlr-item,
                                            wa_adlr-znomo) WHERE
                                            zalno = wa_advrh-zalno.
          v_item = wa_adlr-item.
          v_znomo = wa_adlr-znomo.
        ENDSELECT.
*  If first revalidation is completed,
*  the details will be displayed
        IF v_item EQ 1 .
*-----Added by Rajesh
          IF wa_adlr1-zrec NE 'X'.
            SELECT SINGLE * FROM zadlr INTO wa_adlr1 WHERE
                                              zalno EQ wa_advrh-zalno
                                              AND item  EQ 1.
            MOVE wa_adlr1-zexpdat TO v_rev2.
            MOVE wa_adlr1-zedate  TO wa_adlr-zedate.
          ENDIF.
        ENDIF.
        IF v_item EQ 2.
*------Added by Rajesh
          IF wa_adlr-zrec NE 'X'.
            SELECT SINGLE * FROM zadlr INTO wa_adlr1 WHERE
                                              zalno EQ wa_advrh-zalno
                                          AND item  EQ 1.
            MOVE wa_adlr1-zexpdat TO v_rev2.
            MOVE wa_adlr1-zedate  TO wa_adlr-zedate.
            SELECT SINGLE * FROM zadlr INTO wa_adlr WHERE
                                              zalno EQ wa_advrh-zalno
                                          AND item  EQ 2.
          ENDIF.
        ENDIF.
*--when ever file number is entered and pressed enter than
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
      CLEAR wa_advrh.
      CLEAR wa_advri.
      REFRESH i_advri.
      CLEAR wa_adlr.
      CLEAR wa_adlr1.
      CLEAR v_rev2.
      CLEAR v_zdesc.
      CLEAR ok_code.
      CLEAR v_item.
      CLEAR v_item1.
      CLEAR v_znomo.
      CLEAR v_znomo1.
      LEAVE TO SCREEN 0.
*--when refresh is pressed
    WHEN 'CLEAR'.
      CLEAR : v_flag,
              ok_code,
              wa_advrh,
              wa_advri,
              v_zdesc.
      CLEAR wa_adlr.
      CLEAR wa_adlr1.
      CLEAR v_rev2.
      CLEAR v_zdesc.
      CLEAR ok_code.
      CLEAR v_item.
      CLEAR v_item1.
      CLEAR wa_advrifinal.
      CLEAR v_znomo.
      CLEAR v_znomo1.
      REFRESH : i_advri,
                i_advrifinal.
*             i_zalno.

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
          AND   zlity EQ 'DFIA'.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH wa_advrh-zalno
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
           FROM zadlr
           INTO v_zalno
          WHERE zalno EQ wa_advrh-zalno.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH wa_advrh-zalno
    'Licence Not yet Revalidated'.
  ENDIF.
ENDMODULE.                 " licence_chk  INPUT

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
