<?php
// Database configuration
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'nmc_subsidy');

// Site configuration
define('SITE_NAME', 'National Maize Corporation (NMC) - Input Subsidy Programme');
define('SITE_URL', 'http://localhost/nmc_subsidy_system/');

// SMS configuration (Africa's Talking example)
define('SMS_API_KEY', 'your_api_key_here');
define('SMS_USERNAME', 'your_username');
define('TWILIO_SID', 'your_twilio_sid');
define('TWILIO_TOKEN', 'your_twilio_auth_token');
define('TWILIO_FROM', 'your_twilio_phone_number');

// SMS configuration (Twilio)
// File upload paths
define('UPLOAD_PATH', __DIR__ . '/assets/uploads/');
define('SOIL_TEST_PATH', UPLOAD_PATH . 'soil_tests/');
define('PAYMENT_PATH', UPLOAD_PATH . 'payments/');
define('PRODUCT_IMAGE_PATH', UPLOAD_PATH . 'products/');
define('PRODUCT_IMAGE_URL', SITE_URL . 'assets/uploads/products/');

// Create directories if not exists
if (!file_exists(SOIL_TEST_PATH)) mkdir(SOIL_TEST_PATH, 0777, true);
if (!file_exists(PAYMENT_PATH)) mkdir(PAYMENT_PATH, 0777, true);
if (!file_exists(PRODUCT_IMAGE_PATH)) mkdir(PRODUCT_IMAGE_PATH, 0777, true);

// Start session
session_start();

// Database connection
function getConnection() {
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }
    return $conn;
}
?>
