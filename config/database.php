<?php
/**
 * Centralized configuration and database connection helpers.
 * Loads settings from a root .env file when present, falling back to safe local defaults.
 */

if (!function_exists('loadProjectEnv')) {
    function loadProjectEnv(string $envPath): void
    {
        if (!is_file($envPath) || !is_readable($envPath)) {
            return;
        }

        $lines = file($envPath, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
        if ($lines === false) {
            return;
        }

        foreach ($lines as $line) {
            $trimmed = trim($line);
            if ($trimmed === '' || str_starts_with($trimmed, '#')) {
                continue;
            }

            $parts = explode('=', $trimmed, 2);
            if (count($parts) !== 2) {
                continue;
            }

            $key = trim($parts[0]);
            $value = trim($parts[1]);
            $value = trim($value, "\"'");

            if ($key !== '' && getenv($key) === false) {
                putenv("$key=$value");
                $_ENV[$key] = $value;
            }
        }
    }
}

loadProjectEnv(dirname(__DIR__) . '/.env');

if (!function_exists('envValue')) {
    function envValue(string $key, string $default = ''): string
    {
        $val = getenv($key);
        return $val === false ? $default : (string)$val;
    }
}

if (!function_exists('getProjectConfig')) {
    function getProjectConfig(): array
    {
        return [
            'db_host' => envValue('DB_HOST', '127.0.0.1'),
            'db_port' => (int)envValue('DB_PORT', '3306'),
            'db_name' => envValue('DB_NAME', 'walmart_reconciliation'),
            'db_user' => envValue('DB_USER', 'root'),
            'db_pass' => envValue('DB_PASS', ''),
            'orders_db_host' => envValue('ORDERS_DB_HOST', envValue('DB_HOST', '127.0.0.1')),
            'orders_db_port' => (int)envValue('ORDERS_DB_PORT', envValue('DB_PORT', '3306')),
            'orders_db_name' => envValue('ORDERS_DB_NAME', envValue('DB_NAME', 'walmart_reconciliation')),
            'orders_db_user' => envValue('ORDERS_DB_USER', envValue('DB_USER', 'root')),
            'orders_db_pass' => envValue('ORDERS_DB_PASS', envValue('DB_PASS', '')),
            'erp_return_sync_url' => envValue(
                'ERP_RETURN_SYNC_URL',
                'https://erp-connector.example.com/walmart/core/getWalmartReturn.php'
            ),
            'erp_create_ra_url' => envValue(
                'ERP_CREATE_RA_URL',
                'https://erp-connector.example.com/netsuite/core/createRAIRCM.php'
            ),
            'default_settlement_id' => (int)envValue('DEFAULT_SETTLEMENT_ID', '1001'),
        ];
    }
}

if (!function_exists('getMysqliConnection')) {
    function getMysqliConnection(bool $enableLocalInfile = false, bool $useOrdersDb = false): mysqli
    {
        $cfg = getProjectConfig();
        $host = $useOrdersDb ? $cfg['orders_db_host'] : $cfg['db_host'];
        $port = $useOrdersDb ? $cfg['orders_db_port'] : $cfg['db_port'];
        $user = $useOrdersDb ? $cfg['orders_db_user'] : $cfg['db_user'];
        $pass = $useOrdersDb ? $cfg['orders_db_pass'] : $cfg['db_pass'];
        $name = $useOrdersDb ? $cfg['orders_db_name'] : $cfg['db_name'];

        $mysqli = mysqli_init();
        if ($enableLocalInfile) {
            $mysqli->options(MYSQLI_OPT_LOCAL_INFILE, true);
        }

        if (!$mysqli->real_connect($host, $user, $pass, $name, $port)) {
            die('Database connection failed: ' . htmlspecialchars($mysqli->connect_error, ENT_QUOTES, 'UTF-8'));
        }

        $mysqli->set_charset('utf8mb4');
        return $mysqli;
    }
}

if (!function_exists('getPdoConnection')) {
    function getPdoConnection(bool $unbuffered = false): PDO
    {
        $cfg = getProjectConfig();
        $dsn = sprintf(
            'mysql:host=%s;port=%d;dbname=%s;charset=utf8mb4',
            $cfg['db_host'],
            $cfg['db_port'],
            $cfg['db_name']
        );

        $options = [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        ];
        if ($unbuffered) {
            $options[PDO::MYSQL_ATTR_USE_BUFFERED_QUERY] = false;
        }

        return new PDO($dsn, $cfg['db_user'], $cfg['db_pass'], $options);
    }
}
