*&---------------------------------------------------------------------*
*&  Include           Z_FMS_LICF01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  SAVE_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data .
  IF NOT wzfms-datab IS INITIAL
  AND wzfms-fmsr IS NOT  INITIAL.
    IF sy-tcode = 'ZSE01'.
      SELECT *
        FROM ztsem
        INTO wa_zfms
        UP TO 1 ROWS
        ORDER BY datab DESCENDING.
      ENDSELECT.
      IF sy-subrc IS INITIAL.
        IF  wzfms-datab GE wa_zfms-datab.
          MOVE wzfms-datab TO v_validfrom.
          v_validfrom = v_validfrom - 1.

          UPDATE ztsem SET datbi = v_validfrom
                       WHERE datab = wa_zfms-datab.

          MOVE : v_validto TO wzfms-datbi,
                 sy-uname TO wzfms-ernam,
                 sy-datum TO wzfms-erdat.

          MODIFY ztsem FROM wzfms.
          IF sy-subrc IS INITIAL.
            MESSAGE s004(zfms).
          ENDIF.
        ELSE.
          SELECT *
              FROM ztsem
              INTO wa_zfms1
              UP TO 1 ROWS
              WHERE datab LE wzfms-datab
              ORDER BY datab DESCENDING.
          ENDSELECT.
        ENDIF.
        MOVE wzfms-datab TO v_validfrom.
        v_validfrom = v_validfrom - 1.

        UPDATE ztsem SET datbi = v_validfrom
        WHERE datab = wa_zfms1-datab.

        MOVE sy-uname TO wzfms-ernam.
        MOVE sy-datum TO wzfms-erdat.
        SELECT *
            FROM ztsem
             INTO wa_zfms1
            UP TO 1 ROWS
            WHERE datab GT wzfms-datab.
        ENDSELECT.
        IF sy-subrc IS INITIAL.
          wzfms-datbi = wa_zfms1-datab.
          wzfms-datbi = wzfms-datbi - 1.
          MODIFY ztsem FROM wzfms.
        ENDIF.
      ELSE.
        MOVE v_validto TO wzfms-datbi.
        MOVE sy-uname TO wzfms-ernam.
        MOVE sy-datum TO wzfms-erdat.

        MODIFY ztsem FROM wzfms.
        IF sy-subrc IS INITIAL.
          MESSAGE s004(zfms).
        ENDIF.
      ENDIF.
    ELSEIF sy-tcode = 'ZSE02'.
      UPDATE ztsem
          SET fmsr = wzfms-fmsr
          WHERE datab = wzfms-datab
          AND datbi = wzfms-datbi.
      IF sy-subrc IS INITIAL.
        MESSAGE s003(zfms).
      ENDIF.

    ENDIF.

  ENDIF.
  LEAVE TO TRANSACTION sy-tcode.

ENDFORM.                    " SAVE_DATA
