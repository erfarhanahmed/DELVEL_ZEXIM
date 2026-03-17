*****           Implementation of object type ZMKPF                *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      MATERIALDOCUMENT LIKE MKPF-MBLNR,
      MATDOCUMENTYEAR LIKE MKPF-MJAHR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD GET_MAIL_DETAILS CHANGING CONTAINER.

END_METHOD.
