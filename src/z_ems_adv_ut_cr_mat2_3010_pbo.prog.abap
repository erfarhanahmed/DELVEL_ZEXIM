*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3010_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3010  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3010 OUTPUT.
  SET PF-STATUS 'ZSTATUS_3010'.
  SET TITLEBAR 'ZSTATUS_3010'.
*  break pmg-abap02.

  IF wa_head-fkart EQ 'ZF8E'.
    lv_vbfa_vbeln = ' '.
  ENDIF.
  IF lv_vbfa_vbeln IS INITIAL.
*--geting material group of the invoiced material--*
    SELECT matgrp
           matnr
           maktx
      INTO TABLE i_matgrp
      FROM zmmast
     WHERE matgrp EQ v_matgrp.

*--getting all advance licences of the materials belonging to
*--that material group
    IF NOT i_matgrp IS INITIAL.
      SELECT zflno
             fkimg
             zfobusd
        FROM zadvmh
        INTO TABLE i_advmh
         FOR ALL ENTRIES IN i_matgrp
       WHERE matgrp EQ i_matgrp-matgrp
         AND zlity = zadvmuth-zlity
         AND zflno NE ' '.

      IF NOT sy-subrc IS INITIAL.
        MESSAGE s025(zems)." WITH zadvmuth-matnr.
      ELSE.
        SELECT zflno
               zalno
               zradat
          FROM zadvmrh
          INTO TABLE i_advmrh1
           FOR ALL ENTRIES IN i_advmh
         WHERE zflno EQ i_advmh-zflno
         AND zlity = zadvmuth-zlity.
*--ADDED&COMMENTED BY RAJESH ON 28.10.2004
*         AND ZRADAT IS NOT NULL.
*------------------------------------------
*--TO DELETE THE ADVL APPLIED FOR REDEMPTION
        LOOP AT i_advmrh1 INTO wa_advmrh1.
          IF wa_advmrh1-zradat  NE '00000000'.
            DELETE i_advmrh1 WHERE zflno = wa_advmrh1-zflno.
            DELETE i_advmh WHERE zflno = wa_advmrh1-zflno.
          ENDIF.
        ENDLOOP.
      ENDIF.
    ENDIF.

*--Changed for acl 20.03.2005
*  IF NOT i_matgrp IS INITIAL."--original
*    SELECT *
*      FROM zadvmuth
*      INTO TABLE i_advmuth1
*       FOR ALL ENTRIES IN i_matgrp
**     WHERE matnr EQ i_matgrp-matnr.
**  ENDIF.

    IF NOT i_matgrp IS INITIAL.
      SELECT *
        FROM zmatdesc
        INTO CORRESPONDING FIELDS OF TABLE i_advmuth1
         FOR ALL ENTRIES IN i_matgrp
       WHERE matnr EQ i_matgrp-matnr.
    ENDIF.


*--getting the used licences details--*
    IF NOT i_advmuth1 IS INITIAL.
      SELECT *
        FROM zadvmuti
        INTO TABLE i_advmuti1
         FOR ALL ENTRIES IN i_advmuth1
       WHERE vbeln EQ i_advmuth1-vbeln.
    ENDIF.
  ENDIF.
*--looping all licences of that group and in
*--looping the licences used and calculating
*--balance quantity and appending to the a internal
*--table
  REFRESH i_licences." Added on 04.06.2008
  LOOP AT i_advmh INTO wa_advmh.

    LOOP AT i_advmuti1 INTO wa_advmuti1
                           WHERE zflno EQ wa_advmh-zflno.
      v_bqty  =  v_bqty + wa_advmuti1-fkimg.
      v_bval  =  v_bval + wa_advmuti1-netwr.
    ENDLOOP.
    READ TABLE i_advmrh1 INTO wa_advmrh1 WITH
                                    KEY zflno = wa_advmh-zflno.
    IF sy-subrc IS INITIAL.
      MOVE wa_advmrh1-zalno TO wa_licences-zalno.
    ENDIF.

    MOVE wa_advmh-zflno TO wa_licences-zflno.
    MOVE wa_advmh-fkimg TO wa_licences-afkimg.
    MOVE wa_advmh-zfobusd TO wa_licences-afobusd.
    wa_licences-bfkimg = wa_licences-afkimg - v_bqty.
    wa_licences-bfobusd = wa_licences-afobusd - v_bval.
    IF wa_licences-bfkimg GT 0 AND
       wa_advmrh1-zradat IS INITIAL.  "to avoid list of licences
      "which are already redeemed

      APPEND wa_licences TO i_licences.
    ENDIF.
    CLEAR : wa_licences,
            wa_advmh,
            wa_advmuti1,
            wa_advmrh1,
            v_bqty,
            v_bval.

  ENDLOOP.

ENDMODULE.                 " STATUS_3010  OUTPUT
