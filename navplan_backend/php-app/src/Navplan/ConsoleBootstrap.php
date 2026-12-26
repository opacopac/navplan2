<?php declare(strict_types=1);

use Navplan\ProdNavplanDiContainer;

// console scripts must never run through the web server
if (PHP_SAPI !== 'cli') {
    http_response_code(404);
    exit;
}

require_once __DIR__ . "/../Autoloader.php";

// create DI container
$diContainer = new ProdNavplanDiContainer();
