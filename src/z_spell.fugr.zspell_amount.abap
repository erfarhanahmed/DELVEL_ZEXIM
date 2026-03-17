FUNCTION zspell_amount.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(AMOUNT) DEFAULT 0
*"  EXPORTING
*"     REFERENCE(WORDS)
*"     REFERENCE(WORT)
*"  EXCEPTIONS
*"      NOT_FOUND
*"      TOO_LARGE
*"----------------------------------------------------------------------


  TABLES : zt015z.

  DATA : BEGIN OF intab OCCURS 10,
          figure,
          place(2) ,
  END OF intab.

  DATA : lin TYPE i.
  DATA : blank(1).
  DATA : flag.
  DATA : temp_place LIKE sy-index.
  DATA : intab1 LIKE intab OCCURS 100 WITH HEADER LINE.
  DATA : i_t015z LIKE zt015z OCCURS 100 WITH HEADER LINE.
  DATA : c1.
  DATA : dem TYPE i VALUE 1.
  DATA : figure TYPE i.
  DATA : text(150).
  DATA : temp_words(50).
  DATA : field(20),
         points(3).
  CLEAR: intab1,i_t015z ,intab.
*End of data declarartion
*Discounting for commas  *
  MOVE amount TO field.
  IF field CA '.'.
    SPLIT field AT '.' INTO field1 dec.
  ELSE.
    MOVE field TO field1.
  ENDIF.

  field = field1.
  dec1 = dec.
  dec2 = dec+1.

  SELECT SINGLE * FROM zt015z WHERE einh = dec1 AND ziff = dec2 AND
                                          spras = 'EN'.
  IF sy-subrc = 0.
    MOVE zt015z-wort TO wort.
  ENDIF.

  REPLACE ';' WITH ' ' INTO wort.

* PERFORM DECIMAL_CONVERSION.

  MOVE wort TO wort1.
  DO 10 TIMES.
*  REPLACE ',' WITH '' INTO FIELD.
    CONDENSE field NO-GAPS.
  ENDDO.
  figure =  STRLEN( field ).
  IF figure GT 9.
    MOVE 'MAX AMOUNT EXCEEDED!' TO words.
    EXIT.
  ENDIF.
*Prepare internal tables

  DO figure TIMES.
    c1 = field.
    intab-figure = field.
    intab-place =  figure - sy-index + 1.
    APPEND intab.
    SHIFT field LEFT BY 1 PLACES.
  ENDDO.

  SELECT * FROM zt015z INTO TABLE i_t015z
                   WHERE spras = 'EN' OR spras = 'E'.
  SORT intab BY place ASCENDING.

  LOOP AT i_t015z WHERE wort = 'ZERO; ' .
    DELETE i_t015z.
  ENDLOOP.

  LOOP AT intab.
    intab-place = intab-place - 1.
    MODIFY intab.
  ENDLOOP.

  LOOP AT intab.
    IF intab-place = 2.
      MOVE 'H' TO intab-place.
      MODIFY intab.
      CONTINUE.
    ENDIF.

    IF intab-place = '3' OR intab-place = '4'.
      MOVE 'T' TO intab-place.
      MODIFY intab.
      CONTINUE.
    ENDIF.

    IF intab-place = '5' OR intab-place = '6'.
      MOVE 'L' TO intab-place.
      MODIFY intab.
      CONTINUE.
    ENDIF.

    IF intab-place > '6' .
      MOVE 'C' TO intab-place.
      MODIFY intab.
      CONTINUE.
    ENDIF.
  ENDLOOP.

  intab1[] = intab[].
  DESCRIBE TABLE intab LINES lin.

* Check up if single digit
  IF lin = 1.
    READ TABLE intab1 INDEX 1.
    READ TABLE i_t015z WITH KEY einh = '0'  ziff = intab-figure.
    MOVE i_t015z-wort TO words.
  ELSE.
    LOOP AT intab.
      IF intab-place = '0'.
        temp_place = intab-place + 1.
        READ TABLE intab1 WITH KEY place = temp_place.
        READ TABLE i_t015z WITH KEY einh = intab1-figure  ziff =
  intab-figure.
        MOVE i_t015z-wort TO words.
      ENDIF.
*Hundreds
      IF intab-place = 'H'.
        IF flag NE intab-place.
*        FLAG = INTAB-PLACE.
          READ TABLE i_t015z WITH KEY einh = 'H'  ziff = intab-figure.
          IF sy-subrc = 0.
*XZ ADDED TO STOP PRINTING ZEROS
            IF words = 'ZERO; '.
              MOVE '' TO words.
            ENDIF.
*xz
* Added by sanjay dasari
            REPLACE '(FEMININE)' WITH '' INTO i_t015z-wort.
* Addition end
            CONCATENATE i_t015z-wort words  INTO words.
          ENDIF.
        ENDIF.
      ENDIF.
*Thousands
      IF intab-place = 'T' AND intab-place NE flag.
        flag = intab-place.
        temp_place = sy-tabix + 1.
        READ TABLE intab1 INDEX temp_place.
        IF sy-subrc EQ 0.
          READ TABLE i_t015z WITH KEY einh = intab1-figure  ziff =
intab-figure.
          IF sy-subrc EQ 0.
*az
            IF words CS 'ZERO; '.
              MOVE '' TO words.
            ENDIF.
*az
            CONCATENATE i_t015z-wort 'THOUSAND ;' words INTO words.
          ENDIF.
        ELSE.
          READ TABLE i_t015z WITH KEY einh = 'T'  ziff = intab-figure.
          CONCATENATE blank words INTO words.
*az
          IF words CS 'ZERO; '.
            MOVE '' TO words.
          ENDIF.
*az contains
          CONCATENATE i_t015z-wort words INTO words.
        ENDIF.
      ENDIF.
*Lakhs
      IF intab-place = 'L' AND intab-place NE flag.
        flag = intab-place.
        temp_place = sy-tabix + 1.
        READ TABLE intab1 INDEX temp_place.
        IF sy-subrc EQ 0.
          READ TABLE i_t015z WITH KEY einh = intab1-figure  ziff =
intab-figure.
          IF sy-subrc EQ 0.
*az
            IF words CS 'ZERO; '.
              MOVE '' TO words.
            ENDIF.
*az
            CONCATENATE i_t015z-wort 'LAKH ;' words INTO words.
          ENDIF.
        ELSE.
          READ TABLE i_t015z WITH KEY einh = '0'  ziff = intab-figure.
*az
          IF words CS 'ZERO; '.
            MOVE '' TO words.
          ENDIF.
*az
          CONCATENATE i_t015z-wort 'LAKH ;' space  words INTO words.
        ENDIF.
      ENDIF.
*Crore
      IF intab-place = 'C' AND intab-place NE flag.
        flag = intab-place.
        temp_place = sy-tabix + 1.
        READ TABLE intab1 INDEX temp_place.
        IF sy-subrc EQ 0.
          READ TABLE i_t015z WITH KEY einh = intab1-figure  ziff =
intab-figure.
          IF sy-subrc EQ 0.

*CONCATENATE ' ' WORDS INTO WORDS.
*az
            IF words CS 'ZERO; '.
              MOVE '' TO words.
            ENDIF.
*az
            CONCATENATE i_t015z-wort 'CRORE ;' words INTO words.
          ENDIF.
        ELSE.
          READ TABLE i_t015z WITH KEY einh = '0'  ziff = intab-figure.
*az
          IF words CS 'ZERO; '.
            MOVE '' TO words.
          ENDIF.
*az
          CONCATENATE i_t015z-wort 'CRORE ;' words INTO words.
        ENDIF.
      ENDIF.
*ENDIF.
    ENDLOOP.
  ENDIF.
*IF NOT I_CRORE IS INITIAL.

*REPLACE ALL ; WITH SPACE AND FORMAT
  figure = figure + 3.
  DO figure TIMES.
    REPLACE ';' WITH ' ' INTO words.
  ENDDO.

ENDFUNCTION.
