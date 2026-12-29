REPORT zmw_audit_load_and_alv.

TABLES: zmw_aud_hdr.

TYPES: BEGIN OF ty_alv,
         light      TYPE char4,
         aud_id     TYPE zmw_aud_id,
         item_no    TYPE zmw_aud_itm-item_no,
         werks      TYPE werks_d,
         lgort      TYPE lgort_d,
         matnr      TYPE matnr,
         meins      TYPE meins,
         book_qty   TYPE menge_d,
         phys_qty   TYPE menge_d,
         var_qty    TYPE menge_d,
         var_pct    TYPE zmw_tol_pct,
         var_status TYPE zmw_var_stat,
         remarks    TYPE char100,
       END OF ty_alv.

DATA: gt_alv TYPE STANDARD TABLE OF ty_alv,
      gs_alv TYPE ty_alv.
