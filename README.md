# Walmart Marketplace vs. NetSuite Reconciliation System

An automated financial reconciliation and ERP import-generation pipeline built with **PHP 8+**, **MySQL Stored Procedures**, and **PhpSpreadsheet**. The tool reconciles Walmart Seller Center settlement reports against NetSuite ERP exports, surfaces missing transactions and order-level dollar discrepancies, and generates clean NetSuite-ready CSV files for invoices, credit memos, fees, and WFS/FBM adjustments.

> **Portfolio Note:** All client identifiers, credentials, live server endpoints, and proprietary transaction data have been removed or replaced with generic placeholders. `database/schema.sql` contains the complete table and stored-procedure architecture with zero client data.

---

## Key Capabilities

1. **Automated Excel Ingestion (`walmart/upload_walmart_report.php`, `NS/upload_ns_report.php`)**
   - Dynamically reads spreadsheet headers using `PhpOffice\PhpSpreadsheet`, sanitizes column identifiers, recreates staging tables (`walmart_report`, `ns-report`), and batch-inserts rows inside PDO transactions.
2. **Order-Level Variance Dashboard (`difference.php`)**
   - Cross-checks **Sales**, **Refunds**, and **Other** transactions between Walmart and NetSuite.
   - Identifies orders missing in NetSuite, orders missing in Walmart, and line-level amount differences (`> $0.01`), persisting discrepancies to `sale_difference` and `refund_difference`.
3. **Category-Level Financial Summary (`report.php`)**
   - Aggregates Walmart `Amount_Type` totals and maps NetSuite items via `report_maker_mapping`, splitting Invoices vs. Credit Memos to audit net category variances.
4. **Stored-Procedure CSV Export Pipeline (`Sett.php`)**
   - Executes MySQL stored procedures (`idcheck`, `invoice`, `Invoice_fee`, `other`, `Refund`) to categorize missing invoices, marketplace commissions, taxes, WFS fulfillment/return fees, and credit-memo fees.
   - Maps fulfillment modes (`Walmart-fulfilled(WFS)` vs. `Seller Fulfilled`) to target ERP customer/department/location rules and outputs structured CSVs to `exports/`.
5. **Workbook Pivot Analyzer (`walmart/settlement_summary.php`)**
   - Generates instant header-wise and column-wise financial summaries directly from uploaded `.xlsx`/`.xls` workbooks.

---

## Screenshots

### 1. Reconciliation Variance Dashboard (`difference.php`)
Collapsible Sale, Refund, and Other reconciliation cards highlighting missing NetSuite/Walmart orders and penny-level discrepancies.

![Reconciliation Variance Dashboard](docs/screenshots/reconciliation-dashboard.png)

### 2. Mapped Category Financial Summary (`report.php`)
Cross-system aggregation comparing Walmart Marketplace `Amount_Type` totals against mapped NetSuite Invoice and Credit Memo categories (`0.00` net variance check).

![Category Mapping Summary Report](docs/screenshots/category-summary-report.png)

### 3. Excel Ingestion UI (`walmart/upload_walmart_report.php` & `NS/upload_ns_report.php`)
Dynamic `.xls` / `.xlsx` upload interface powered by `PhpSpreadsheet` that normalizes spreadsheet headers and rebuilds staging tables in MySQL.

![Excel Report Upload UI](docs/screenshots/excel-upload-ui.png)

### 4. Stored-Procedure CSV Export Runner (`Sett.php`)
Automated pipeline running MySQL stored procedures and exporting NetSuite-ready CSV batches (`exports/orders/`, `exports/other/`, `exports/refund/`). *(Order IDs and endpoint URLs anonymized for demo.)*

![Settlement Export Runner](docs/screenshots/settlement-export-runner.png)

---

## Project Structure

```text
walmart-netsuite-reconciliation/
├── config/
│   └── database.php                # Centralized .env loader & MySQLi/PDO connection helpers
├── database/
│   ├── schema.sql                  # Full MySQL DDL (28 tables + 9 stored procedures, no client data)
│   └── seed_mappings.sql           # Optional generic Walmart-to-NetSuite fee category mappings
├── docs/
│   └── screenshots/                # Application UI screenshots embedded in README.md
├── NS/
│   ├── composer.json               # PhpSpreadsheet dependency
│   ├── upload_ns_report.php        # NetSuite Excel report uploader -> `ns-report`
│   └── uploads/
├── walmart/
│   ├── composer.json               # PhpSpreadsheet dependency
│   ├── upload_walmart_report.php   # Walmart Excel report uploader -> `walmart_report`
│   ├── settlement_summary.php      # Standalone Excel header & column pivot analyzer
│   └── uploads/
├── exports/                        # Generated NetSuite CSV batches (orders/, refund/, other/)
├── index.php                       # Unified navigation portal
├── difference.php                  # Sale / Refund / Other reconciliation dashboard
├── report.php                      # Mapped category reconciliation summary
├── Sett.php                        # Stored-procedure orchestrator & CSV exporter
├── .env.example                    # Environment configuration template
└── .gitignore
```

---

## Database Architecture (`database/schema.sql`)

- **Core Staging Tables:** `walmart_report`, `ns-report`, `ns-mapping`, `netsuite_report`, `ns_import`
- **Reconciliation & Audit Tables:** `sale_difference`, `refund_difference`, `ns_amt`, `walmart_amt`, `principal_id`, `invoice_missing`, `report_maker`, `report_maker_wa`
- **Lookup & Mapping Tables:** `report_maker_mapping`, `ns_sku`, `sku`, `invoice`, `credit_memo`, `cash_sale`, `cash_refund`
- **Export Queues:** `toimport`, `toimportinv`, `toimportinv_positive`, `toimportinv_positive_nonitemlvl`, `toimportinv_positive_nonitemlvlpos`
- **Stored Procedures:** `idcheck`, `invoice`, `Invoice_fee`, `other`, `Refund`, `Fix`, `Fixer`, `fixer_copy`, `Ship`

---

## Local Setup

1. **Install PHP Dependencies** (required if cloning from Git where `vendor/` is ignored):
   ```bash
   cd walmart && composer install
   cd ../NS && composer install
   ```
2. **Initialize the Database** (MySQL 8+ / MariaDB):
   ```bash
   mysql -u root -p < database/schema.sql
   # Optional: load generic Walmart Marketplace fee category mappings
   mysql -u root -p < database/seed_mappings.sql
   ```
3. **Configure Environment:**
   ```bash
   cp .env.example .env
   ```
   Update `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, and `DB_PASS` in `.env` for your local MySQL instance.
4. **Run Locally:**
   Serve the folder via Apache/XAMPP (`htdocs`) or PHP's built-in server:
   ```bash
   php -S localhost:8000
   ```
   Open `http://localhost:8000/index.php` in your browser.
