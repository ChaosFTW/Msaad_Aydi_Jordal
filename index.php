<?php
// Serves your original index.html (unchanged on disk) filled with database data.
require __DIR__ . '/config.php';
$user = require_login();
$me = (int) $user['id'];

$visible = not_blocked('p.user_id', $me);

$posts = [];
$rows = query(
    "SELECT p.*, u.display_name, u.avatar,
        (SELECT COUNT(*) FROM post_likes l WHERE l.post_id = p.id) AS likes,
        EXISTS(SELECT 1 FROM post_likes l WHERE l.post_id = p.id AND l.user_id = ?) AS liked,
        EXISTS(SELECT 1 FROM post_shares s WHERE s.post_id = p.id AND s.user_id = ?) AS shared,
        EXISTS(SELECT 1 FROM follows f WHERE f.followed_id = p.user_id AND f.follower_id = ?) AS following
     FROM posts p JOIN users u ON u.id = p.user_id
     WHERE $visible
     ORDER BY p.created_at DESC, p.id DESC",
    [$me, $me, $me]
);
foreach ($rows as $r) {
    $posts[$r['id']] = [
        'id' => (int) $r['id'],
        'authorId' => (int) $r['user_id'],
        'userName' => (int) $r['user_id'] === $me ? 'You' : $r['display_name'],
        'userImg' => $r['avatar'],
        'content' => text($r['content']),
        'genre' => $r['genre'] === null ? null : text($r['genre']),
        'media' => $r['media'],
        'mediaType' => $r['media_type'],
        'likes' => (int) $r['likes'],
        'liked' => (bool) $r['liked'],
        'shares' => (int) $r['shares'],
        'shared' => (bool) $r['shared'],
        'following' => (bool) $r['following'],
        'comments' => [],
        'poll' => null,
    ];
}

$options = query(
    'SELECT o.post_id, o.position, o.label,
        (SELECT COUNT(*) FROM poll_votes v WHERE v.post_id = o.post_id AND v.position = o.position) AS votes,
        EXISTS(SELECT 1 FROM poll_votes v WHERE v.post_id = o.post_id AND v.position = o.position AND v.user_id = ?) AS mine
     FROM poll_options o ORDER BY o.post_id, o.position',
    [$me]
);
foreach ($options as $o) {
    if (!isset($posts[$o['post_id']])) {
        continue;
    }
    $posts[$o['post_id']]['poll'] ??= ['voted' => null, 'options' => []];
    $posts[$o['post_id']]['poll']['options'][] = ['label' => text($o['label']), 'votes' => (int) $o['votes']];
    if ($o['mine']) {
        $posts[$o['post_id']]['poll']['voted'] = (int) $o['position'];
    }
}

$comments = query(
    'SELECT c.*, u.display_name FROM comments c JOIN users u ON u.id = c.user_id
     WHERE ' . not_blocked('c.user_id', $me) . ' ORDER BY c.id'
);
foreach ($comments as $c) {
    if (isset($posts[$c['post_id']])) {
        $posts[$c['post_id']]['comments'][] = [
            'user' => (int) $c['user_id'] === $me ? 'You' : $c['display_name'],
            'text' => text($c['content']),
        ];
    }
}

// Random people I do not follow yet.
$suggestions = query(
    'SELECT id, username, display_name AS name, avatar FROM users u
     WHERE id <> ? AND id NOT IN (SELECT followed_id FROM follows WHERE follower_id = ?)
       AND ' . not_blocked('u.id', $me) . ' ORDER BY RAND() LIMIT 3',
    [$me, $me]
)->fetchAll();

$data = [
    'csrf' => csrf_token(),
    'posts' => array_values($posts),
    'suggestions' => $suggestions,
    'genres' => query('SELECT name FROM genres ORDER BY id')->fetchAll(PDO::FETCH_COLUMN),
    'unread' => (int) query('SELECT COUNT(*) FROM notifications WHERE user_id = ? AND is_read = 0 AND '
        . not_blocked('actor_id', $me), [$me])->fetchColumn(),
    'user' => [
        'id' => $me,
        'displayName' => $user['display_name'],
        'username' => $user['username'],
        'bio' => $user['bio'],
        'avatar' => $user['avatar'],
    ] + follow_counts($me),
];

$html = file_get_contents(__DIR__ . '/index.html');
// "/assests/..." only works at the web root; make it work inside htdocs/jordal too.
$html = str_replace('"/assests/', '"assests/', $html);

$json = json_encode($data, JSON_HEX_TAG | JSON_HEX_AMP | JSON_UNESCAPED_UNICODE | JSON_INVALID_UTF8_SUBSTITUTE);
$extra = "<script>window.JORDAL = $json;</script>\n    <script src=\"bridge.js\"></script>\n</body>";

header('Cache-Control: no-store');
$html = str_replace('</head>', '    <link rel="stylesheet" href="feed.css"></head>', $html);
echo str_replace('</body>', $extra, $html);
