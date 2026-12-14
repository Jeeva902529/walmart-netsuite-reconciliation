<?php
// Upload NetSuite report Excel into MySQL (`ns-report`)
ini_set('memory_limit', '1024M');
set_time_limit(0);

require_once dirname(__DIR__) . '/config/database.php';

$uploadDir = __DIR__ . '/uploads/';
$batchSize = 500;

// Create upload directory if missing
if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0755, true);
}

$message = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['excel_file'])) {

    $file = $_FILES['excel_file'];

    $allowedMime = [
        'application/vnd.ms-excel',
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    ];

    if (!in_array($file['type'], $allowedMime)) {
        $message = "<p style='color:red;'>Only .xls and .xlsx files allowed.</p>";
    } elseif ($file['error'] !== UPLOAD_ERR_OK) {
        $message = "<p style='color:red;'>File upload error.</p>";
    } else {

        $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        $fileName = 'upload_' . uniqid() . '.' . $ext;
        $filePath = $uploadDir . $fileName;

        if (!move_uploaded_file($file['tmp_name'], $filePath)) {
            $message = "<p style='color:red;'>Failed to save uploaded file.</p>";
        } else {

            if (!file_exists(__DIR__ . '/vendor/autoload.php')) {
                if (is_file($filePath)) {
                    unlink($filePath);
                }
                die("PhpSpreadsheet not installed. Run: composer install");
            }

            require __DIR__ . '/vendor/autoload.php';

            try {
                // 🚀 Disable formula calculation (BIG SPEED BOOST)

                $spreadsheet = \PhpOffice\PhpSpreadsheet\IOFactory::load($filePath);
                $sheet = $spreadsheet->getActiveSheet();

                // ===== READ HEADERS =====
                $headers = [];
                $headerRow = $sheet->getRowIterator(1)->current();

                foreach ($headerRow->getCellIterator() as $cell) {
                    $raw = (string)$cell->getValue();
                    $clean = preg_replace('/[^a-zA-Z0-9_]/', '_', $raw);

                    if ($clean === '' || is_numeric($clean[0] ?? '0')) {
                        $clean = 'col_' . $clean;
                    }

                    $base = $clean;
                    $i = 1;
                    while (in_array($clean, $headers)) {
                        $clean = $base . '_' . $i++;
                    }

                    $headers[] = $clean;
                }

                if (empty($headers)) {
                    throw new Exception("No headers found.");
                }

                $tableName = 'ns-report';

                // ===== DB CONNECTION =====
                $pdo = getPdoConnection(true);

                // 🔥 DROP & CREATE TABLE
                $pdo->exec("DROP TABLE IF EXISTS `$tableName`");

                $cols = [];
                foreach ($headers as $h) {
                    $cols[] = "`$h` TEXT NULL";
                }

                $pdo->exec(
                    "CREATE TABLE `$tableName` (" . implode(',', $cols) . ")
                     ENGINE=InnoDB DEFAULT CHARSET=utf8mb4"
                );

                // ===== INSERT DATA (FAST) =====
                $pdo->beginTransaction();

                $rowCount = 0;
                $batch = [];

                foreach ($sheet->getRowIterator(2) as $row) {

                    $rowData = [];
                    $cellIter = $row->getCellIterator();
                    $cellIter->setIterateOnlyExistingCells(false);

                    foreach ($cellIter as $cell) {
                        $rowData[] = $cell ? (string)$cell->getValue() : null;
                    }

                    // Skip empty rows
                    if (!array_filter($rowData, fn($v) => trim((string)$v) !== '')) {
                        continue;
                    }

                    $batch[] = $rowData;
                    $rowCount++;

                    if (count($batch) === $batchSize) {
                        insertBatch($pdo, $tableName, count($headers), $batch);
                        $batch = [];
                    }
                }

                // Insert remaining
                if (!empty($batch)) {
                    insertBatch($pdo, $tableName, count($headers), $batch);
                }

                $pdo->commit();

                unlink($filePath);

                $message = "
                <div style='background:#e6ffe6;padding:15px;border-radius:5px;'>
                    <h3>✅ Upload Successful</h3>
                    <p><b>Table:</b> $tableName</p>
                    <p><b>Columns:</b> " . implode(', ', $headers) . "</p>
                    <p><b>Rows Inserted:</b> $rowCount</p>
                </div>";

            } catch (Exception $e) {
                if (isset($pdo) && $pdo->inTransaction()) {
                    $pdo->rollBack();
                }
                if (is_file($filePath)) {
                    unlink($filePath);
                }
                $message = "<p style='color:red;'>Error: " . htmlspecialchars($e->getMessage(), ENT_QUOTES, 'UTF-8') . "</p>";
            }
        }
    }
}

// ===== BATCH INSERT FUNCTION =====
function insertBatch(PDO $pdo, string $table, int $colCount, array $rows) {

    $rowPlaceholder = '(' . rtrim(str_repeat('?,', $colCount), ',') . ')';
    $sql = "INSERT INTO `$table` VALUES "
         . implode(',', array_fill(0, count($rows), $rowPlaceholder));

    $values = [];
    foreach ($rows as $r) {
        foreach ($r as $v) {
            $values[] = $v;
        }
    }

    $stmt = $pdo->prepare($sql);
    $stmt->execute($values);
}
?>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Ns-report</title>
<style>
body { font-family: Arial; max-width: 700px; margin: 30px auto; }
button { padding: 10px 20px; background:#27ae60; color:#fff; border:none; }
</style>
</head>
<body>

<h2>📤 Upload Ns-report (Excel)</h2>

<?= $message ?>

<form method="post" enctype="multipart/form-data">
    <input type="file" name="excel_file" accept=".xls,.xlsx" required>
    <br><br>
    <button type="submit">Upload & Replace</button>
</form>

</body>
</html>
