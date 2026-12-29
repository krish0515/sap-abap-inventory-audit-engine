# System Architecture

## Layered Design
```text
+------------------------------------------------------------+
|                    Presentation Layer                      |
|  - Custom Transaction ZMW_AUDIT (SAPMZMW_AUDIT_MP / 0100)  |
|  - ALV Exception Cockpit (ZMW_AUDIT_LOAD_AND_ALV)          |
+----------------------------+-------------------------------+
                             |
                             v
+------------------------------------------------------------+
|               Application / Domain Layer                   |
|  - Z_MW_AUDIT_SAVE_LOG (SE37 Transactional Wrapper)        |
|  - ZCL_MW_AUDIT_ENGINE (SE24 OO-ABAP Calculation Engine)   |
+----------------------------+-------------------------------+
                             |
                             v
+------------------------------------------------------------+
|                  Persistence Layer (SE11)                  |
|  - ZMW_AUD_HDR (Audit Header)                              |
|  - ZMW_AUD_ITM (Audit Items, FK -> ZMW_AUD_HDR)            |
|  - ZMW_AUD_TOL (Tolerance Config by Plant & Mat. Group)    |
+------------------------------------------------------------+
```

## End-to-End Flow
1. Auditor submits a session header and count line via `ZMW_AUDIT` or seeds test data via `ZMW_AUDIT_LOAD_AND_ALV`.
2. `Z_MW_AUDIT_SAVE_LOG` validates mandatory fields, reads `MARA-MATKL`, and calls `ZCL_MW_AUDIT_ENGINE`.
3. `ZCL_MW_AUDIT_ENGINE` computes `VAR_QTY`, `VAR_PCT`, and classifies `MATCH` / `MINOR` / `MAJOR` using `ZMW_AUD_TOL` (falling back to 2.00% / 5.00%).
4. Records persist atomically with `COMMIT WORK AND WAIT` / `ROLLBACK WORK`.
5. `ZMW_AUDIT_LOAD_AND_ALV` renders results using `CL_SALV_TABLE` with traffic-light icons.
