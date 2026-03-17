*&---------------------------------------------------------------------*
*&  Include           ZFCHQ_INCL2
*&---------------------------------------------------------------------*


FORM write_form_element USING ele win.

  CALL FUNCTION 'WRITE_FORM'

       EXPORTING
            element   = ele
            window    = win

       EXCEPTIONS
            element   = 1
            function  = 2
            type      = 3
            unopened  = 4
            unstarted = 5
            window    = 6
            OTHERS    = 7.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM SET_TEXT_VALUE                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ELE                                                           *
*  -->  VAL                                                           *
*---------------------------------------------------------------------*

FORM set_text_value USING ele val.

*DATA:  V_DATE(2) TYPE C,
*        V_MONTH(2) TYPE C,
*        V_YEAR(2) TYPE C.
**        REFDATE LIKE BKPF-BUDAT.
*
*V_DATE = REFDATE+6(2).
*V_MONTH = REFDATE+4(2).
*V_YEAR = REFDATE+2(2).
**CLEAR: REFDATE.
*
*CONCATENATE V_DATE '.' V_MONTH '.' V_YEAR' INTO VAL.

  CALL FUNCTION 'TEXT_SYMBOL_SETVALUE'

       EXPORTING
            name   = ele
            value  = val

       EXCEPTIONS
            OTHERS = 1.

ENDFORM.
