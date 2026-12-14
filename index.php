<?php
// Landing navigation portal for the Walmart vs. NetSuite Reconciliation Suite
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Walmart vs. NetSuite Reconciliation Suite</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif;
            background: #f4f6f9;
            color: #1f2937;
            margin: 0;
            padding: 40px 20px;
        }
        .container {
            max-width: 920px;
            margin: 0 auto;
        }
        h1 {
            margin-bottom: 8px;
            color: #111827;
        }
        .subtitle {
            color: #4b5563;
            margin-bottom: 32px;
        }
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 18px;
        }
        .card {
            background: #fff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
            border: 1px solid #e5e7eb;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .card h2 {
            font-size: 18px;
            margin: 0 0 8px 0;
            color: #1e3a8a;
        }
        .card p {
            font-size: 14px;
            color: #4b5563;
            line-height: 1.5;
            margin: 0 0 16px 0;
        }
        .btn {
            display: inline-block;
            text-decoration: none;
            background: #2563eb;
            color: #fff;
            padding: 9px 14px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            text-align: center;
        }
        .btn:hover {
            background: #1d4ed8;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Walmart vs. NetSuite Reconciliation Suite</h1>
    <p class="subtitle">Automated settlement ingestion, ERP variance analysis, category mapping, and NetSuite CSV export pipeline.</p>

    <div class="grid">
        <div class="card">
            <div>
                <h2>1. Upload Walmart Report</h2>
                <p>Parse Walmart Marketplace Excel settlement reports via PhpSpreadsheet and load normalized records into <code>walmart_report</code>.</p>
            </div>
            <a class="btn" href="walmart/upload_walmart_report.php">Open Uploader</a>
        </div>

        <div class="card">
            <div>
                <h2>2. Upload NetSuite Report</h2>
                <p>Batch-ingest NetSuite transaction exports (.xls/.xlsx) into <code>ns-report</code> using transactional PDO prepared statements.</p>
            </div>
            <a class="btn" href="NS/upload_ns_report.php">Open Uploader</a>
        </div>

        <div class="card">
            <div>
                <h2>3. Variance Dashboard</h2>
                <p>Compare Sales, Refunds, and Other adjustments across Walmart and NetSuite to surface missing orders and penny/amount mismatches.</p>
            </div>
            <a class="btn" href="difference.php">Open Dashboard</a>
        </div>

        <div class="card">
            <div>
                <h2>4. Category Mapping Report</h2>
                <p>Aggregate Walmart amount types against mapped NetSuite line items (invoices vs. credit memos) and calculate category variances.</p>
            </div>
            <a class="btn" href="report.php">View Summary</a>
        </div>

        <div class="card">
            <div>
                <h2>5. Settlement Export Runner</h2>
                <p>Execute MySQL stored procedures (<code>idcheck</code>, <code>invoice</code>, <code>Invoice_fee</code>, <code>other</code>, <code>Refund</code>) and export NetSuite-ready CSVs.</p>
            </div>
            <a class="btn" href="Sett.php">Run Exports</a>
        </div>

        <div class="card">
            <div>
                <h2>6. Settlement Excel Analyzer</h2>
                <p>Generate instant header-wise and fulfillment-type pivot summaries directly from an uploaded Walmart settlement workbook.</p>
            </div>
            <a class="btn" href="walmart/settlement_summary.php">Analyze Excel</a>
        </div>
    </div>
</div>
</body>
</html>
