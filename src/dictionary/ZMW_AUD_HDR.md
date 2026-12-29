# Table: ZMW_AUD_HDR (Inventory Audit Session Header)
- **Delivery Class:** A (Application Table)
- **Data Class:** APPL0 | **Size Category:** 0

| Field | Key | Data Element | Type | Length |
| :--- | :--- | :--- | :--- | :--- |
| MANDT | Yes | MANDT | CLNT | 3 |
| AUD_ID | Yes | ZMW_AUD_ID | CHAR | 12 |
| WERKS | No | WERKS_D | CHAR | 4 |
| LGORT | No | LGORT_D | CHAR | 4 |
| AUD_DATE | No | DATUM | DATS | 8 |
| STATUS | No | ZMW_AUD_STAT | CHAR | 10 |
| CREATED_BY | No | ERNAM | CHAR | 12 |
| CREATED_ON | No | ERDAT | DATS | 8 |
