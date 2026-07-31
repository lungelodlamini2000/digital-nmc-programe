<?php
require_once 'config.php';

function isLoggedIn() {
    return isset($_SESSION['user_id']) && isset($_SESSION['role']);
}

function isFarmer() {
    return isLoggedIn() && $_SESSION['role'] == 'farmer';
}

function isAdmin() {
    return isLoggedIn() && $_SESSION['role'] == 'admin';
}

function isDealer() {
    return isLoggedIn() && $_SESSION['role'] == 'dealer';
}

function redirectIfNotLoggedIn() {
    if (!isLoggedIn()) {
        header('Location: ' . SITE_URL . 'index.php');
        exit();
    }
}

function redirectIfNotAdmin() {
    redirectIfNotLoggedIn();
    if (!isAdmin()) {
        header('Location: ' . SITE_URL . 'index.php');
        exit();
    }
}

function redirectIfNotDealer() {
    redirectIfNotLoggedIn();
    if (!isDealer()) {
        header('Location: ' . SITE_URL . 'index.php');
        exit();
    }
}

function redirectIfNotFarmer() {
    redirectIfNotLoggedIn();
    if (!isFarmer()) {
        header('Location: ' . SITE_URL . 'index.php');
        exit();
    }
}
?>