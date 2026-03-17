*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z3000'.
  SET TITLEBAR 'Z3000'.

*--Incrementing the application number--*
  IF zdepbaph-zapno IS INITIAL.
    SELECT MAX( zapno )
      INTO v_appno
      FROM zdepbaph.
    IF v_appno = 0.
      MOVE '5000' TO v_appno.
    ENDIF.
    v_appno = v_appno + 1.
    MOVE v_appno TO zdepbaph-zapno.

  ENDIF.


  DESCRIBE TABLE i_dbtab  LINES depbtab-lines.
  IF depbtab-lines >  0.
    depbtab-lines = depbtab-lines + 1.
  ENDIF.

  IF zdepbaph-ztrans = 'X'.
    MOVE 'Transferrable' TO v_tran.
  ELSE.
    MOVE 'Not Transferrable' TO v_tran.
  ENDIF.

  LOOP AT SCREEN.
********commented by ramesh on 24/1/05  as per Mr Kasi Instructions
*--Making Application Fee Field Mandatory
*    IF screen-name = 'ZDEPBAPH-ZFEE'.
*      screen-required = 1.
*      MODIFY SCREEN.
*    ENDIF.
*--Making DD Number Field Mandatory
*    IF screen-name = 'ZDEPBAPH-ZDDNO'.
*      screen-required = 1.
*      MODIFY SCREEN.
*    ENDIF.
*--Making DD Date Field Mandatory
*    IF screen-name = 'ZDEPBAPH-ZDDAT'.
*      screen-required = 1.
*      MODIFY SCREEN.
*    ENDIF.
*--Making Port Number Field Mandatory
    IF screen-name = 'ZDEPBAPH-ZPORT'.
      screen-required = 1.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.
ENDMODULE.                 " STATUS_3000  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  change_attrib  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE change_attrib OUTPUT.

  IF NOT zdepbaph-zfee IS INITIAL.
    IF NOT zdepbaph-zddno IS INITIAL.
      IF NOT zdepbaph-zddat IS INITIAL.
        IF NOT zdepbaph-zport IS INITIAL.
          LOOP AT SCREEN.
            IF NOT zdbtab-vbeln IS INITIAL.
              IF screen-name = 'ZDBTAB-KURRF'.
                screen-required = 1.
                MODIFY SCREEN.
              ENDIF.
            ENDIF.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

*--FOR OBTAINING EXCHANGE RATE FROM MASTER
  IF NOT zdbtab-waers IS INITIAL.
    IF zdbtab-kurrf IS INITIAL.
      CLEAR : it_exch,
              wa_exch.
      SELECT vfrdt
             exleo
        FROM zexmast
        INTO TABLE it_exch
       WHERE curr = zdbtab-waers
         AND vfrdt LE sy-datum.

      IF sy-subrc IS INITIAL.
        IF NOT it_exch IS INITIAL.
          SORT it_exch BY vfrdt DESCENDING.
          READ TABLE it_exch INTO wa_exch INDEX 1.
          MOVE wa_exch-exleo TO zdbtab-kurrf.
        ENDIF.
      ELSE.
*--TO GET EXCHANGE RATE FROM STANDARD SAP
        CLEAR : it_exch,
                wa_exch.
        DATA v_date1(10).
        DATA v_fin(8) TYPE c.
        DATA v_apdt TYPE sy-datum.

        MOVE sy-datum TO v_apdt.
        SELECT gdatu
               ukurs
          FROM tcurr
          INTO TABLE it_exch_t
         WHERE kurst = 'M'
           AND fcurr = zdbtab-waers
           AND tcurr = 'INR'.
*           AND GDATU EQ V_DATE.

        LOOP AT it_exch_t INTO wa_exch_t.
          CALL FUNCTION 'CONVERSION_EXIT_INVDT_OUTPUT'
            EXPORTING
              input  = wa_exch_t-gdatu
            IMPORTING
              output = v_date1.

          CONCATENATE v_date1+6(4) v_date1+3(2) v_date1+0(2)
          INTO v_fin.
          MOVE v_fin TO wa_exch-vfrdt.
          MOVE wa_exch_t-ukurs TO wa_exch-exleo.
          APPEND wa_exch TO it_exch.
          CLEAR wa_exch.
        ENDLOOP.

        IF NOT it_exch IS INITIAL.
          DELETE it_exch WHERE vfrdt GT v_apdt.
          SORT it_exch BY vfrdt DESCENDING.
          READ TABLE it_exch INTO wa_exch INDEX 1.
          MOVE wa_exch-exleo TO zdbtab-kurrf.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

  IF NOT zdbtab-kurrf IS INITIAL.
    zdbtab-zfobinr = zdbtab-zbfob * zdbtab-kurrf.
    IF NOT zdbtab-fkimg IS INITIAL.
      zdbtab-zfobuom = zdbtab-zfobinr / zdbtab-fkimg.
    ENDIF.
  ENDIF.

ENDMODULE.                 " change_attrib  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

ENDMODULE.                 " SET_CURSOR  OUTPUT
