#!/bin/bash
set -euo pipefail

# Install Apache, PHP and MySQL support
dnf install -y httpd php php-mysqlnd

# Database configuration
export DB_HOST="YOUR_RDS_ENDPOINT"
export DB_USER="admin"
export DB_NAME="projectdb"

# Retrieve database password securely
export DB_PASSWORD=$(aws ssm get-parameter \
  --name "/project/db/password" \
  --with-decryption \
  --region us-east-1 \
  --query "Parameter.Value" \
  --output text)

# Generate protected database configuration
php <<'PHP'
<?php
$config = [
    'host' => getenv('DB_HOST'),
    'user' => getenv('DB_USER'),
    'password' => getenv('DB_PASSWORD'),
    'database' => getenv('DB_NAME')
];
file_put_contents('/etc/project-db.php',
    '<?php return ' . var_export($config, true) . ';');
PHP

chown root:apache /etc/project-db.php
chmod 640 /etc/project-db.php
unset DB_PASSWORD

# Deploy web application
cat > /var/www/html/index.php <<'PHP'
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
PHP

# Enable and start services
systemctl enable --now php-fpm
systemctl enable --now httpd

