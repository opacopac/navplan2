<?php declare(strict_types=1);

use Navplan\ProdNavplanDiContainer;

require_once __DIR__ . "/../Autoloader.php";

// show errors on web page
// error_reporting(E_ALL);
ini_set('display_errors', '1');

// TODO: use environment files
if ($_SERVER['HTTP_HOST'] === 'localhost:8080') {
    header("Access-Control-Allow-Origin: http://localhost:4200");
} else {
    header("Access-Control-Allow-Origin: https://www.navplan.ch");
}
header('Access-Control-Allow-Methods: POST, GET, OPTIONS, DELETE, PUT');
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Headers: Content-Type, X-Requested-With");

// handle preflight requests
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit();
}

// CSRF protection: a cross-site form cannot set a custom header, so state-changing requests must carry one
if (!in_array($_SERVER['REQUEST_METHOD'], ['GET', 'HEAD'], true) && empty($_SERVER['HTTP_X_REQUESTED_WITH'])) {
    http_response_code(403);
    exit();
}

// create DI container
// TODO: use environment files
$diContainer = new ProdNavplanDiContainer();
