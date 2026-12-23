<?php
$config = require '/etc/project-db.php';

try {
    $conn = new mysqli(
        $config['host'],
        $config['user'],
        $config['password'],
        $config['database']
    );

    $result = $conn->query(
        "SELECT message FROM project_test WHERE id = 1"
    );

    $row = $result->fetch_assoc();

    echo "<h1>" . htmlspecialchars($row['message']) . "</h1>";
    echo "Server: " . htmlspecialchars(gethostname());

    $conn->close();

} catch (Throwable $e) {
    http_response_code(503);
    echo "Database connection unavailable.";
}
?>

