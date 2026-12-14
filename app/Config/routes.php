<?php

use App\Controllers\AuthController;
use App\Middlewares\AuthMiddleware;

Flight::route('GET /', function () {
    echo '<h1>Coopérative de livraison à moto - Antananarivo</h1>';
});

// Exemple avec un contrôleur :
// Flight::route('GET /tournees', [TourneeController::class, 'index']);