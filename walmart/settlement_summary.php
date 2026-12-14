<?php
ini_set('memory_limit', '1024M');
set_time_limit(0);

if (!file_exists(__DIR__ . '/vendor/autoload.php')) {
    die('PhpSpreadsheet not installed. Run: composer install');
}
require __DIR__ . '/vendor/autoload.php';

use PhpOffice\PhpSpreadsheet\Cell\Coordinate;
use PhpOffice\PhpSpreadsheet\IOFactory;

// ===== CONFIG =====
$defaultFilePath = __DIR__ . '/input.xlsx';
$typeColumn = 'C';       // Main transaction type (Sale / Refund / Adjustment)
$startDataColumn = 'N';  // Header-wise numeric columns start at column N
$totalColumn = 'AA';     // Settlement total column
// ==================

$report = [];
$columnReport = [];
$errorMessage = '';
$loadedSource = '';

$fileToRead = null;
$uploadedTemp = false;

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['excel_file'])) {
    $file = $_FILES['excel_file'];
    $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
    if ($file['error'] === UPLOAD_ERR_OK && in_array($ext, ['xls', 'xlsx'], true)) {
        $fileToRead = $file['tmp_name'];
        $loadedSource = $file['name'];
        $uploadedTemp = true;
    } else {
        $errorMessage = 'Please upload a valid .xls or .xlsx settlement report.';
    }
} elseif (is_file($defaultFilePath)) {
    $fileToRead = $defaultFilePath;
    $loadedSource = 'input.xlsx';
}

if ($fileToRead !== null) {
    try {
        $spreadsheet = IOFactory::load($fileToRead);
        $sheet = $spreadsheet->getActiveSheet();
        $data = $sheet->toArray(null, true, true, true);

        $headers = $data[1] ?? [];
        $startColIdx = Coordinate::columnIndexFromString($startDataColumn);

        // =====================================
        // REPORT 1 : HEADER-WISE REPORT
        // =====================================
        foreach ($data as $rowIndex => $row) {
            if ($rowIndex === 1) {
                continue;
            }

            $type = trim((string)($row[$typeColumn] ?? ''));
            if ($type === '') {
                continue;
            }

            foreach ($headers as $col => $headerName) {
                if (Coordinate::columnIndexFromString($col) < $startColIdx) {
                    continue;
                }
                if (trim((string)$headerName) === '') {
                    continue;
                }

                $raw = str_replace(',', '', trim((string)($row[$col] ?? '0')));
                $value = is_numeric($raw) ? (float)$raw : 0.0;

                $report[$type][$headerName] = ($report[$type][$headerName] ?? 0.0) + $value;
            }
        }

        // =====================================
        // REPORT 2 : COLUMN-WISE (C -> F -> TOTAL)
        // =====================================
        foreach ($data as $rowIndex => $row) {
            if ($rowIndex === 1) {
                continue;
            }

            $main = trim((string)($row[$typeColumn] ?? ''));
            $sub  = trim((string)($row['F'] ?? ''));

            $rawAmt = str_replace(',', '', trim((string)($row[$totalColumn] ?? '0')));
            $amt = is_numeric($rawAmt) ? (float)$rawAmt : 0.0;

            if ($main === '' || $sub === '' || abs($amt) < 0.01) {
                continue;
            }

            $columnReport[$main][$sub] = ($columnReport[$main][$sub] ?? 0.0) + $amt;
        }
    } catch (Exception $e) {
        $errorMessage = 'Failed to parse workbook: ' . $e->getMessage();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Walmart Settlement Summary Report</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 30px auto; padding: 0 20px; }
        table { border-collapse: collapse; margin-bottom: 25px; width: 100%; }
        th, td { border: 1px solid #444; padding: 6px 12px; text-align: left; }
        th { background: #f0f0f0; }
        h3 { margin-top: 30px; }
        .upload-box { background: #f8f9fa; padding: 16px; border: 1px solid #ddd; border-radius: 6px; margin-bottom: 24px; }
        .error { color: #c62828; font-weight: bold; }
    </style>
</head>
<body>

<h1>Walmart Settlement Excel Summary</h1>

<div class="upload-box">
    <form method="post" enctype="multipart/form-data">
        <label for="excel_file"><strong>Upload Settlement Workbook (.xls / .xlsx):</strong></label><br><br>
        <input type="file" name="excel_file" id="excel_file" accept=".xls,.xlsx" required>
        <button type="submit">Generate Summary</button>
    </form>
    <?php if ($loadedSource !== ''): ?>
        <p><small>Loaded file: <strong><?= htmlspecialchars($loadedSource, ENT_QUOTES, 'UTF-8') ?></strong></small></p>
    <?php endif; ?>
    <?php if ($errorMessage !== ''): ?>
        <p class="error"><?= htmlspecialchars($errorMessage, ENT_QUOTES, 'UTF-8') ?></p>
    <?php endif; ?>
</div>

<?php if (!empty($report)): ?>
    <h2>Header-wise Report</h2>
    <?php foreach ($report as $type => $items): ?>
        <h3><?= htmlspecialchars((string)$type, ENT_QUOTES, 'UTF-8') ?></h3>
        <table>
            <tr>
                <th>Headers</th>
                <th>Settlement Amount</th>
            </tr>
            <?php foreach ($items as $name => $amount):
                if (abs($amount) < 0.01) continue; ?>
                <tr>
                    <td><?= htmlspecialchars((string)$name, ENT_QUOTES, 'UTF-8') ?></td>
                    <td><?= number_format($amount, 2) ?></td>
                </tr>
            <?php endforeach; ?>
        </table>
    <?php endforeach; ?>

    <hr>

    <h2>Column-wise Summary (C &rarr; F &rarr; TOTAL)</h2>
    <?php foreach ($columnReport as $main => $subs): ?>
        <h3><?= htmlspecialchars((string)$main, ENT_QUOTES, 'UTF-8') ?></h3>
        <table>
            <tr>
                <th>Column F</th>
                <th>Total Amount</th>
            </tr>
            <?php foreach ($subs as $sub => $total):
                if (abs($total) < 0.01) continue; ?>
                <tr>
                    <td><?= htmlspecialchars((string)$sub, ENT_QUOTES, 'UTF-8') ?></td>
                    <td><?= number_format($total, 2) ?></td>
                </tr>
            <?php endforeach; ?>
        </table>
    <?php endforeach; ?>
<?php elseif ($errorMessage === ''): ?>
    <p>Upload a Walmart settlement Excel file above (or place <code>input.xlsx</code> in <code>walmart/</code>) to inspect the summary breakdown.</p>
<?php endif; ?>

</body>
</html>
