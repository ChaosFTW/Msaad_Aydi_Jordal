<?php
require __DIR__ . '/config.php';
require __DIR__ . '/layout.php';

$error = '';
$login = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $login = trim($_POST['login'] ?? '');
    $user = query('SELECT * FROM users WHERE username = ? OR email = ?', [$login, $login])->fetch();

    if (!csrf_ok($_POST['csrf'] ?? null)) {
        $error = 'The form expired, please try again.';
    } elseif ($user && password_verify($_POST['password'] ?? '', $user['password_hash'])) {
        login_user((int) $user['id']);
        header('Location: index.php');
        exit;
    } else {
        $error = 'Wrong username or password.';
    }
}

page_start('Log in');
?>
<div class="box">
    <img class="brand" src="assests/logo.png" alt="Jordal">
    <h1>Log in</h1>
    <?php if ($error): ?><p class="error"><?= e($error) ?></p><?php endif; ?>
    <form method="post">
        <?= csrf_field() ?>
        <label>Username or email <input name="login" value="<?= e($login) ?>" required></label>
        <label>Password <input type="password" name="password" required></label>
        <button>Log in</button>
    </form>
    <p class="links"><a href="register.php">Create an account</a></p>
</div>
<?php page_end(); ?>
