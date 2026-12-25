<?php
declare(strict_types=1);

/**
 * Vraća PDO konekciju ka bazi euroskills_tracker.
 * Koristite je u add_task.php: require __DIR__ . '/db.php'; $pdo = getDb();
 * Greške baze se bacaju kao PDOException (uhvatite ih u try/catch).
 */
function getDb(): PDO
{
    static $pdo = null;

    if ($pdo === null) {
        $pdo = new PDO(
            'mysql:host=127.0.0.1;dbname=euroskills_tracker;charset=utf8mb4',
            'root',
            '',
            [
                PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                PDO::ATTR_EMULATE_PREPARES   => false,
            ]
        );
    }

    return $pdo;
}
