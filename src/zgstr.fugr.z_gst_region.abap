FUNCTION z_gst_region.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IM_SREGIO) TYPE  ZGSTR-SREGIO
*"  EXPORTING
*"     VALUE(EX_GREGIO) TYPE  ZGSTR-GREGIO
*"----------------------------------------------------------------------
* Fetching GST Region from SAP Region
  SELECT SINGLE gregio
           FROM zgstr
           INTO ex_gregio
          WHERE sregio EQ im_sregio.
ENDFUNCTION.
