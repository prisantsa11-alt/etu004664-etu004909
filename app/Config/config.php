<?php

return [
    'db' => [
        'dsn'      => 'mysql:host=127.0.0.1;port=3306;dbname=livraison_tana;charset=utf8mb4',
        'user'     => 'root',
        'password' => '',
        'options'  => [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ],
    ],
    'views_path' => __DIR__ . '/../views',
];