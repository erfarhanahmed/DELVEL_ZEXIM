*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_POV_3000
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
***INCLUDE Z_SD_M_20030005_POV_3000 .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  GET_F4_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module GET_F4_HELP input.
  MOVE SY-REPID TO V_REPID.
  MOVE SY-DYNNR TO V_DYNNR.

  DATA : BEGIN OF F4_VBRK OCCURS 0,
           VBELN  TYPE  VBRK-VBELN,
           VKORG  TYPE  VBRK-VKORG,
           LAND1  TYPE  VBRK-LAND1,
           WAERK  TYPE  VBRK-WAERK,
           FKDAT  TYPE  VBRK-FKDAT,
         END OF F4_VBRK.
  DATA : BEGIN OF IT_VBELN OCCURS 0,
           VBELN TYPE VBRK-VBELN,
         END OF IT_VBELN.
  CLEAR : F4_VBRK[],
          F4_VBRK,
          IT_VBELN[],
          IT_VBELN.
  SELECT VBELN
         VKORG
         LAND1
         WAERK
         FKDAT
    FROM VBRK
    INTO TABLE F4_VBRK
   WHERE LAND1 NE 'IN'.

  SELECT VBELN
    FROM ZSDTANNXINV
    INTO TABLE IT_VBELN.

  LOOP AT F4_VBRK.
    READ TABLE IT_VBELN WITH KEY VBELN = F4_VBRK-VBELN.
    IF SY-SUBRC IS INITIAL.
      DELETE F4_VBRK WHERE VBELN = IT_VBELN-VBELN.
    ENDIF.
  ENDLOOP.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = v_repid
      dynpnr          = v_dynNR
      dynprofield     = 'WA_ZSDTANNXINV-VBELN'
      window_title    = 'Billing Documents Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = F4_vBRK[]
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


endmodule.                 " GET_F4_HELP  INPUT
