
data : v_mrkno TYPE zadvitm-mrkno.

READ TABLE i_zadvitm INTO w_zadvitm
                     WITH KEY vbeln = wa_vbrp-vbeln
                              posnr = wa_vbrp-posnr.




















