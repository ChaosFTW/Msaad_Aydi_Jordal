<?php
// Receives the actions done on the page and saves them in the database.
require __DIR__ . '/config.php';
header('Content-Type: application/json; charset=utf-8');

function reply(array $data, int $status = 200): void
{
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

$user = current_user();
if (!$user) {
    reply(['error' => 'Please log in again'], 401);
}
if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !csrf_ok($_SERVER['HTTP_X_CSRF_TOKEN'] ?? null)) {
    reply(['error' => 'Invalid request, reload the page'], 403);
}

$isForm = str_starts_with($_SERVER['CONTENT_TYPE'] ?? '', 'multipart/form-data');
$in = $isForm ? $_POST : json_decode(file_get_contents('php://input'), true);
if ($isForm && !$in) {
    reply(['error' => 'The file is too large for the server'], 413);
}
if (!is_array($in)) {
    reply(['error' => 'Invalid data'], 400);
}
$me = (int) $user['id'];
$action = $in['action'] ?? '';
$postId = (int) ($in['postId'] ?? 0);
$content = is_string($in['content'] ?? null) ? trim($in['content']) : '';

if (in_array($action, ['like', 'share', 'comment', 'vote'], true)) {
    // The owner of the post receives the notification.
    $owner = (int) query('SELECT user_id FROM posts WHERE id = ? AND ' . not_blocked('user_id', $me), [$postId])->fetchColumn();
    if (!$owner) {
        reply(['error' => 'Post not found'], 404);
    }
}
$hasFile = $action === 'post' && isset($_FILES['file']);
if (in_array($action, ['post', 'comment'], true)
    && (($content === '' && !$hasFile) || mb_strlen($content) > 2000)) {
    reply(['error' => 'Text must be 1 to 2000 characters'], 400);
}

// Checks an uploaded image or video and saves it. Returns [path, type].
function save_media(array $file): array
{
    $types = [
        'image/jpeg' => ['jpg', 'image', 5], 'image/png' => ['png', 'image', 5],
        'image/gif' => ['gif', 'image', 5], 'image/webp' => ['webp', 'image', 5],
        'video/mp4' => ['mp4', 'video', 35], 'video/webm' => ['webm', 'video', 35],
    ];
    if ($file['error'] !== UPLOAD_ERR_OK) {
        reply(['error' => 'Upload failed, the file may be too large'], 400);
    }
    $mime = (new finfo(FILEINFO_MIME_TYPE))->file($file['tmp_name']);
    if (!isset($types[$mime])) {
        reply(['error' => 'Use a JPG, PNG, GIF, WEBP, MP4 or WEBM file'], 400);
    }
    [$extension, $type, $maxMB] = $types[$mime];
    if ($file['size'] > $maxMB * 1024 * 1024) {
        reply(['error' => "The $type must be smaller than $maxMB MB"], 400);
    }
    $path = 'uploads/' . bin2hex(random_bytes(12)) . ".$extension";
    if (!move_uploaded_file($file['tmp_name'], __DIR__ . '/' . $path)) {
        reply(['error' => 'Could not save the file'], 500);
    }
    return [$path, $type];
}

switch ($action) {
    case 'post':
        $genre = is_string($in['genre'] ?? null) ? $in['genre'] : '';
        $genre = query('SELECT name FROM genres WHERE name = ?', [$genre])->fetchColumn();
        if ($genre === false) {
            reply(['error' => 'Choose a genre'], 400);
        }
        [$media, $mediaType] = $hasFile ? save_media($_FILES['file']) : [null, null];
        $options = [];
        foreach (is_array($in['options'] ?? null) ? $in['options'] : [] as $label) {
            if (is_string($label) && trim($label) !== '') {
                $options[] = mb_substr(trim($label), 0, 80);
            }
        }
        if ($options && (count($options) < 2 || count($options) > 4 || $content === '')) {
            reply(['error' => 'A poll needs a question and 2 to 4 options'], 400);
        }
        query('INSERT INTO posts (user_id, content, media, media_type, genre) VALUES (?, ?, ?, ?, ?)',
            [$me, $content, $media, $mediaType, $genre]);
        $newId = (int) db()->lastInsertId();
        foreach ($options as $position => $label) {
            query('INSERT INTO poll_options (post_id, position, label) VALUES (?, ?, ?)', [$newId, $position, $label]);
        }
        reply(['id' => $newId, 'content' => text($content), 'media' => $media, 'mediaType' => $mediaType,
            'options' => array_map('text', $options)]);

    case 'genre':
        $name = is_string($in['name'] ?? null) ? trim($in['name']) : '';
        if (!valid_name($name) || mb_strlen($name) > 20 || $name === '+' || mb_strtolower($name) === 'all') {
            reply(['error' => 'Genre: 2 to 20 letters or numbers ("All" already exists)'], 400);
        }
        $existing = query('SELECT name FROM genres WHERE name = ?', [$name])->fetchColumn();
        if ($existing === false) {
            if (query('SELECT COUNT(*) FROM genres')->fetchColumn() >= 30) {
                reply(['error' => 'There are too many genres already'], 400);
            }
            query('INSERT IGNORE INTO genres (name) VALUES (?)', [$name]);
        }
        reply(['name' => $existing === false ? $name : $existing]);

    case 'vote':
        $option = (int) ($in['option'] ?? -1);
        if (!query('SELECT 1 FROM poll_options WHERE post_id = ? AND position = ?', [$postId, $option])->fetchColumn()) {
            reply(['error' => 'Option not found'], 404);
        }
        query('INSERT INTO poll_votes (post_id, user_id, position) VALUES (?, ?, ?)
            ON DUPLICATE KEY UPDATE position = VALUES(position)', [$postId, $me, $option]);
        notify($owner, $me, 'vote', $postId);
        reply(['ok' => true]);

    case 'comment':
        query('INSERT INTO comments (post_id, user_id, content) VALUES (?, ?, ?)', [$postId, $me, $content]);
        notify($owner, $me, 'comment', $postId);
        reply(['content' => text($content)]);

    case 'like':
        if (!empty($in['liked'])) {
            query('INSERT IGNORE INTO post_likes (post_id, user_id) VALUES (?, ?)', [$postId, $me]);
            notify($owner, $me, 'like', $postId);
        } else {
            unnotify($me, 'like', $postId, $owner);
            query('DELETE FROM post_likes WHERE post_id = ? AND user_id = ?', [$postId, $me]);
        }
        reply(['ok' => true]);

    case 'share':
        query('UPDATE posts SET shares = shares + 1 WHERE id = ?', [$postId]);
        query('INSERT IGNORE INTO post_shares (post_id, user_id) VALUES (?, ?)', [$postId, $me]);
        notify($owner, $me, 'share', $postId);
        reply(['ok' => true]);

    case 'follow':
    case 'block':
        $other = (int) ($in['userId'] ?? 0);
        if ($other === $me || !query('SELECT 1 FROM users WHERE id = ?', [$other])->fetchColumn()) {
            reply(['error' => 'User not found'], 404);
        }
        if ($action === 'block') {
            query('INSERT IGNORE INTO blocks (blocker_id, blocked_id) VALUES (?, ?)', [$me, $other]);
            // Blocking also removes the follows in both directions.
            query('DELETE FROM follows WHERE (follower_id = ? AND followed_id = ?) OR (follower_id = ? AND followed_id = ?)',
                [$me, $other, $other, $me]);
        } elseif (empty($in['follow'])) {
            query('DELETE FROM follows WHERE follower_id = ? AND followed_id = ?', [$me, $other]);
            unnotify($me, 'follow', null, $other);
        } else {
            if (!query('SELECT 1 FROM users WHERE id = ? AND ' . not_blocked('id', $me), [$other])->fetchColumn()) {
                reply(['error' => 'You cannot follow this user'], 403);
            }
            query('INSERT IGNORE INTO follows (follower_id, followed_id) VALUES (?, ?)', [$me, $other]);
            notify($other, $me, 'follow');
        }
        reply(follow_counts($me));
}

reply(['error' => 'Unknown action'], 400);
