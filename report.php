<?php
require_once __DIR__ . '/config/database.php';
$mysqli = getMysqliConnection();

try {

    /* ==============================
       1️⃣ Rebuild Walmart Summary
    ============================== */

    $mysqli->query("TRUNCATE report_maker_wa");

    $mysqli->query("
        INSERT INTO report_maker_wa (w1, amount)
        SELECT 
            amount_type,
            SUM(amount) AS total_amount
        FROM walmart_report
        GROUP BY amount_type
    ");


    /* ==============================
       2️⃣ Rebuild NetSuite Summary
    ============================== */

    $mysqli->query("TRUNCATE report_maker");

    $mysqli->query("
        INSERT INTO report_maker (r1, r2, r3, map)
        SELECT 
            `Type`,
            CASE 
                WHEN LOWER(Item) LIKE 'z%' THEN 'principal'
                ELSE Item
            END AS Item,
            SUM(amount) AS total_amount,
            NULL
        FROM `ns-report`
        GROUP BY 
            `Type`,
            CASE 
                WHEN LOWER(Item) LIKE 'z%' THEN 'principal'
                ELSE Item
            END
        HAVING SUM(amount) <> 0
    ");


    /* ==============================
       3️⃣ Apply Mapping
    ============================== */

    $mysqli->query("
        UPDATE report_maker t
        JOIN report_maker_mapping c
          ON t.r2 = c.ns
        SET t.map = c.wa
    ");

    $mysqli->commit();

} catch (Exception $e) {

    $mysqli->rollback();
    die("Error rebuilding report tables: " . $e->getMessage());
}
/* ================================
   STEP 1 — Fetch NS Data
================================ */

$nsQuery = "
SELECT 
    COALESCE(map, '(blank)') as map,
    r2 as ns_name,
    SUM(CASE WHEN r1='Invoice' THEN r3 ELSE 0 END) as invoice,
    SUM(CASE WHEN r1='Credit Memo' THEN r3 ELSE 0 END) as credit_memo,
    SUM(r3) as total
FROM report_maker
GROUP BY map, r2
ORDER BY map
";

$nsResult = $mysqli->query($nsQuery);

$nsData = [];
while ($row = $nsResult->fetch_assoc()) {
    $nsData[$row['map']][] = $row;
}

/* ================================
   STEP 2 — Walmart Data
================================ */

$waQuery = "
SELECT 
    COALESCE(w1,'(blank)') as map,
    SUM(amount) as wa_amount
FROM report_maker_wa
GROUP BY w1
";

$waResult = $mysqli->query($waQuery);

$waData = [];
while ($row = $waResult->fetch_assoc()) {
    $waData[$row['map']] = $row['wa_amount'];
}

/* ================================
   STEP 3 — Build Report
================================ */

echo "<table border='1' cellpadding='6' cellspacing='0'>";
echo "<tr style='background:#ddd;font-weight:bold;'>
        <td>Row Labels</td>
        <td>Sum of Amount</td>
        <td>Ns name</td>
        <td>Invoice</td>
        <td>Credit memo</td>
        <td>Total</td>
        <td>Difference</td>
      </tr>";

$grandTotal = 0;

foreach ($nsData as $map => $rows) {

    $waAmount = isset($waData[$map]) ? $waData[$map] : 0;
$categoryTotal = 0;

foreach ($rows as $r) {
    $categoryTotal += ($r['invoice'] + $r['credit_memo']);
}

$nsPositive = abs($categoryTotal);
$waPositive = abs($waAmount);

$difference = $nsPositive - $waPositive;


    $grandTotal += abs($categoryTotal);

    $rowCount = count($rows);
    $i = 0;

    foreach ($rows as $r) {

        echo "<tr>";

        if ($i == 0) {
            echo "<td>" . htmlspecialchars((string)$map, ENT_QUOTES, 'UTF-8') . "</td>";
            echo "<td>" . number_format($waAmount,2) . "</td>";
        } else {
            echo "<td></td><td></td>";
        }

        echo "<td>" . htmlspecialchars((string)$r['ns_name'], ENT_QUOTES, 'UTF-8') . "</td>";
        echo "<td>" . ($r['invoice'] != 0 ? number_format($r['invoice'],2) : "") . "</td>";
        echo "<td>" . ($r['credit_memo'] != 0 ? number_format($r['credit_memo'],2) : "") . "</td>";

        // Show Total & Difference only on first row of category
        if ($i == 0) {
            echo "<td>" . number_format(abs($categoryTotal),2) . "</td>";
            echo "<td>" . number_format($difference,2) . "</td>";
        } else {
            echo "<td></td><td></td>";
        }

        echo "</tr>";
        $i++;
    }
}

/* ================================
   Grand Total
================================ */

echo "<tr style='font-weight:bold;background:#f0f0f0;'>
        <td>Grand Total</td>
        <td>" . number_format($grandTotal,2) . "</td>
        <td colspan='5'></td>
      </tr>";

echo "</table>";

$mysqli->close();
?>