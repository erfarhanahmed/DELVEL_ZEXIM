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
    IF sy-tcode = 'ZFMS01'.
      SELECT *
      FROM zfms
       INTO wa_zfms
      UP TO 1 ROWS
      ORDER BY datab DESCENDING.
      ENDSELECT.
      IF sy-subrc IS INITIAL.
        IF  wzfms-datab GE wa_zfms-datab.
          MOVE wzfms-datab TO v_validfrom.
          v_validfrom = v_validfrom - 1.
          UPDATE zfms
          SET datbi = v_validfrom
          WHERE fmsln = 'FMS'
          AND datab = wa_zfms-datab.

          wzfms-fmsln = 'FMS'.
          MOVE v_validto TO wzfms-datbi.
          MOVE sy-uname TO wzfms-ernam.
          MOVE sy-datum TO wzfms-erdat.
          MODIFY zfms FROM wzfms.
          IF sy-subrc IS INITIAL.
            MESSAGE s004(zfms).
          ENDIF.
        ELSE.
          SELECT *
           FROM zfms
            INTO wa_zfms1
           UP TO 1 ROWS
           WHERE datab LE wzfms-datab
           ORDER BY datab DESCENDING.
          ENDSELECT.
        ENDIF.
        MOVE wzfms-datab TO v_validfrom.
        v_validfrom = v_validfrom - 1.
        UPDATE zfms
        SET datbi = v_validfrom
        WHERE fmsln = 'FMS'
        AND datab = wa_zfms1-datab.
        wzfms-fmsln = 'FMS'.
        MOVE sy-uname TO wzfms-ernam.
        MOVE sy-datum TO wzfms-erdat.
        SELECT *
            FROM zfms
             INTO wa_zfms1
            UP TO 1 ROWS
            WHERE datab GT wzfms-datab.
        ENDSELECT.
        IF sy-subrc IS INITIAL.
          wzfms-datbi = wa_zfms1-datab.
          wzfms-datbi = wzfms-datbi - 1.
          MODIFY zfms FROM wzfms.
        ENDIF.
      ELSE.
        MOVE v_validto TO wzfms-datbi.
        MOVE sy-uname TO wzfms-ernam.
        MOVE sy-datum TO wzfms-erdat.
        wzfms-fmsln = 'FMS'.
        MODIFY zfms FROM wzfms.
        IF sy-subrc IS INITIAL.
          MESSAGE s004(zfms).
        ENDIF.
      ENDIF.
    ELSEIF sy-tcode = 'ZFMS02'.
      UPDATE zfms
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
