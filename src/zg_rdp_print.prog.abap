*&---------------------------------------------------------------------*
*& Report  ZG_RDP_PRINT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZG_RDP_PRINT.

*DATA : file_exp TYPE string.

DATA: wa_user    TYPE zta_qm_rdp.
DATA: wa_reprint TYPE zta_qm_rdp_01.

DATA file_name  LIKE  rlgrap-filename.

PARAMETERS file_exp TYPE string NO-DISPLAY.
IF file_exp IS NOT INITIAL.

  SELECT SINGLE * FROM  zta_qm_rdp INTO wa_user
                  WHERE bname  = sy-uname.

  DO 3 TIMES.
    WAIT UP TO 2 SECONDS.
  ENDDO.
  file_name = file_exp.

  CALL FUNCTION 'GUI_DELETE_FILE'
    EXPORTING
      file_name = file_name
    EXCEPTIONS
      failed    = 1
      OTHERS    = 2.
  IF sy-subrc <> 0.
    WRITE :/ 'Word file Successfully Deleted'.
  ENDIF.

*- For QC user, the TDS PDF should print directly..
*- For QA user, the TDS PDF should open,
*- to get open PDF, will have option of printing specific pages...
  IF wa_user-zzdept EQ 'PRINT'.
    CALL METHOD cl_gui_frontend_services=>execute
      EXPORTING
        document               = 'C:\temp\RDP.PDF' "'C:\dms\_PMGBP07.pdf'"'C:\temp\RDP.PDF'
*       application            =
*       parameter              =
*       default_directory      =
*       maximized              =
*       minimized              =
*       synchronous            =
        operation              = 'PRINT'
      EXCEPTIONS
        cntl_error             = 1
        error_no_gui           = 2
        bad_parameter          = 3
        file_not_found         = 4
        path_not_found         = 5
        file_extension_unknown = 6
        error_execute_failed   = 7
        synchronous_failed     = 8
        not_supported_by_gui   = 9
        OTHERS                 = 10.
    IF sy-subrc <> 0.
      WRITE :/ 'PDF Printing error'.
    ENDIF.
  ELSE.
    CALL METHOD cl_gui_frontend_services=>execute
      EXPORTING
        document               = 'C:\temp\RDP.PDF' "'C:\dms\_PMGBP07.pdf'"'C:\temp\RDP.PDF'
*       application            =
*       parameter              =
*       default_directory      =
*       maximized              =
*       minimized              =
*       synchronous            =
        operation              = 'OPEN'
      EXCEPTIONS
        cntl_error             = 1
        error_no_gui           = 2
        bad_parameter          = 3
        file_not_found         = 4
        path_not_found         = 5
        file_extension_unknown = 6
        error_execute_failed   = 7
        synchronous_failed     = 8
        not_supported_by_gui   = 9
        OTHERS                 = 10.
    IF sy-subrc <> 0.
      WRITE :/ 'PDF opening error'.
    ENDIF.

  ENDIF.

  IF wa_user-zzdept EQ 'QC'.
    WAIT UP TO 20 SECONDS.
    CALL FUNCTION 'GUI_DELETE_FILE'
      EXPORTING
        file_name = 'C:\temp\RDP.PDF'"'C:\dms\_PMGBP07.pdf' "'C:\temp\RDP.PDF'
      EXCEPTIONS
        failed    = 1
        OTHERS    = 2.
    IF sy-subrc <> 0.
      WRITE :/ 'PDF Successfully processed'.
    ENDIF.
  ELSE.
    WAIT UP TO 30 SECONDS.
    CALL FUNCTION 'GUI_DELETE_FILE'
      EXPORTING
        file_name = 'C:\temp\RDP.PDF'"'C:\dms\_PMGBP07.pdf'"'C:\temp\RDP.PDF'
      EXCEPTIONS
        failed    = 1
        OTHERS    = 2.
    IF sy-subrc <> 0.
      WRITE :/ 'PDF Successfully processed'.
    ENDIF.
  ENDIF.
ENDIF.
