*----------------------------------------------------------------------*
***INCLUDE Z_EMS_APPLICAION_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.

  CASE ok_code.

    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

    WHEN 'ENTER'.
      CLEAR ok_code.

*--CALLING ADVANCE LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'ADVL'
         AND v_tempcode = 'APCR'.
        CALL TRANSACTION 'ZAPCR1'.
      ENDIF.      "IF v_lity EQ 'ADVL' AND v_tempcode = 'APCR'

*--CALLING ADVCANCE LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'ADVL'
         AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZAPCH1'.
      ENDIF.      "IF v_lity EQ 'ADVL' AND v_tempcode = 'APCH

*--CALLING ADVCANCE LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'ADVL'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZADDP1'.
      ENDIF.      "IF v_lity EQ 'ADVL' AND v_tempcode = 'ADDP'
*--CALLING ADVANCE LICENCE APPLICATION FOR PRINTING--*
      IF v_lity EQ 'ADVL'
        AND v_tempcode EQ 'APPT'.
        CALL TRANSACTION 'ZAFRM'.
      ENDIF.
***************************************************************
*  Added by Raghuveer.N on 14.12.2005
***************************************************************


*--CALLING EPCG LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'EPCG'
         AND v_tempcode = 'APCR'.
        CALL TRANSACTION 'ZEPCGCR1'.
      ENDIF.      "IF v_lity EQ 'ADVL' AND v_tempcode = 'APCR'

*--CALLING EPCG LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'EPCG'
         AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZEPCGCH1'.
      ENDIF.      "IF v_lity EQ 'ADVL' AND v_tempcode = 'APCH

*--CALLING EPCG LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'EPCG'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZEPCGDP1'.
      ENDIF.      "IF v_lity EQ 'ADVL' AND v_tempcode = 'ADDP'


*--BEGIN : FOR DFCE APPLICATION
*--CALLING DFCE LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'DFCE'
         AND v_tempcode = 'APCR'.
        CALL TRANSACTION 'ZDFCECR'.
      ENDIF.      "IF v_lity EQ 'DFCE' AND v_tempcode = 'APCR'

*--CALLING DFCE LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'DFCE'
         AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZDFCECH'.
      ENDIF.      "IF v_lity EQ 'DFCE' AND v_tempcode = 'APCH

*--CALLING DFCE LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'DFCE'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZDFCEDP'.
      ENDIF.      "IF v_lity EQ 'DFCE' AND v_tempcode = 'ADDP'

*--calling DFCE Licence Receive
      IF v_lity EQ 'DFCE'
         AND v_tempcode = 'RVCR'.
        CALL TRANSACTION 'ZDFCERVCR'.
      ENDIF.      "IF v_lity EQ 'ADVL AND v_tempcode = 'RVCR

*--calling DFCE Licence Change after Receive
      IF v_lity EQ 'DFCE'
         AND v_tempcode = 'RVCH'.
        CALL TRANSACTION 'ZDFCERVCH'.
      ENDIF.      "IF v_lity EQ 'ADVL AND v_tempcode = 'RVCH

*--calling DFCE Licence display after Receive
      IF v_lity EQ 'DFCE'
         AND v_tempcode = 'RVDP'.
        CALL TRANSACTION 'ZDFCERVDP'.
      ENDIF.      "IF v_lity EQ 'ADVL AND v_tempcode = 'RVCH

*--END: FOR DFCE APPLICATION


*--BEGIN : FOR EPC APPLICATION
*--CALLING EPC LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'EPC'
         AND v_tempcode = 'APCR'.
        v_flag = 'CR'.
        SET PARAMETER ID 'EPC' FIELD v_flag.
        CALL TRANSACTION 'ZEPC'.
      ENDIF.      "IF v_lity EQ 'DFCE' AND v_tempcode = 'APCR'

*--CALLING EPC LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'EPC'
         AND v_tempcode = 'APCH'.
        v_flag = 'CH'.
        SET PARAMETER ID 'EPC' FIELD v_flag.
        CALL TRANSACTION 'ZEPC'.
      ENDIF.      "IF v_lity EQ 'DFCE' AND v_tempcode = 'APCH

*--CALLING EPC LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'EPC'
         AND v_tempcode = 'APDP'.
        v_flag = 'DP'.
        SET PARAMETER ID 'EPC' FIELD v_flag.
        CALL TRANSACTION 'ZEPC'.
      ENDIF.      "IF v_lity EQ 'DFCE' AND v_tempcode = 'ADDP'

*--calling EPC Licence Receive CREATE
      IF v_lity EQ 'EPC'
         AND v_tempcode = 'RVCR'.
        v_flag = 'RCR'.
        SET PARAMETER ID 'EPC' FIELD v_flag.
        CALL TRANSACTION 'ZEPC'.
      ENDIF.      "v_tempcode = 'RVCR

*--calling EPC Licence Receive CHANGE
      IF v_lity EQ 'EPC'
         AND v_tempcode = 'RVCH'.
        v_flag = 'RCH'.
        SET PARAMETER ID 'EPC' FIELD v_flag.
        CALL TRANSACTION 'ZEPC'.
      ENDIF.      "v_tempcode = 'RVCH

*--calling EPC Licence Receive Display
      IF v_lity EQ 'EPC'
         AND v_tempcode = 'RVDP'.
        v_flag = 'RDP'.
        SET PARAMETER ID 'EPC' FIELD v_flag.
        CALL TRANSACTION 'ZEPC'.
      ENDIF.      "v_tempcode = 'RVDP

*--END: FOR EPC APPLICATION


*--CALLING EPCG LICENCE APPLICATION FOR PRINTING--*
*      IF v_lity EQ 'EPCG'
*        AND v_tempcode EQ 'APPT'.
*        CALL TRANSACTION 'ZAFRM'.
*      ENDIF.

***--calling Target+/DFCE Licence Receive
**      IF v_lity EQ 'DFCE'
**         AND v_tempcode = 'RVCR'.
**        CALL TRANSACTION 'ZTARGETCR'.
**      ENDIF.      "IF v_lity EQ 'EPCG AND v_tempcode = 'RVCR
**
***--calling Target+/DFCE Licence Change after Receive
**      IF v_lity EQ 'DFCE'
**         AND v_tempcode = 'RVCH'.
**        CALL TRANSACTION 'ZTARGETCH'.
**      ENDIF.      "IF v_lity EQ 'EPCG AND v_tempcode = 'RVCH
**
***--calling Target+/DFCE Licence Display
**      IF v_lity EQ 'DFCE'
**         AND v_tempcode = 'RVDP'.
**        CALL TRANSACTION 'ZTARGETDP'.
**      ENDIF.      "IF v_lity EQ 'EPCG AND v_tempcode = 'RVDP
**
***************************************************************
*  End
***************************************************************

*--calling EPCG Licence Receive
      IF v_lity EQ 'EPCG'
         AND v_tempcode = 'RVCR'.
        CALL TRANSACTION 'ZEPCGCR'.
      ENDIF.      "IF v_lity EQ 'EPCG AND v_tempcode = 'RVCR

*--calling EPCG Licence Change after Receive
      IF v_lity EQ 'EPCG'
         AND v_tempcode = 'RVCH'.
        CALL TRANSACTION 'ZEPCGCH'.
      ENDIF.      "IF v_lity EQ 'EPCG AND v_tempcode = 'RVCH

*--calling EPCG Licence Display
      IF v_lity EQ 'EPCG'
         AND v_tempcode = 'RVDP'.
        CALL TRANSACTION 'ZEPCGDP'.
      ENDIF.      "IF v_lity EQ 'EPCG AND v_tempcode = 'RVDP
****************************************************************

*--calling advance Licence Receive
      IF v_lity EQ 'ADVL'
         AND v_tempcode = 'RVCR'.
        CALL TRANSACTION 'ZRVCR1'.
      ENDIF.      "IF v_lity EQ 'ADVL AND v_tempcode = 'RVCR

*--calling advance Licence Change after Receive
      IF v_lity EQ 'ADVL'
         AND v_tempcode = 'RVCH'.
        CALL TRANSACTION 'ZRVCH1'.
      ENDIF.      "IF v_lity EQ 'ADVL AND v_tempcode = 'RVCH

*--calling advance Licence display after Receive
      IF v_lity EQ 'ADVL'
         AND v_tempcode = 'RVDP'.
        CALL TRANSACTION 'ZRVDP1'.
      ENDIF.      "IF v_lity EQ 'ADVL AND v_tempcode = 'RVCH



*--calling advance Licence Utilization
      IF v_lity EQ 'ADVL'
         AND v_tempcode = 'UTCR'.
        CALL TRANSACTION 'ZUTCR1'.
      ENDIF.      "IF v_lity EQ 'ADVL AND v_tempcode = 'UTCR

*--CALLING DEPB LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'DEPB'
         AND v_tempcode = 'APCR'.
        CALL TRANSACTION 'ZDEPBCT'.
      ENDIF.      "IF v_lity EQ 'DEPB' AND v_tempcode = 'APCR'

*--CALLING DEPB LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'DEPB'
         AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZDEPBCH'.
      ENDIF.      "IF v_lity EQ 'DEPB' AND v_tempcode = 'APCH'

*--CALLING DEPB LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'DEPB'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZDEPBDP'.
      ENDIF.      "IF v_lity EQ 'DEPB' AND v_tempcode = 'APDP'

*--calling depb Licence Receive
      IF v_lity EQ 'DEPB'
         AND v_tempcode = 'RVCR'.
        CALL TRANSACTION 'ZDBRVCT'.
      ENDIF.      "IF v_lity EQ 'DEPB' AND v_tempcode = 'RVCR'

*--calling depb Licence Receive change
      IF v_lity EQ 'DEPB'
         AND v_tempcode = 'RVCH'.
        CALL TRANSACTION 'ZDBRVCH'.
      ENDIF.      "IF v_lity EQ 'DEPB' AND v_tempcode = 'RVCH'.


*--calling depb Licence Receive display
      IF v_lity EQ 'DEPB'
         AND v_tempcode = 'RVDP'.
        CALL TRANSACTION 'ZDBRCDP'.
      ENDIF.      "IF v_lity EQ 'DEPB' AND v_tempcode = 'RVDP'
*--DEPB Application Print
      IF v_lity EQ 'DEPB'
        AND v_tempcode EQ 'APPT'.
        CALL TRANSACTION 'ZDEPBPT'.
      ENDIF.

* SFIS
*--CALLING SFIS LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'SFIS'
         AND v_tempcode = 'APCR'.
        CALL TRANSACTION 'ZSFISA01'.
      ENDIF.

*--CALLING SFIS LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'SFIS'
         AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZSFISA02'.
      ENDIF.

*--CALLING SFIS LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'SFIS'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZSFISA03'.
      ENDIF.


*--calling SFIS Licence Receive
      IF v_lity EQ 'SFIS'
         AND v_tempcode = 'RVCR'.
        CALL TRANSACTION 'ZSFISR01'.

      ENDIF.

*--calling SFIS  Licence Receive change
      IF v_lity EQ 'SFIS'
         AND v_tempcode = 'RVCH'.
        CALL TRANSACTION 'ZSFISR02'.

      ENDIF.


*--calling SFIS  Licence Receive display
      IF v_lity EQ 'SFIS'
         AND v_tempcode = 'RVDP'.
        CALL TRANSACTION 'ZSFISR03'.
      ENDIF.

* DBK
*--CALLING DBK LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'DBK'
         AND v_tempcode = 'APCR'.
        CALL TRANSACTION 'ZDBK01'.
      ENDIF.

*--CALLING DBK LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'DBK'
        AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZDBK02'.
      ENDIF.

*--CALLING DBK LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'DBK'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZDBK03'.
      ENDIF.



* FMS
*--CALLING FMS LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'FMS'
         AND v_tempcode = 'APCR'.
*        Added to send the parameter value to next screen 31/5/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 31/5/13
        CALL TRANSACTION 'ZFMSA01'.
      ENDIF.

*--CALLING FMS LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'FMS'
        AND v_tempcode = 'APCH'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFMSA02'.
      ENDIF.

*--CALLING FMS LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'FMS'
         AND v_tempcode = 'APDP'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFMSA03'.
      ENDIF.


*--calling FMS Licence Receive
      IF v_lity EQ 'FMS'
         AND v_tempcode = 'RVCR'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFMSR01'.

      ENDIF.

*--calling FMS  Licence Receive change
      IF v_lity EQ 'FMS'
         AND v_tempcode = 'RVCH'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFMSR02'.

      ENDIF.


*--calling FMS  Licence Receive display
      IF v_lity EQ 'FMS'
         AND v_tempcode = 'RVDP'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFMSR03'.
      ENDIF.

* FPS
*--CALLING FPS LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'FPS'
         AND v_tempcode = 'APCR'.
*        Added to send the parameter value to next screen 31/5/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 31/5/13
        CALL TRANSACTION 'ZFPS01'.
      ENDIF.

*--CALLING FPS LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'FPS'
        AND v_tempcode = 'APCH'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFPS02'.
      ENDIF.

*--CALLING FPS LICENCE APPLICATION DISPLAY  MODE
      IF v_lity EQ 'FPS'
         AND v_tempcode = 'APDP'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFPS03'.
      ENDIF.

*--calling FPS Licence Receive
      IF v_lity EQ 'FPS'
         AND v_tempcode = 'RVCR'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFPSR01'.

      ENDIF.

*--calling FPS  Licence Receive change
      IF v_lity EQ 'FPS'
         AND v_tempcode = 'RVCH'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFPSR02'.

      ENDIF.

*--calling FPS  Licence Receive display
      IF v_lity EQ 'FPS'
         AND v_tempcode = 'RVDP'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZFPSR03'.
      ENDIF.
    if v_lity eq 'FMS'
          AND v_tempcode = 'FSALECR'.
        call transaction 'ZFMSALE'.
      endif.

*     *--fms sale CREATE
      if v_lity eq 'FMS'
          AND v_tempcode = 'FSALECR'.
        call transaction 'ZFMSALE'.
      endif.
*--FMS sale CHANGE
      if v_lity eq 'FMS'
          AND v_tempcode = 'FSALECH'.
        call transaction 'ZFMSALECH'.
      endif.
*--FMS sale DISPLAY
      if v_lity eq 'FMS'
          AND v_tempcode = 'FSALEDP'.
        call transaction 'ZFMSALEDP'.
      endif.

*--fms Purchase CREATE
      if v_lity eq 'FMS'
          AND v_tempcode = 'FPURCR'.
        call transaction 'ZFPURCR'.
      endif.
*--FMS Purchase CHANGE
      if v_lity eq 'FMS'
          AND v_tempcode = 'FPURCH'.
        call transaction 'ZFPURCH'.
      endif.
*--FMS Purchase DISPLAY
      if v_lity eq 'FMS'
          AND v_tempcode = 'FPURDP'.
        call transaction 'ZFPURDP'.
      endif.


*--CALLING DFRC LICENCE APPLICATION CREATE MODE
      IF v_lity EQ 'DFRC'
         AND v_tempcode = 'APCR'.
*        Added to send the parameter value to next screen 3/6/13
        SET PARAMETER ID 'BUK' FIELD v_bukrs.
*        Code ended to send the parameter value to next screen 3/6/13

        CALL TRANSACTION 'ZDFAPCT'.
      ENDIF.      "IF v_lity EQ 'DFRC' AND v_tempcode = 'APCR'

*--CALLING DFRC LICENCE APPLICATION CHANGE MODE
      IF v_lity EQ 'DFRC'
         AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZDFAPCH'.
      ENDIF.      "IF v_lity EQ 'DFRC' AND v_tempcode = 'APCH'

*--CALLING DFRC LICENCE APPLICATION DISPLAY MODE
      IF v_lity EQ 'DFRC'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZDFAPDP'.
      ENDIF.      "IF v_lity EQ 'DFRC' AND v_tempcode = 'APDP'

*--CALLING DFRC LICENCE RECIEVE CREATE MODE
      IF v_lity EQ 'DFRC'
         AND v_tempcode = 'RVCR'.
        CALL TRANSACTION 'ZDFRVCT'.
      ENDIF.      "IF v_lity EQ 'DFRC' AND v_tempcode = 'RVCR'

*--CALLING DFRC LICENCE RECIEVE CHANGE MODE
      IF v_lity EQ 'DFRC'
         AND v_tempcode = 'RVCH'.
        CALL TRANSACTION 'ZDFRVCH'.
      ENDIF.      "IF v_lity EQ 'DFRC' AND v_tempcode = 'RVCH'

*--CALLING DFRC LICENCE RECIEVE DISPLAY MODE
      IF v_lity EQ 'DFRC'
         AND v_tempcode = 'RVDP'.
        CALL TRANSACTION 'ZDFRVDP'.
      ENDIF.      "IF v_lity EQ 'DFRC' AND v_tempcode = 'RVDP'
*--DFRC application Print
      IF v_lity EQ 'DFRC'
        AND v_tempcode EQ 'APPT'.
        CALL TRANSACTION 'ZDFRCPT'.
      ENDIF.

*--redumption ADVL create--*
      IF v_tempcode EQ 'RCREAT'.
        CALL TRANSACTION 'ZREDCR'.
      ENDIF.

*--redumption ADVL change--*
      IF v_tempcode EQ 'RCHANG'.
        CALL TRANSACTION 'ZREDCH'.
      ENDIF.

*--redumption ADVL display--*
      IF v_tempcode EQ 'RDISP'.
        CALL TRANSACTION 'ZREDDP'.
      ENDIF.

*--redumption DFIA create--*
      IF v_tempcode EQ 'DFRCRE'.
        CALL TRANSACTION 'ZDFIAREDCR'.
      ENDIF.

*--redumption DFIA change--*
      IF v_tempcode EQ 'DFRCHA'.
        CALL TRANSACTION 'ZDFIAREDCH'.
      ENDIF.

*--redumption DFIA display--*
      IF v_tempcode EQ 'DFRDIS'.
        CALL TRANSACTION 'ZDFIAREDDP'.
      ENDIF.



*--CALLING EPCG REDEEMPTION CREATE MODE
      IF v_tempcode = 'ERECR'.
        v_flag = 'CR'.
        SET PARAMETER ID 'EPCG' FIELD v_flag.
        CALL TRANSACTION 'ZEPRED'.
      ENDIF.      "IF v_tempcode = 'ERECR'

*--CALLING EPCG REDEEMPTION CREATE MODE
      IF v_tempcode = 'ERECH'.
        v_flag = 'CH'.
        SET PARAMETER ID 'EPCG' FIELD v_flag.
        CALL TRANSACTION 'ZEPRED'.
      ENDIF.      "IF v_tempcode = 'ERECH'

*--CALLING EPCG REDEEMPTION DISPLAY MODE
      IF v_tempcode = 'EREDP'.
        v_flag = 'DP'.
        SET PARAMETER ID 'EPCG' FIELD v_flag.
        CALL TRANSACTION 'ZEPRED'.
      ENDIF.      "IF v_tempcode = 'EREDP'

*--depb sale CREATE
      IF v_tempcode EQ 'SALECR'.
        CALL TRANSACTION 'ZSALECR'.
      ENDIF.
*--depb sale CHANGE
      IF v_tempcode EQ 'SALECH'.
        CALL TRANSACTION 'ZSALECH'.
      ENDIF.
*--depb sale DISPLAY
      IF v_tempcode EQ 'SALEDP'.
        CALL TRANSACTION 'ZSALEDP'.
      ENDIF.
*----------------------------------------*
* Calling DEPB Purchase  Transactions    *
*----------------------------------------*
*--depb Purchase CREATE
      IF v_tempcode EQ 'DPURCR'.
        CALL TRANSACTION 'ZPURCR'.
      ENDIF.
*--depb Purchase CHANGE
      IF v_tempcode EQ 'DPURCH'.
        CALL TRANSACTION 'ZPURCH'.
      ENDIF.
*--depb Purchase DISPLAY
      IF v_tempcode EQ 'DPURDP'.
        CALL TRANSACTION 'ZPURDP'.
      ENDIF.
*********************************************************************
*--HANDLING DFIA

*--CALLING DFIA CREATE MODE
      IF v_lity EQ 'DFIA'
         AND v_tempcode = 'APCR'.
        CALL TRANSACTION 'ZDFIACR1'. "Program Z_EMS_DFIA_AP_CR_MAT
      ENDIF.      "IF v_lity EQ 'DFIA' AND v_tempcode = 'APCR'

*--CALLING DFIA CHANGE MODE
      IF v_lity EQ 'DFIA'
         AND v_tempcode = 'APCH'.
        CALL TRANSACTION 'ZDFIACH1'. "Program Z_EMS_DFIA_AP_CH_MAT
      ENDIF.      "IF v_lity EQ 'DFIA' AND v_tempcode = 'APCH

*--CALLING DFIA DISPLAY  MODE
      IF v_lity EQ 'DFIA'
         AND v_tempcode = 'APDP'.
        CALL TRANSACTION 'ZDFIADP1'. "Program Z_EMS_DFIA_AP_DP_MAT
      ENDIF.      "IF v_lity EQ 'DFIA' AND v_tempcode = 'ADDP'
*--CALLING DFIA FOR PRINTING--*
      IF v_lity EQ 'DFIA'
        AND v_tempcode EQ 'APPT'.
        CALL TRANSACTION 'ZAFRM'.  "Program ZAPP_FRM
      ENDIF.
*--calling DFIA Receive
      IF v_lity EQ 'DFIA'
         AND v_tempcode = 'RVCR'.
        CALL TRANSACTION 'ZDFIARVCR1'. "Program Z_EMS_DFIA_RV_CR_MAT
      ENDIF.      "IF v_lity EQ 'DFIA AND v_tempcode = 'RVCR

*--calling DFIA Change after Receive
      IF v_lity EQ 'DFIA'
         AND v_tempcode = 'RVCH'.
        CALL TRANSACTION 'ZDFIARVCH1'. "Program Z_EMS_DFIA_RV_CH_MAT
      ENDIF.      "IF v_lity EQ 'DFIA AND v_tempcode = 'RVCH

*--calling DFIA display after Receive
      IF v_lity EQ 'DFIA'
         AND v_tempcode = 'RVDP'.
        CALL TRANSACTION 'ZDFIARVDP1'. "Program Z_EMS_DFIA_RV_DP_MAT
      ENDIF.      "IF v_lity EQ 'DFIA AND v_tempcode = 'RVCH

*--calling DFIA Utilization
      IF v_lity EQ 'DFIA'
         AND v_tempcode = 'UTCR'.
        CALL TRANSACTION 'ZUTCR1'. "Program
      ENDIF.      "IF v_lity EQ 'DFIA AND v_tempcode = 'UTCR
*********************************************************************


  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.

ENDMODULE.                 " EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*&      Module  COMPANY_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE company_chk INPUT.
  SELECT SINGLE bukrs
           FROM t001
           INTO v_bukrs1
          WHERE bukrs EQ v_bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e006(zems) WITH v_bukrs.
  ELSE.
    SELECT SINGLE bukrs
             FROM zprofile
             INTO v_bukrs1
            WHERE bukrs EQ v_bukrs.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e005(zems) WITH v_bukrs.
    ENDIF.
  ENDIF.
ENDMODULE.                 " COMPANY_CHK  INPUT
