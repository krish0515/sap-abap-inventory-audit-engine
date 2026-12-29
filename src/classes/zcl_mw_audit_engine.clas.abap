* Export full ZCL_MW_AUDIT_ENGINE source from SE24 if needed.
METHOD calc_variance.
  DATA: lv_abs_var TYPE p LENGTH 10 DECIMALS 3,
        lv_abs_bk  TYPE p LENGTH 10 DECIMALS 3,
        lv_pct     TYPE p LENGTH 10 DECIMALS 2.

  ev_var = iv_phys - iv_book.
  lv_abs_var = abs( ev_var ).
  lv_abs_bk  = abs( iv_book ).

  IF lv_abs_bk = 0.
    IF lv_abs_var = 0.
      ev_pct = '0.00'.
    ELSE.
      ev_pct = '100.00'.
    ENDIF.
  ELSE.
    lv_pct = ( lv_abs_var * 100 ) / lv_abs_bk.
    IF lv_pct > '999.99'.
      ev_pct = '999.99'.
    ELSE.
      ev_pct = lv_pct.
    ENDIF.
  ENDIF.
ENDMETHOD.
