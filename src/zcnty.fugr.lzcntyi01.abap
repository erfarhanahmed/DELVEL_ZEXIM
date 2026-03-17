*----------------------------------------------------------------------*
***INCLUDE LZCNTYI01 .
*----------------------------------------------------------------------*

*{   INSERT         EBDK900335                                        1
*&---------------------------------------------------------------------*
*&      Module  GET_COUNTRY_NAME  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_country_name INPUT.
  IF NOT zcnty-land1 IS INITIAL.
    SELECT SINGLE landx
             FROM t005t
             INTO zcnty-landx
            WHERE spras EQ sy-langu
             AND  land1 EQ zcnty-land1.
  ENDIF.
ENDMODULE.                 " GET_COUNTRY_NAME  INPUT

*}   INSERT
