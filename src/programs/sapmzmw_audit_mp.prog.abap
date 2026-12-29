PROGRAM sapmzmw_audit_mp.

TABLES: zmw_aud_hdr, zmw_aud_itm.

DATA: ok_code TYPE sy-ucomm,
      save_ok TYPE sy-ucomm.

MODULE status_0100 OUTPUT.
* SET PF-STATUS 'STATUS_0100'.
  SET TITLEBAR 'TITLE_0100'.
ENDMODULE.

MODULE user_command_0100 INPUT.
  save_ok = ok_code.
  CLEAR ok_code.

  CASE save_ok.
    WHEN 'EXIT' OR 'BACK' OR 'CANC'.
      LEAVE PROGRAM.

    WHEN 'SAVE'.
      DATA: lt_items TYPE STANDARD TABLE OF zmw_aud_itm,
            ls_item  TYPE zmw_aud_itm,
            lv_subrc TYPE sysubrc,
            lv_msg   TYPE bapi_msg.

      IF zmw_aud_hdr-aud_id IS INITIAL OR zmw_aud_hdr-werks IS INITIAL.
        MESSAGE 'Enter Audit ID and Plant before saving.' TYPE 'E'.
        RETURN.
      ENDIF.

      ls_item-item_no  = zmw_aud_itm-item_no.
      IF ls_item-item_no IS INITIAL.
        ls_item-item_no = '000010'.
      ENDIF.
      ls_item-matnr    = zmw_aud_itm-matnr.
      ls_item-meins    = zmw_aud_itm-meins.
      ls_item-book_qty = zmw_aud_itm-book_qty.
      ls_item-phys_qty = zmw_aud_itm-phys_qty.
      ls_item-remarks  = zmw_aud_itm-remarks.
      APPEND ls_item TO lt_items.

      CALL FUNCTION 'Z_MW_AUDIT_SAVE_LOG'
        EXPORTING
          is_header = zmw_aud_hdr
        IMPORTING
          ev_subrc  = lv_subrc
          ev_msg    = lv_msg
        TABLES
          it_items  = lt_items.

      IF lv_subrc = 0.
        MESSAGE lv_msg TYPE 'S'.
      ELSE.
        MESSAGE lv_msg TYPE 'E'.
      ENDIF.
  ENDCASE.
ENDMODULE.
