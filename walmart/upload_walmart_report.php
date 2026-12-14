<?php
// Upload Walmart reconciliation Excel into MySQL (`walmart_report`)
ini_set('memory_limit', '1024M');
set_time_limit(0);

require_once dirname(__DIR__) . '/config/database.php';

$uploadDir = __DIR__ . '/uploads/';
$batchSize = 100; // Kept for reference

// Create upload directory if missing
if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0755, true);
}

$message = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['excel_file'])) {
    $file = $_FILES['excel_file'];

    // Validate file
    $allowedMime = [
        'application/vnd.ms-excel', // .xls
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' // .xlsx
    ];

    if (!in_array($file['type'], $allowedMime)) {
        $message = "<p style='color:red;'>Error: Only .xls and .xlsx files are allowed.</p>";
    } elseif ($file['error'] !== UPLOAD_ERR_OK) {
        $message = "<p style='color:red;'>File upload error.</p>";
    } else {
        $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        $fileName = 'upload_' . uniqid() . '.' . $ext;
        $filePath = $uploadDir . $fileName;

        if (!move_uploaded_file($file['tmp_name'], $filePath)) {
            $message = "<p style='color:red;'>Failed to save uploaded file.</p>";
        } else {
            // Load PhpSpreadsheet
            if (!file_exists(__DIR__ . '/vendor/autoload.php')) {
                if (is_file($filePath)) {
                    unlink($filePath);
                }
                die("<p style='color:red;'>Error: PhpSpreadsheet not installed. Run: <code>composer install</code></p>");
            }
            require_once __DIR__ . '/vendor/autoload.php';

            try {
                // Load spreadsheet
                $spreadsheet = \PhpOffice\PhpSpreadsheet\IOFactory::load($filePath);
                $worksheet = $spreadsheet->getActiveSheet();

                // Read headers from row 1
                $headers = [];
                $headerRow = $worksheet->getRowIterator(1)->current();
                foreach ($headerRow->getCellIterator() as $cell) {
                    $raw = (string) $cell->getValue();
                    // Sanitize: keep only letters, numbers, underscores; replace rest with _
                    $clean = preg_replace('/[^a-zA-Z0-9_]/', '_', $raw);
                    // Ensure it starts with letter or underscore
                    if ($clean === '' || is_numeric($clean[0] ?? '0')) {
                        $clean = 'col_' . $clean;
                    }
                    // Avoid duplicate column names
                    $suffix = '';
                    $testName = $clean;
                    $counter = 1;
                    while (in_array($testName, $headers)) {
                        $testName = $clean . '_' . $counter;
                        $counter++;
                    }
                    $headers[] = $testName;
                }

                if (empty($headers)) {
                    throw new Exception("No headers found in the first row.");
                }

                // Use fixed table name
                $tableName = 'walmart_report';

                // Connect to DB
                $pdo = getPdoConnection();

                // 🔥 DROP existing table (if exists)
                $pdo->exec("DROP TABLE IF EXISTS `$tableName`");

                // Create new table
                $colDefs = [];
                foreach ($headers as $col) {
                    $colDefs[] = "`$col` TEXT NULL";
                }
                $createSQL = "CREATE TABLE `$tableName` (" . implode(', ', $colDefs) . ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;";
                $pdo->exec($createSQL);

                // Prepare insert statement
                $placeholders = str_repeat('?,', count($headers) - 1) . '?';
                $insertSQL = "INSERT INTO `$tableName` VALUES ($placeholders)";
                $stmt = $pdo->prepare($insertSQL);

                // Insert data rows (start from row 2)
                $rowCount = 0;
                foreach ($worksheet->getRowIterator(2) as $row) {
                    $rowData = [];
                    $cellIter = $row->getCellIterator();
                    $cellIter->setIterateOnlyExistingCells(false);

                    foreach ($cellIter as $cell) {
                        $val = $cell ? $cell->getCalculatedValue() : null;
                        $rowData[] = $val === null ? null : (string)$val;
                    }

                    // Skip completely empty rows
                    if (empty(array_filter($rowData, fn($v) => $v !== null && trim($v) !== ''))) {
                        continue;
                    }

                    $stmt->execute($rowData);
                    $rowCount++;
                }

                // Clean up uploaded file
                unlink($filePath);

                $message = "
                <div style='background:#e6ffe6; padding:15px; border-radius:5px; margin:20px 0;'>
                    <h3>✅ Success!</h3>
                    <p><strong>Table updated:</strong> <code>walmart_report</code></p>
                    <p><strong>Columns:</strong> " . implode(', ', $headers) . "</p>
                    <p><strong>Rows inserted:</strong> $rowCount</p>
                </div>";

            } catch (Exception $e) {
                if (is_file($filePath)) {
                    unlink($filePath);
                }
                $message = "<p style='color:red;'>Error: " . htmlspecialchars($e->getMessage()) . "</p>";
            }
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Upload Walmart Report</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 30px auto; padding: 0 20px; }
        h1 { color: #2c3e50; }
        .form-group { margin: 20px 0; }
        label { display: block; margin-bottom: 8px; font-weight: bold; }
        input[type="file"] { padding: 8px; width: 100%; max-width: 400px; }
        button {
            background: #27ae60;
            color: white;
            border: none;
            padding: 12px 24px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
        }
        button:hover { background: #219653; }
        .note {
            background: #f8f9fa;
            padding: 12px;
            border-left: 4px solid #3498db;
            margin: 20px 0;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <h1>📤 Upload Walmart Report (Excel)</h1>
    
    <div class="note">
        <strong>Instructions:</strong>
        <ul>
            <li>First row must contain headers</li>
            <li>File formats: <code>.xls</code> or <code>.xlsx</code></li>
            <li>Existing <code>walmart_report</code> table will be replaced</li>
        </ul>
    </div>

    <?= $message ?? '' ?>

    <form method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="excel_file">Choose Excel File:</label>
            <input type="file" name="excel_file" id="excel_file" accept=".xls,.xlsx" required>
        </div>
        <button type="submit">Upload & Replace walmart_report</button>
    </form>
</body>
</html>