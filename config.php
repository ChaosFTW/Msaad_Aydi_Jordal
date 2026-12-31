<?php
// XAMPP default MySQL settings. Change them only if you changed yours.
const DB_HOST = '127.0.0.1';
const DB_NAME = 'jordal';
const DB_USER = 'root';
const DB_PASS = '';

session_set_cookie_params(['httponly' => true, 'samesite' => 'Lax']);
session_start();

function db(): PDO
{
    static $pdo = null;
    if ($pdo === null) {
        try {
            $pdo = new PDO(
                'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4',
                DB_USER,
                DB_PASS,
                [
                    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                    PDO::ATTR_EMULATE_PREPARES => false,
                ]
            );
        } catch (PDOException $e) {
            http_response_code(500);
            exit('Database connection failed. Start MySQL in XAMPP and import database.sql in phpMyAdmin.');
        }
    }
    return $pdo;
}

// Run a prepared query (protects against SQL injection).
function query(string $sql, array $params = []): PDOStatement
{
    $stmt = db()->prepare($sql);
    $stmt->execute($params);
    return $stmt;
}

// Escape for PHP pages.
function e(string $s): string
{
    return htmlspecialchars($s, ENT_QUOTES, 'UTF-8');
}

// Escape text that script.js will put inside the page with innerHTML.
function text(string $s): string
{
    return htmlspecialchars($s, ENT_NOQUOTES, 'UTF-8');
}

function current_user(): ?array
{
    if (empty($_SESSION['user_id'])) {
        return null;
    }
    return query('SELECT * FROM users WHERE id = ?', [$_SESSION['user_id']])->fetch() ?: null;
}

function require_login(): array
{
    $user = current_user();
    if (!$user) {
        header('Location: login.php');
        exit;
    }
    return $user;
}

function login_user(int $id): void
{
    session_regenerate_id(true);
    $_SESSION['user_id'] = $id;
}

// SQL condition: hides users I blocked and users who blocked me.
function not_blocked(string $column, int $me): string
{
    return "$column NOT IN (SELECT blocked_id FROM blocks WHERE blocker_id = $me
        UNION SELECT blocker_id FROM blocks WHERE blocked_id = $me)";
}

function follow_counts(int $id): array
{
    return [
        'followers' => (int) query('SELECT COUNT(*) FROM follows WHERE followed_id = ?', [$id])->fetchColumn(),
        'following' => (int) query('SELECT COUNT(*) FROM follows WHERE follower_id = ?', [$id])->fetchColumn(),
    ];
}

// Save a notification for another user. Likes, shares, follows and votes are kept once.
function notify(int $to, int $from, string $type, ?int $postId = null): void
{
    if ($to === $from) {
        return;
    }
    if ($type !== 'comment') {
        unnotify($from, $type, $postId, $to);
    }
    query('INSERT INTO notifications (user_id, actor_id, type, post_id) VALUES (?, ?, ?, ?)', [$to, $from, $type, $postId]);
}

function unnotify(int $from, string $type, ?int $postId, int $to): void
{
    query('DELETE FROM notifications WHERE user_id = ? AND actor_id = ? AND type = ? AND post_id <=> ?',
        [$to, $from, $type, $postId]);
}

// Token that stops other websites from submitting forms in the user's name.
function csrf_token(): string
{
    return $_SESSION['csrf'] ??= bin2hex(random_bytes(32));
}

function csrf_field(): string
{
    return '<input type="hidden" name="csrf" value="' . csrf_token() . '">';
}

function csrf_ok(?string $token): bool
{
    return is_string($token) && hash_equals(csrf_token(), $token);
}

// Letters, numbers, spaces and _ . - only (names are shown inside the feed).
function valid_name(string $s): bool
{
    return (bool) preg_match('/^[\p{L}\p{M}\p{N} _.\-]{2,50}$/u', $s);
}
