<?php
require_once __DIR__ . '/config/database.php';

$cfg = getProjectConfig();
$Settid = isset($_GET['settlement_id']) ? (int)$_GET['settlement_id'] : $cfg['default_settlement_id'];

set_time_limit(0);

$mysqli = getMysqliConnection(true);

echo "Connected (Settlement ID: " . htmlspecialchars((string)$Settid, ENT_QUOTES, 'UTF-8') . ")<br>";


$exportPath = __DIR__ . "/exports/orders/";
$exportPath1 = __DIR__ . "/exports/refund/";
$exportPath2 = __DIR__ . "/exports/other/";

// Create folder if not exists
if (!is_dir($exportPath)) {
    mkdir($exportPath, 0777, true);
}
if (!is_dir($exportPath1)) {
    mkdir($exportPath1, 0777, true);
}
if (!is_dir($exportPath2)) {
    mkdir($exportPath2, 0777, true);
}
function exportCSV($mysqli, $query, $fullPathFile) {
    $result = $mysqli->query($query);

    if (!$result) {
        echo "❌ Query failed: " . $mysqli->error . "<br>";
        return;
    }

    $fp = fopen($fullPathFile, 'w');

    // Header
    $headers = [];
    while ($field = $result->fetch_field()) {
        $headers[] = $field->name;
    }
    fputcsv($fp, $headers);

    // Data
    while ($row = $result->fetch_assoc()) {
        fputcsv($fp, $row);
    }

    fclose($fp);
    echo "✅ Exported: {$fullPathFile}<br>";
}
mysqli_query($mysqli, "CALL idcheck();");
echo "Procedure For Cash sale Done<br>";

$query = "
    SELECT 
        Purchase_Order__ AS orderid,
        COUNT(*) AS total_count
    FROM walmart_report
    WHERE Purchase_Order__ IN (
        SELECT orderid 
        FROM cash_sale
    )
    AND Transaction_Type = 'Sale'
    GROUP BY Purchase_Order__
";

$result = mysqli_query($mysqli, $query);

if (!$result) {
    die("Query Error: " . mysqli_error($mysqli));
}

if (mysqli_num_rows($result) == 0) {

    echo "No matching records found";

} else {

    while ($row = mysqli_fetch_assoc($result)) {

        echo "Sale order Found<br>Order ID: " . $row['orderid'] .
             " | Count: " . $row['total_count'] . "<br>";

    }

}
mysqli_query($mysqli, "TRUNCATE TABLE invoice_missing");

mysqli_query(
    $mysqli,
    "INSERT INTO invoice_missing
     SELECT Purchase_Order__
     FROM walmart_report
     WHERE Purchase_Order__ NOT IN (
         SELECT orderid FROM invoice
     )
     AND Transaction_Type = 'Sale'
     GROUP BY Purchase_Order__"
);

/* CALL invoice */
mysqli_query($mysqli, "CALL invoice($Settid)");

/* CLEAR STORED PROCEDURE RESULTS */
while ($mysqli->more_results() && $mysqli->next_result()) {
    $extraResult = $mysqli->use_result();
    if ($extraResult instanceof mysqli_result) {
        $extraResult->free();
    }
}

exportCSV(
    $mysqli,
    "SELECT * FROM toimportinv
     ORDER BY `Purchase Order #`,
              `Transaction Posted Timestamp`",
    $exportPath . "invoice.csv"
);

/* CALL invoice_fee */
mysqli_query($mysqli, "CALL invoice_fee($Settid)");

/* CLEAR STORED PROCEDURE RESULTS AGAIN */
while ($mysqli->more_results() && $mysqli->next_result()) {
    $extraResult = $mysqli->use_result();
    if ($extraResult instanceof mysqli_result) {
        $extraResult->free();
    }
}

exportCSV(
    $mysqli,
    "SELECT * FROM toimport
     ORDER BY orderid ASC,
              `Partner Item Id` ASC",
    $exportPath . "invoice_fee.csv"
);
echo "Procedure For other_transcation Done<br>";
mysqli_query($mysqli, "CALL other($Settid);");

while ($mysqli->more_results() && $mysqli->next_result()) {
    $extraResult = $mysqli->use_result();
    if ($extraResult instanceof mysqli_result) {
        $extraResult->free();
    }
}
exportCSV(
    $mysqli,
    "SELECT * FROM toimportinv
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;",
    $exportPath2 . "itemlevel-Negative.csv"
);
exportCSV(
    $mysqli,
    "SELECT * FROM toimportinv_positive
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;",
    $exportPath2 . "itemlevel-Postive.csv"
);
exportCSV(
    $mysqli,
    "SELECT * FROM toimportinv_positive_nonitemlvl
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;",
    $exportPath2 . "Nonitemlevel.csv"
);
exportCSV(
    $mysqli,
    "SELECT * FROM toimportinv_positive_nonitemlvlpos
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;",
    $exportPath2 . "Manual-create postive.csv"
);
echo "Procedure For Refund Done<br>";
mysqli_query($mysqli, "CALL idcheck();");

while ($mysqli->more_results() && $mysqli->next_result()) {
    $extraResult = $mysqli->use_result();
    if ($extraResult instanceof mysqli_result) {
        $extraResult->free();
    }
}
mysqli_query($mysqli, "CALL other($Settid);");

while ($mysqli->more_results() && $mysqli->next_result()) {
    $extraResult = $mysqli->use_result();
    if ($extraResult instanceof mysqli_result) {
        $extraResult->free();
    }
}
$query11 = "
    SELECT 
        Purchase_Order__ AS orderid,
        COUNT(*) AS total_count
    FROM walmart_report
    WHERE Purchase_Order__ IN (
        SELECT orderid 
        FROM cash_refund
    )
    AND Transaction_Type = 'refund'
    GROUP BY Purchase_Order__
";

$result1 = mysqli_query($mysqli, $query11);

if (!$result1) {
    die("Query Error: " . mysqli_error($mysqli));
}

if (mysqli_num_rows($result1) == 0) {

    echo "No matching cash refund records found";

} else {

    while ($row = mysqli_fetch_assoc($result1)) {

        echo "Cash Refund Found<br>
              Order ID: " . $row['orderid'] .
             " | Count: " . $row['total_count'] . "<br>";

    }

}
echo "Procedure For CM IN Ns<br>";
echo "<br> SELECT *
FROM walmart_refund_orders
WHERE purchaseOrderId IN (
    SELECT purchaseOrderId
    FROM walmart_return_orders
    WHERE processed IS  NULL
); <br>";
$queryCM = "
    SELECT 
        Purchase_Order__ AS cm_orderid 
    FROM walmart_report
    WHERE Purchase_Order__ IN (
        SELECT orderid 
        FROM credit_memo
    )
    AND Transaction_Type = 'refund'
    GROUP BY Purchase_Order__
";

$resultCM = mysqli_query($mysqli, $queryCM);

if (!$resultCM) {
    die("Query Error: " . mysqli_error($mysqli));
}

if (mysqli_num_rows($resultCM) == 0) {

    echo "No matching credit memo refund records found";

} else {

    while ($rowCM = mysqli_fetch_assoc($resultCM)) {

        echo  $rowCM['cm_orderid'] .
            "<br>";

    }

}

exportCSV(
    $mysqli,
    "SELECT Purchase_Order__ FROM walmart_report WHERE Purchase_Order__ not IN (select orderid from credit_memo) AND Transaction_Type = 'refund' GROUP BY Purchase_Order__;",
    $exportPath1 . "Cm-needs-to-be-created.csv"
);
mysqli_query($mysqli, "CALL Refund($Settid);");
while ($mysqli->more_results() && $mysqli->next_result()) {
    $extraResult = $mysqli->use_result();
    if ($extraResult instanceof mysqli_result) {
        $extraResult->free();
    }
}
exportCSV(
    $mysqli,
    "SELECT * FROM toimport ORDER BY orderid ASC, `Partner Item Id` ASC;",
    $exportPath1 . "Cm-fee.csv"
);
echo '<br>To get Refund orders<br>';
echo '<br>' . htmlspecialchars($cfg['erp_return_sync_url'], ENT_QUOTES, 'UTF-8') . '<br>';
echo '<br>To create RA,IR,CM<br>';
echo '<br>' . htmlspecialchars($cfg['erp_create_ra_url'], ENT_QUOTES, 'UTF-8') . '<br>';
$mysqli->close();
?>