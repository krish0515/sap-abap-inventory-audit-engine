# Multi-Warehouse Inventory Audit & Stock Discrepancy Engine (SAP ABAP)

An end-to-end SAP ABAP project built in SAP GUI to log warehouse cycle counts, evaluate stock variances against configurable plant/material-group tolerances, persist audit trails transactionally, and review exceptions in an ALV cockpit.

## Key Features
- **Custom ABAP Dictionary Schema (`SE11`):** Domains with fixed values, data elements, foreign keys, quantity reference fields (`MEINS`), and transparent tables (`ZMW_AUD_TOL`, `ZMW_AUD_HDR`, `ZMW_AUD_ITM`).
- **OO-ABAP Business Engine (`SE24`):** `ZCL_MW_AUDIT_ENGINE` separates variance calculation (`CALC_VARIANCE`) and tolerance classification (`EVALUATE_TOLERANCE`) from UI logic.
- **Transactional Function Module (`SE37`):** `Z_MW_AUDIT_SAVE_LOG` validates inputs, enriches material group data from `MARA`, and persists header/item records atomically using `COMMIT WORK AND WAIT` / `ROLLBACK WORK`.
- **Interactive Dialog Transaction (`SE80`/`SE51`/`SE93`):** Custom T-code `ZMW_AUDIT` (`SAPMZMW_AUDIT_MP`, Screen `0100`) with `Save Audit` and `Exit` pushbuttons.
- **ALV Exception Cockpit (`SE38`):** `ZMW_AUDIT_LOAD_AND_ALV` using `CL_SALV_TABLE` with traffic-light status icons.

## Screenshots

### 1. Package & Database Schema (`SE80` & `SE11`)
![Package Structure](docs/screenshots/01-package-structure.png)
![ZMW_AUD_TOL](docs/screenshots/02-table-zmw-aud-tol.png)
![ZMW_AUD_HDR](docs/screenshots/03-table-zmw-aud-hdr.png)
![ZMW_AUD_ITM](docs/screenshots/04-table-zmw-aud-itm.png)

### 2. Business Logic (`SE24` OO-ABAP & `SE37` Function Module)
![CALC_VARIANCE Method](docs/screenshots/05-class-calc-variance.png)
![Z_MW_AUDIT_SAVE_LOG Part 1](docs/screenshots/06-fm-save-log-part1.png)
![Z_MW_AUDIT_SAVE_LOG Part 2](docs/screenshots/06-fm-save-log-part2.png)

### 3. Custom Dialog Transaction (`ZMW_AUDIT` - Screen `0100`)
![ZMW_AUDIT Entry Screen](docs/screenshots/09-tcode-zmw-audit.png)

### 4. ALV Discrepancy Cockpit (`ZMW_AUDIT_LOAD_AND_ALV`)
![ALV Cockpit Multi-Row](docs/screenshots/07-alv-multi-row.png)
![ALV Manual Entry AUD-003](docs/screenshots/08-alv-manual-entry.png)
