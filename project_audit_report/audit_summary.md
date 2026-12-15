# Creative Touch Interiors — Project File Usage Audit Summary

- **Audit Date:** 2026-12-03 09:13:39
- **Mode:** Read-Only Inspection (0 files modified, 0 files deleted, 0 DB changes)

## Inventory & Scan Counts

- **Total folders scanned:** 34
- **Total files scanned (inventory total):** 191
- **Total files confirmed `IN USE`:** 143
- **Total confirmed `UNUSED` files:** 0
- **Total `POSSIBLY UNUSED` files:** 16
- **Total `DUPLICATE` candidates (unused exact hash duplicates):** 21 (Total files sharing a hash with >=1 other file: 26)
- **Total `TEMPORARY` files:** 8
- **Total files requiring `MANUAL CHECK`:** 3
- **Total files excluded from scanning:** 554 (`.git/` internal repository files + `project_audit_report/` output folder)
- **Count verification:** `191 == 191` (Inventory matches sum of all classifications)

## Database Table Summary

- **Active Database:** `creative_touch_interiors` (19 tables identified; MySQL was offline during this scan)
- **In Use:** 18 tables actively queried across public & admin modules
- **Legacy / Overlapping:** `leads` (still used by `admin/leads.php` and `admin/includes/sidebar.php`, overlaps with `quote_requests`)
