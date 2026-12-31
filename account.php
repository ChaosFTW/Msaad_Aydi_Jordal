<?php
require __DIR__ . '/config.php';
require __DIR__ . '/layout.php';
$user = require_login();
$me = (int) $user['id'];
$error = '';

// Saves an uploaded picture and returns its path.
function save_avatar(array $file): string
{
    if ($file['error'] !== UPLOAD_ERR_OK || $file['size'] > 2 * 1024 * 1024) {
        throw new RuntimeException('The picture must be smaller than 2 MB.');
    }
    $types = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/gif' => 'gif', 'image/webp' => 'webp'];
    $type = (new finfo(FILEINFO_MIME_TYPE))->file($file['tmp_name']);
    if (!isset($types[$type]) || !getimagesize($file['tmp_name'])) {
        throw new RuntimeException('Only JPG, PNG, GIF or WEBP pictures are allowed.');
    }
    $path = 'uploads/' . bin2hex(random_bytes(12)) . '.' . $types[$type];
    if (!move_uploaded_file($file['tmp_name'], __DIR__ . '/' . $path)) {
        throw new RuntimeException('Could not save the picture.');
    }
    return $path;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';
    try {
        if (!csrf_ok($_POST['csrf'] ?? null)) {
            throw new RuntimeException('The form expired, please try again.');
        }

        if ($action === 'profile') {
            $name = trim($_POST['display_name'] ?? '');
            $email = trim($_POST['email'] ?? '');
            $bio = trim($_POST['bio'] ?? '');
            if (!valid_name($name) || mb_strtolower($name) === 'you') {
                throw new RuntimeException('Name: 2 to 50 letters, numbers, spaces or _ . - ("you" is reserved).');
            }
            if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                throw new RuntimeException('Enter a valid email address.');
            }
            if (mb_strlen($bio) > 255) {
                throw new RuntimeException('Bio is limited to 255 characters.');
            }
            if (query('SELECT 1 FROM users WHERE email = ? AND id <> ?', [$email, $me])->fetchColumn()) {
                throw new RuntimeException('This email is already used.');
            }
            $avatar = $user['avatar'];
            if (($_FILES['avatar']['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_NO_FILE) {
                $avatar = save_avatar($_FILES['avatar']);
            }
            query(
                'UPDATE users SET display_name = ?, email = ?, bio = ?, avatar = ? WHERE id = ?',
                [$name, $email, $bio, $avatar, $me]
            );
            if ($avatar !== $user['avatar'] && str_starts_with($user['avatar'], 'uploads/')) {
                @unlink(__DIR__ . '/' . $user['avatar']);
            }
        } elseif ($action === 'password') {
            if (!password_verify($_POST['current'] ?? '', $user['password_hash'])) {
                throw new RuntimeException('Current password is wrong.');
            }
            if (strlen($_POST['new'] ?? '') < 8) {
                throw new RuntimeException('New password must be at least 8 characters.');
            }
            query('UPDATE users SET password_hash = ? WHERE id = ?', [password_hash($_POST['new'], PASSWORD_DEFAULT), $me]);
            session_regenerate_id(true);
        } elseif ($action === 'delete_account') {
            if (!password_verify($_POST['current'] ?? '', $user['password_hash'])) {
                throw new RuntimeException('Password is wrong.');
            }
            $files = query('SELECT media FROM posts WHERE user_id = ? AND media IS NOT NULL', [$me])->fetchAll(PDO::FETCH_COLUMN);
            // Posts, comments, likes and follows are deleted with the user.
            query('DELETE FROM users WHERE id = ?', [$me]);
            if (str_starts_with($user['avatar'], 'uploads/')) {
                @unlink(__DIR__ . '/' . $user['avatar']);
            }
            foreach ($files as $path) {
                @unlink(__DIR__ . '/' . $path);
            }
            $_SESSION = [];
            session_destroy();
            header('Location: register.php');
            exit;
        } elseif ($action === 'delete_post') {
            $id = (int) ($_POST['id'] ?? 0);
            $media = query('SELECT media FROM posts WHERE id = ? AND user_id = ?', [$id, $me])->fetchColumn();
            query('DELETE FROM posts WHERE id = ? AND user_id = ?', [$id, $me]);
            if ($media) {
                @unlink(__DIR__ . '/' . $media);
            }
        } elseif ($action === 'unfollow') {
            query('DELETE FROM follows WHERE follower_id = ? AND followed_id = ?', [$me, (int) ($_POST['id'] ?? 0)]);
        } elseif ($action === 'unblock') {
            query('DELETE FROM blocks WHERE blocker_id = ? AND blocked_id = ?', [$me, (int) ($_POST['id'] ?? 0)]);
        }

        // Redirect so that refreshing the page does not send the form again.
        header('Location: account.php?saved=1');
        exit;
    } catch (RuntimeException $ex) {
        if ($ex instanceof PDOException) {
            throw $ex;
        }
        $error = $ex->getMessage();
    }
}

$posts = query('SELECT * FROM posts WHERE user_id = ? ORDER BY created_at DESC, id DESC', [$me])->fetchAll();
$follows = query('SELECT u.id, u.username, u.display_name FROM follows f JOIN users u ON u.id = f.followed_id
    WHERE f.follower_id = ? ORDER BY u.display_name', [$me])->fetchAll();
$blocked = query('SELECT u.id, u.username, u.display_name FROM blocks b JOIN users u ON u.id = b.blocked_id
    WHERE b.blocker_id = ? ORDER BY u.display_name', [$me])->fetchAll();

page_start('My account');
?>
<div class="box">
    <p class="links" style="margin: 0 0 20px">
        <a href="index.php">&larr; Back to feed</a>
        <a href="notifications.php">Notifications</a>
    </p>
    <form method="post" action="logout.php" style="float: right">
        <?= csrf_field() ?>
        <button>Disconnect</button>
    </form>
    <div class="head">
        <img class="avatar" src="<?= e($user['avatar']) ?>" alt="Profile picture">
        <div>
            <h2><?= e($user['display_name']) ?></h2>
            <p>@<?= e($user['username']) ?></p>
        </div>
    </div>
    <?php if ($error): ?><p class="error"><?= e($error) ?></p>
    <?php elseif (isset($_GET['saved'])): ?><p class="success">Saved.</p><?php endif; ?>

    <form method="post" enctype="multipart/form-data">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="profile">
        <label>Name <input name="display_name" value="<?= e($user['display_name']) ?>" required></label>
        <label>Email <input type="email" name="email" value="<?= e($user['email']) ?>" required></label>
        <label>Bio <textarea name="bio" rows="3" maxlength="255"><?= e($user['bio']) ?></textarea></label>
        <label>Profile picture (max 2 MB) <input type="file" name="avatar" accept="image/*"></label>
        <button>Save profile</button>
    </form>
</div>

<div class="box">
    <h2>Change password</h2>
    <form method="post">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="password">
        <label>Current password <input type="password" name="current" required></label>
        <label>New password <input type="password" name="new" minlength="8" required></label>
        <button>Change password</button>
    </form>
</div>

<div class="box">
    <h2>My posts (<?= count($posts) ?>)</h2>
    <?php foreach ($posts as $p): ?>
        <div class="item">
            <span><?= nl2br(e($p['content'])) ?>
                <?php if ($p['media_type']): ?><a href="<?= e($p['media']) ?>" target="_blank">[<?= e($p['media_type']) ?>]</a><?php endif; ?>
            </span>
            <form method="post" onsubmit="return confirm('Delete this post?')">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="delete_post">
                <input type="hidden" name="id" value="<?= (int) $p['id'] ?>">
                <button class="danger">Delete</button>
            </form>
        </div>
    <?php endforeach; ?>
    <?php if (!$posts): ?><p>No posts yet.</p><?php endif; ?>
</div>

<div class="box">
    <h2>Following (<?= count($follows) ?>)</h2>
    <?php foreach ($follows as $person): ?>
        <div class="item">
            <span><?= e($person['display_name']) ?> (@<?= e($person['username']) ?>)</span>
            <form method="post">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="unfollow">
                <input type="hidden" name="id" value="<?= (int) $person['id'] ?>">
                <button class="danger">Unfollow</button>
            </form>
        </div>
    <?php endforeach; ?>
    <?php if (!$follows): ?><p>You follow nobody yet.</p><?php endif; ?>
</div>

<div class="box">
    <h2>Blocked (<?= count($blocked) ?>)</h2>
    <?php foreach ($blocked as $person): ?>
        <div class="item">
            <span><?= e($person['display_name']) ?> (@<?= e($person['username']) ?>)</span>
            <form method="post">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="unblock">
                <input type="hidden" name="id" value="<?= (int) $person['id'] ?>">
                <button class="">Unblock</button>
            </form>
        </div>
    <?php endforeach; ?>
    <?php if (!$blocked): ?><p>You blocked nobody.</p><?php endif; ?>
</div>

<div class="box">
    <h2>Delete my account</h2>
    <form method="post" onsubmit="return confirm('Delete your account and all your posts? This cannot be undone.')">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="delete_account">
        <label>Your password <input type="password" name="current" required></label>
        <button class="danger">Delete account</button>
    </form>
</div>
<?php page_end(); ?>
