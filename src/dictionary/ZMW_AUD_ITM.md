# Table: ZMW_AUD_ITM (Inventory Audit Discrepancy Items)
- **Delivery Class:** A (Application Table)
- **Data Class:** APPL0 | **Size Category:** 0
- **Foreign Key:** AUD_ID -> ZMW_AUD_HDR (MANDT, AUD_ID)
- **Quantity Ref:** BOOK_QTY, PHYS_QTY, VAR_QTY -> ZMW_AUD_ITM-MEINS

| Field | Key | Data Element | Type | Length |
| :--- | :--- | :--- | :--- | :--- |
| MANDT | Yes | MANDT | CLNT | 3 |
| AUD_ID | Yes | ZMW_AUD_ID | CHAR | 12 |
| ITEM_NO | Yes | /ACCGO/E_DOC_ITEM | NUMC | 6 |
| MATNR | No | MATNR | CHAR | 40 |
| MEINS | No | MEINS | UNIT | 3 |
| BOOK_QTY | No | MENGE_D | QUAN | 13,3 |
| PHYS_QTY | No | MENGE_D | QUAN | 13,3 |
| VAR_QTY | No | MENGE_D | QUAN | 13,3 |
| VAR_PCT | No | ZMW_TOL_PCT | DEC | 5,2 |
| VAR_STATUS | No | ZMW_VAR_STAT | CHAR | 10 |
| REMARKS | No | CHAR100 | CHAR | 100 |
