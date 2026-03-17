*----------------------------------------------------------------------*
***INCLUDE Z_FPS_LICV01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  F4HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE f4help INPUT.
v_repid     =  sy-cprog.
  v_dynnr  =   sy-dynnr.
  SELECT *
  FROM zFPS
     INTO TABLE i_f4zFPS.
*
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'DATAB'
      dynpprog        = v_repid
      dynpnr          = v_dynnr
      dynprofield     = 'I_F4ZFPS-DATAB'
      value_org       = 'S'
    TABLES
      value_tab       = i_f4zFPS[]
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDMODULE.                 " F4HELP  INPUT
