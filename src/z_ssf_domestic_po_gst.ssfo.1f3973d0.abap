
concatenate Wa_vadrc-name1 Wa_vadrc-name2 into v_name
SEPARATED BY space.
data : v_namev type knvk-namev,
       v_name1 type knvk-name1.

select single namev
             name1
        from knvk
  into  (v_namev,v_name1)
  where lifnr = wa_head-lifnr.

CONCATENATE v_namev v_name1 into v_contact1 SEPARATED BY ' '.














