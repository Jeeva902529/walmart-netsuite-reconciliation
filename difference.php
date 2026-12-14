<?php
require_once __DIR__ . '/config/database.php';
$mysqli = getMysqliConnection();
?>

<!DOCTYPE html>
<html>
<head>
<title>Walmart vs NetSuite Reconciliation</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    margin: 0;
    padding: 20px;
}

h1 {
    text-align: center;
    margin-bottom: 40px;
}

.card {
    background: white;
    padding: 20px;
    margin-bottom: 40px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.08);
}

.card > .card-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    cursor: pointer;
    user-select: none;
    padding-bottom: 10px;
    border-bottom: 2px solid #eee;
}

.card > .card-header h2 {
    margin: 0;
}

.card-toggle-icon {
    font-size: 20px;
    color: #666;
    transition: transform 0.2s;
}

.card-body {
    margin-top: 15px;
}

/* Summary bar */
.summary-bar {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
    margin-bottom: 10px;
}

.summary-pill {
    display: flex;
    align-items: center;
    gap: 8px;
    background: #f0f4ff;
    border-radius: 20px;
    padding: 6px 14px;
    font-size: 13px;
    font-weight: 600;
    color: #333;
    border: 1px solid #dde4f7;
}

.summary-pill .pill-count {
    background: #2c3e50;
    color: white;
    border-radius: 50%;
    width: 22px;
    height: 22px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    font-size: 12px;
}

.summary-pill.warn .pill-count  { background: #e67e22; }
.summary-pill.danger .pill-count { background: #c62828; }
.summary-pill.ok .pill-count    { background: #2e7d32; }

/* Section collapsible */
.section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: 22px;
    cursor: pointer;
    user-select: none;
    padding: 8px 10px;
    background: #f7f8fa;
    border-radius: 6px;
    border: 1px solid #e0e0e0;
}

.section-header:hover {
    background: #eef0f4;
}

.section-title {
    font-weight: bold;
    color: #444;
    font-size: 14px;
}

.section-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
}

.badge {
    padding: 2px 8px;
    border-radius: 10px;
    font-size: 12px;
    font-weight: bold;
    color: white;
}

.badge-none   { background: #2e7d32; }
.badge-warn   { background: #e67e22; }
.badge-danger { background: #c62828; }

.toggle-icon {
    font-size: 14px;
    color: #888;
    margin-left: 10px;
    transition: transform 0.2s;
}

.section-content {
    overflow: hidden;
    transition: max-height 0.3s ease;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 10px;
}

th {
    background: #2c3e50;
    color: white;
    padding: 8px;
    font-size: 14px;
}

td {
    padding: 8px;
    border-bottom: 1px solid #eee;
    font-size: 14px;
}

tr:nth-child(even) { background: #f9f9f9; }
tr:hover { background: #f1f1f1; }

.no-record {
    padding: 10px;
    background: #e8f5e9;
    color: #2e7d32;
    border-radius: 5px;
    margin-top: 10px;
}

.difference {
    font-weight: bold;
    color: #c62828;
}

.total-row {
    background: #fff3cd !important;
    font-weight: bold;
}
</style>
</head>

<body>

<h1>Walmart vs NetSuite Reconciliation Dashboard</h1>

<?php
$mysqli->query("
CREATE TABLE IF NOT EXISTS sale_difference (
    orderid VARCHAR(100),
    ns_amount DECIMAL(18,2),
    wa_amount DECIMAL(18,2),
    difference DECIMAL(18,2)
)");

$mysqli->query("
CREATE TABLE IF NOT EXISTS refund_difference (
    orderid VARCHAR(100),
    ns_amount DECIMAL(18,2),
    wa_amount DECIMAL(18,2),
    difference DECIMAL(18,2)
)");
$mysqli->query("TRUNCATE sale_difference");
$mysqli->query("TRUNCATE refund_difference");
function runDifferenceCheck($mysqli, $type)
{
    $mysqli->query("TRUNCATE ns_amt");
    $mysqli->query("TRUNCATE walmart_amt");

    if ($type == "Sale") {
        $mysqli->query("INSERT INTO walmart_amt SELECT Purchase_Order__, SUM(Amount) FROM walmart_report WHERE Amount_Type LIKE 'product%' AND Transaction_Type = 'Sale' GROUP BY Purchase_Order__");
        $mysqli->query("INSERT INTO ns_amt SELECT NetSuite_Connector_Storefront_Order_Number, SUM(Amount) FROM `ns-report` WHERE `Item` NOT LIKE 'w%' AND `Type` LIKE 'Invoice%' GROUP BY NetSuite_Connector_Storefront_Order_Number");
    }

    if ($type == "Refund") {
        $mysqli->query("INSERT INTO walmart_amt SELECT Purchase_Order__, SUM(Amount) FROM walmart_report WHERE Amount_Type LIKE 'product%' AND Transaction_Type = 'refund' GROUP BY Purchase_Order__");
        $mysqli->query("INSERT INTO ns_amt SELECT NetSuite_Connector_Storefront_Order_Number, SUM(Amount) FROM `ns-report` WHERE `Item` NOT LIKE 'w%' AND `Type` LIKE 'Credit%' GROUP BY NetSuite_Connector_Storefront_Order_Number");
    }

    if ($type == "Other") {
        $mysqli->query("TRUNCATE principal_id");
        $mysqli->query("INSERT INTO principal_id SELECT DISTINCT Purchase_Order__ FROM walmart_report WHERE Amount_Type LIKE 'product%'");
        $mysqli->query("INSERT INTO walmart_amt SELECT Purchase_Order__, SUM(Amount) FROM walmart_report WHERE Purchase_Order__ NOT IN (SELECT Purchase_Order__ FROM principal_id) GROUP BY Purchase_Order__");
        $mysqli->query("INSERT INTO ns_amt SELECT NetSuite_Connector_Storefront_Order_Number, SUM(Amount) FROM `ns-report` WHERE NetSuite_Connector_Storefront_Order_Number NOT IN (SELECT Purchase_Order__ FROM principal_id) GROUP BY NetSuite_Connector_Storefront_Order_Number");
        $mysqli->query("UPDATE walmart_amt SET amount = -amount");
    }

    // Fetch counts + totals for summary
    $missingNS   = $mysqli->query("SELECT COUNT(*) as cnt, COALESCE(SUM(amount),0) as total FROM walmart_amt WHERE orderid NOT IN (SELECT orderid FROM ns_amt)")->fetch_assoc();
    $missingWA   = $mysqli->query("SELECT COUNT(*) as cnt, COALESCE(SUM(amount),0) as total FROM ns_amt WHERE orderid NOT IN (SELECT orderid FROM walmart_amt)")->fetch_assoc();
    $diffResult  = $mysqli->query("SELECT COUNT(*) as cnt, COALESCE(SUM(ROUND(a.amount,2) - ROUND(b.amount,2)),0) as total FROM ns_amt a JOIN walmart_amt b ON a.orderid = b.orderid WHERE ABS(a.amount - b.amount) > 0.01");
    $diffSummary = $diffResult->fetch_assoc();

    $totalIssues = $missingNS['cnt'] + $missingWA['cnt'] + $diffSummary['cnt'];
    $cardId = "card-" . strtolower($type);

    $cardBadgeClass = $totalIssues == 0 ? 'ok' : ($totalIssues <= 5 ? 'warn' : 'danger');

    echo "<div class='card'>";
    echo "  <div class='card-header' onclick=\"toggleCard('$cardId')\">";
    echo "    <h2>$type Reconciliation</h2>";
    echo "    <div style='display:flex;align-items:center;gap:12px'>";

    // Mini summary pills on card header
    $ns_pill_cls  = $missingNS['cnt']   == 0 ? 'ok' : 'danger';
    $wa_pill_cls  = $missingWA['cnt']   == 0 ? 'ok' : 'danger';
    $df_pill_cls  = $diffSummary['cnt'] == 0 ? 'ok' : 'warn';

    echo "<span class='summary-pill $ns_pill_cls'><span class='pill-count'>{$missingNS['cnt']}</span> Missing in NS</span>";
    echo "<span class='summary-pill $wa_pill_cls'><span class='pill-count'>{$missingWA['cnt']}</span> Missing in WA</span>";
    echo "<span class='summary-pill $df_pill_cls'><span class='pill-count'>{$diffSummary['cnt']}</span> Differences</span>";
    echo "    <span class='card-toggle-icon' id='icon-$cardId'>▼</span>";
    echo "    </div>";
    echo "  </div>";

    echo "  <div class='card-body' id='$cardId'>";

    // ---- Missing in NetSuite ----
    $mns_cnt = $missingNS['cnt'];
    $mns_badge = $mns_cnt == 0 ? 'badge-none' : 'badge-danger';
    $mns_label = $mns_cnt == 0 ? '✓ None' : $mns_cnt;
    $mns_id = "sec-mns-" . strtolower($type);
    echo "<div class='section-header' onclick=\"toggleSection('$mns_id', this)\">";
    echo "  <span class='section-title'>Missing in NetSuite</span>";
    echo "  <span class='section-badge'><span class='badge $mns_badge'>$mns_label</span>" . ($mns_cnt > 0 ? " &nbsp;<small style='color:#888'>Total: $" . number_format($missingNS['total'],2) . "</small>" : "") . "<span class='toggle-icon'>▶</span></span>";
    echo "</div>";
    echo "<div class='section-content' id='$mns_id' style='max-height:0'>";
    $result = $mysqli->query("SELECT * FROM walmart_amt WHERE orderid NOT IN (SELECT orderid FROM ns_amt)");
    displayTable($result);
    echo "</div>";

    // ---- Missing in Walmart ----
    $mwa_cnt = $missingWA['cnt'];
    $mwa_badge = $mwa_cnt == 0 ? 'badge-none' : 'badge-danger';
    $mwa_label = $mwa_cnt == 0 ? '✓ None' : $mwa_cnt;
    $mwa_id = "sec-mwa-" . strtolower($type);
    echo "<div class='section-header' onclick=\"toggleSection('$mwa_id', this)\">";
    echo "  <span class='section-title'>Missing in Walmart</span>";
    echo "  <span class='section-badge'><span class='badge $mwa_badge'>$mwa_label</span>" . ($mwa_cnt > 0 ? " &nbsp;<small style='color:#888'>Total: $" . number_format($missingWA['total'],2) . "</small>" : "") . "<span class='toggle-icon'>▶</span></span>";
    echo "</div>";
    echo "<div class='section-content' id='$mwa_id' style='max-height:0'>";
    $result = $mysqli->query("SELECT * FROM ns_amt WHERE orderid NOT IN (SELECT orderid FROM walmart_amt)");
    displayTable($result);
    echo "</div>";
if ($type == "Sale") {

    $mysqli->query("
        INSERT INTO sale_difference
        (orderid, ns_amount, wa_amount, difference)
        SELECT
            a.orderid,
            ROUND(a.amount,2),
            ROUND(b.amount,2),
            ROUND(a.amount,2)-ROUND(b.amount,2)
        FROM ns_amt a
        JOIN walmart_amt b
            ON a.orderid=b.orderid
        WHERE ABS(a.amount-b.amount)>0.01
    ");

}
if ($type == "Refund") {

    $mysqli->query("
        INSERT INTO refund_difference
        (orderid, ns_amount, wa_amount, difference)
        SELECT
            a.orderid,
            ROUND(a.amount,2),
            ROUND(b.amount,2),
            ROUND(a.amount,2)-ROUND(b.amount,2)
        FROM ns_amt a
        JOIN walmart_amt b
            ON a.orderid=b.orderid
        WHERE ABS(a.amount-b.amount)>0.01
    ");

}
    // ---- Amount Differences ----
    $df_cnt = $diffSummary['cnt'];
    $df_badge = $df_cnt == 0 ? 'badge-none' : 'badge-warn';
    $df_label = $df_cnt == 0 ? '✓ None' : $df_cnt;
    $df_id = "sec-diff-" . strtolower($type);
    echo "<div class='section-header' onclick=\"toggleSection('$df_id', this)\">";
    echo "  <span class='section-title'>Amount Differences</span>";
    echo "  <span class='section-badge'><span class='badge $df_badge'>$df_label</span>" . ($df_cnt > 0 ? " &nbsp;<small style='color:#888'>Net Diff: $" . number_format($diffSummary['total'],2) . "</small>" : "") . "<span class='toggle-icon'>▶</span></span>";
    echo "</div>";
    echo "<div class='section-content' id='$df_id' style='max-height:0'>";
    $result = $mysqli->query("SELECT a.orderid, ROUND(a.amount,2) AS ns_amount, ROUND(b.amount,2) AS wa_amount, ROUND(a.amount,2) - ROUND(b.amount,2) AS difference FROM ns_amt a JOIN walmart_amt b ON a.orderid = b.orderid WHERE ABS(a.amount - b.amount) > 0.01");
    displayTable($result, true);
    echo "</div>";

    echo "  </div>"; // card-body
    echo "</div>"; // card
}

function displayTable($result, $highlightDiff = false)
{
    if (!$result || $result->num_rows == 0) {
        echo "<div class='no-record'>No records found.</div>";
        return;
    }

    echo "<table>";
    echo "<tr>";
    while ($field = $result->fetch_field()) {
        echo "<th>{$field->name}</th>";
    }
    echo "</tr>";

    $totalDiff = 0;
    while ($row = $result->fetch_assoc()) {
        echo "<tr>";
        foreach ($row as $key => $value) {
            if ($highlightDiff && $key == "difference") {
                $totalDiff += $value;
                echo "<td class='difference'>" . number_format($value, 2) . "</td>";
            } else {
                echo "<td>" . htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8') . "</td>";
            }
        }
        echo "</tr>";
    }

    if ($highlightDiff) {
        echo "<tr class='total-row'>";
        echo "<td colspan='3'>Total Difference</td>";
        echo "<td>" . number_format($totalDiff, 2) . "</td>";
        echo "</tr>";
    }

    echo "</table>";
}

runDifferenceCheck($mysqli, "Sale");
runDifferenceCheck($mysqli, "Refund");
runDifferenceCheck($mysqli, "Other");

$mysqli->close();
?>

</body>

<script>
function toggleCard(id) {
    var body = document.getElementById(id);
    var icon = document.getElementById('icon-' + id);
    if (body.style.display === 'none' || body.style.display === '') {
        body.style.display = 'block';
        icon.textContent = '▲';
    } else {
        body.style.display = 'none';
        icon.textContent = '▼';
    }
}

function toggleSection(id, header) {
    var content = document.getElementById(id);
    var icon = header.querySelector('.toggle-icon');
    if (content.style.maxHeight === '0px' || content.style.maxHeight === '0') {
        content.style.maxHeight = content.scrollHeight + 'px';
        icon.textContent = '▼';
    } else {
        content.style.maxHeight = '0';
        icon.textContent = '▶';
    }
}

// Cards start open, sections start collapsed (already set via inline style max-height:0)
// Just make sure card bodies are visible by default
document.querySelectorAll('.card-body').forEach(function(el) {
    el.style.display = 'block';
});
</script>
</html>