break pmg-abap02.



select single landx from t005t into v_con_cou
  where land1 eq
wa_zadvmuth_vbeln-ZSLAND1
and spras eq 'EN'.

select single bezei from t005u into
  v_con_reg where bland eq
wa_zadvmuth_vbeln-ZSREGIO
and land1 eq
wa_zadvmuth_vbeln-ZSLAND1
 and spras eq 'EN'.



call function '2054_TRANSLATE_2_UPPERCASE'
  exporting
    i_string            = v_con_cou
 importing
   e_string            = v_con_cou
* EXCEPTIONS
*   ERROR_OCCURED       = 1
*   OTHERS              = 2
          .
if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
endif.



call function '2054_TRANSLATE_2_UPPERCASE'
  exporting
    i_string            = v_con_reg
 importing
   e_string            = v_con_reg
* EXCEPTIONS
*   ERROR_OCCURED       = 1
*   OTHERS              = 2
          .
if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
endif.
































