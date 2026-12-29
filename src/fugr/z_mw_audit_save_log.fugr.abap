FUNCTION z_mw_audit_save_log.
  DATA: ls_hdr   TYPE zmw_aud_hdr,
        lt_items TYPE STANDARD TABLE OF zmw_aud_itm,
        ls_item  TYPE zmw_aud_itm,
        lv_matkl TYPE matkl.

  CLEAR: ev_subrc, ev_msg.

  IF is_header-aud_id IS INITIAL OR is_header-werks IS INITIAL.
    ev_subrc = 4.
    ev_msg = 'Audit ID and Plant are required.'.
    RETURN.
  ENDIF.

  ls_hdr = is_header.
  ls_hdr-mandt = sy-mandt.
  IF ls_hdr-created_by IS INITIAL.
    ls_hdr-created_by = sy-uname.
    ls_hdr-created_on = sy-datum.
  ENDIF.
  IF ls_hdr-status IS INITIAL.
    ls_hdr-status = 'OPEN'.
  ENDIF.

  LOOP AT it_items INTO ls_item.
    ls_item-mandt  = sy-mandt.
    ls_item-aud_id = ls_hdr-aud_id.

    SELECT SINGLE matkl FROM mara INTO lv_matkl WHERE matnr = ls_item-matnr.
    IF sy-subrc <> 0.
      CLEAR lv_matkl.
    ENDIF.

    ev_var = ls_item-var_qty.
    ev_pct = ls_item-var_pct.

    ls_item-var_status = zcl_mw_audit_engine=>evaluate_tolerance(
      EXPORTING
        iv_werks = ls_hdr-werks
        iv_matkl = lv_matkl
        iv_pct   = ls_item-var_pct ).

    APPEND ls_item TO lt_items.
  ENDLOOP.

  MODIFY zmw_aud_hdr FROM ls_hdr.
  IF sy-subrc <> 0.
    ROLLBACK WORK.
    ev_subrc = 8.
    ev_msg = 'Error saving audit header.'.
    RETURN.
  ENDIF.

  IF lt_items IS NOT INITIAL.
    MODIFY zmw_aud_itm FROM TABLE lt_items.
    IF sy-subrc <> 0.
      ROLLBACK WORK.
      ev_subrc = 8.
      ev_msg = 'Error saving audit items.'.
      RETURN.
    ENDIF.
  ENDIF.

  COMMIT WORK AND WAIT.
  ev_subrc = 0.
  ev_msg = 'Audit session saved successfully.'.
ENDFUNCTION.
