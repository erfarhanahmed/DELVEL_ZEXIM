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
*--when save is pressed
  WHEN 'SAVE'.
    IF WA_ADVRH-ZALNO IS INITIAL.
*       v_select = 1.
      MESSAGE I042(ZEMS).
    ELSE.
      CLEAR V_ITEM.
*--when ever save button is pressed than its corresponding
*--data is filled to the final internal table to insert the values
*--into the database.
      CLEAR ok_code.
      SELECT  item FROM zadlr INTO wa_adlr-item WHERE
                                            zalno = wa_advrh-zalno.
        v_item = v_item + wa_adlr-item.
      ENDSELECT.

      IF V_ITEM LE 2.
        WA_ADLR-ZALNO = WA_ADVRH-ZALNO.
        WA_ADLR-ITEM =  V_ITEM + 1.
*------------Added by Rajesh
        IF WA_ADLR-ITEM EQ 1.
          MOVE V_REV2 TO WA_ADLR-ZEXPDAT.
          MOVE WA_ADLR1-ZAPDAT TO WA_ADLR-ZAPDAT.
          MOVE WA_ADLR1-ZFEE TO WA_ADLR-ZFEE.
          MOVE WA_ADLR1-ZDDNO TO WA_ADLR-ZDDNO.
          MOVE WA_ADLR1-ZDDAT TO WA_ADLR-ZDDAT.
          MOVE WA_ADLR1-ZISSUE TO WA_ADLR-ZISSUE.
          MOVE WA_ADLR1-ZREASON TO WA_ADLR-ZREASON.
        ENDIF.
        IF WA_ADLR-ITEM EQ 2.
           MOVE '12' TO wa_adlr-znomo.
        ENDIF.
        MOVE v_bukrs TO WA_ADLR-BUKRS.
        IF v_znomo NE '12'.
           INSERT INTO zADLR VALUES wa_ADLR.
           IF SY-SUBRC IS INITIAL.
              MESSAGE I039(ZEMS).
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
              LEAVE TO sCREEN 0.
           ENDIF.
        ELSE.
           MESSAGE E038(ZEMS).
        ENDIF.

      ELSE.
        MESSAGE E038(ZEMS).
      ENDIF.
    ENDIF.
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
*        MOVE SY-DATUM TO WA_ADLR-ZAPDAT.
      endif.
      if v_item eq 2 OR v_znomo EQ '12'.
        message i038(zems).
*------Added by Rajesh
        select single * from zadlr into wa_adlr1 where
                                          zalno EQ wa_advrh-zalno
                                          and item  eq 1.
        select single * from zadlr into wa_adlr where
                                          zalno EQ wa_advrh-zalno
                                          and item  eq 2.
      endif.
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

******* for revalidation date.

      select SINGLE item from zadlr into V_ITEM where
                                          zalno = wa_advrh-zalno.
      IF V_ITEM = SPACE.
*--If licence date is available than revalidation date is calculated
        IF NOT wa_advrh-zEXDAT IS INITIAL .
        IF NOT wa_adlr-znomo IS INITIAL.
           IF wa_adlr-znomo EQ '6'.
*------IF V_ITEM IS SPACE THEN WA_ADLR1-ZAPDAT IS CURRENT DATE
            MOVE SY-DATUM TO WA_ADLR1-ZAPDAT.

             CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
             EXPORTING
                v_date       = wa_advrh-ZEXDAT
                v_months     = '6'
             IMPORTING
                e_date       = v_rev2
             EXCEPTIONS
                not_positive = 1
                OTHERS       = 2.
             IF sy-subrc <> 0.
                MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
              ENDIF.
              IF wa_advrh-ZEXDAT+4(2) EQ '5'.
                V_REV2(4) =  V_REV2(4) - 1.
              ENDIF.
              IF wa_advrh-ZEXDAT+4(2) EQ '11'.
                V_REV2(4) =  V_REV2(4) + 1.
              ENDIF.
            ELSEIF wa_adlr-znomo EQ '12'.
*------IF V_ITEM IS SPACE THEN WA_ADLR1-ZAPDAT IS CURRENT DATE
              MOVE SY-DATUM TO WA_ADLR1-ZAPDAT.

             CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
             EXPORTING
                v_date       = wa_advrh-ZEXDAT
                v_months     = '12'
             IMPORTING
                e_date       = v_rev2
             EXCEPTIONS
                not_positive = 1
                OTHERS       = 2.
             IF sy-subrc <> 0.
                MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
              ENDIF.
            ENDIF.
            IF wa_advrh-ZEXDAT+4(2) EQ '11'.
               v_rev2(4) =  v_rev2(4) - 1.
            ENDIF.

          ENDIF.
        ENDIF.
      ELSE.
*----------Commented by Rajesh
      select single zexpdat from zadlr into v_rev2 where
                                          zalno = wa_advrh-zalno.
*------------------
*--If licence date is available than revalidation date is calculated
*      IF NOT wa_advrh-zEXDAT IS INITIAL .
       IF NOT wa_adlr-znomo IS INITIAL.
          IF wa_adlr-znomo EQ '6'.
             MOVE SY-DATUM TO WA_ADLR-ZAPDAT.
             CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
                 EXPORTING
                   v_date       = wa_advrh-ZEXDAT
                   v_months     = '12'
                 IMPORTING
                   e_date       = wa_adlr-zexpdat
                   EXCEPTIONS
                   not_positive = 1
                   OTHERS       = 2.
             IF sy-subrc <> 0.
                MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                         WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
             ENDIF.
             IF wa_advrh-ZEXDAT+4(2) EQ '11'.
                     wa_adlr-zexpdat(4) =  wa_adlr-zexpdat(4) - 1.
                  ENDIF.
             ENDIF.
          ENDIF.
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
            v_zdesc.
            CLEAR WA_ADLR.
    CLEAR WA_ADLR1.
    CLEAR V_REV2.
    CLEAR V_ZDESC.
    CLEAR ok_code.
    CLEAR V_ITEM.
    CLEAR V_ITEM1.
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
           FROM ZADVMRH
           INTO v_zalno
          WHERE zalno EQ wa_advrh-zalno.
*            AND zexdat LE sy-datum.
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
           FROM ZADVMRH
           INTO v_zalno
          WHERE zalno EQ wa_advrh-zalno
            AND zexdat LE sy-datum.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH WA_ADVRH-ZALNO
    'Licence Not yet Expired'.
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
ENDMODULE.                 " licence_chk  INPUT
