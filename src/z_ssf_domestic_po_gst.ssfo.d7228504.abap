*BREAK PMG-BP.
*if WA_HEAD-bukrs eq '1000'.
select SINGLE adrnr
  from t001
  INTO v_adrnr
  where bukrs eq '1000'.

*  SELECT SINGLE ADRNR
*    FROM T001W
*    INTO V_ADRNR1
*    WHERE WERKS EQ

  select SINGLE *
    from adrc
    into CORRESPONDING FIELDS OF wa_hadrc
    WHERE addrnumber eq v_adrnr
    and   langu eq 'EN'.

    if wa_hadrc-region is not INITIAL.
     CALL FUNCTION 'Z_GST_REGION'
       EXPORTING
         im_sregio       = wa_hadrc-region
      IMPORTING
        EX_GREGIO       = wa_hadrc-region
               .
     endif.

    select SINGLE landx
      from t005t
      into v_landx
      where spras eq 'EN'
      and   land1 = wa_hadrc-country.

    select single bezei
      from t005u
      into v_bezei
      where land1 = wa_hadrc-country
      and   bland = wa_hadrc-region
      and   spras = 'EN'.
*endif.














