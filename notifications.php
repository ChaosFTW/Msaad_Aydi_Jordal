<?php
require __DIR__ . '/config.php';
require __DIR__ . '/layout.php';
$user = require_login();
$me = (int) $user['id'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (csrf_ok($_POST['csrf'] ?? null)) {
        query('DELETE FROM notifications WHERE user_id = ?', [$me]);
    }
    header('Location: notifications.php');
    exit;
}

$items = query(
    'SELECT n.*, u.display_name, u.avatar, p.content FROM notifications n
     JOIN users u ON u.id = n.actor_id
     LEFT JOIN posts p ON p.id = n.post_id
     WHERE n.user_id = ? AND ' . not_blocked('n.actor_id', $me) . '
     ORDER BY n.id DESC LIMIT 100',
    [$me]
)->fetchAll();

// Everything shown here is now read.
query('UPDATE notifications SET is_read = 1 WHERE user_id = ?', [$me]);

$messages = [
    'like' => 'liked your post',
    'comment' => 'commented on your post',
    'share' => 'shared your post',
    'follow' => 'started following you',
    'vote' => 'voted on your poll',
];

page_start('Notifications');
?>
<div class="box">
    <p class="links" style="margin: 0 0 20px"><a href="index.php">&larr; Back to feed</a></p>
    <h1>Notifications</h1>
    <?php foreach ($items as $n): ?>
        <div class="item note <?= $n['is_read'] ? '' : 'unread' ?>">
            <img src="<?= e($n['avatar']) ?>" alt="">
            <div>
                <p><strong><?= e($n['display_name']) ?></strong> <?= $messages[$n['type']] ?></p>
                <?php if ($n['content']): ?><p class="quote"><?= e(mb_strimwidth($n['content'], 0, 80, '...')) ?></p><?php endif; ?>
                <small><?= e(date('d/m/Y H:i', strtotime($n['created_at']))) ?></small>
            </div>
        </div>
    <?php endforeach; ?>
    <?php if (!$items): ?>
        <p>No notifications yet.</p>
    <?php else: ?>
        <form method="post" onsubmit="return confirm('Delete your notification history?')" style="margin-top: 15px">
            <?= csrf_field() ?>
            <button class="danger">Clear history</button>
        </form>
    <?php endif; ?>
</div>
<?php page_end(); ?>
