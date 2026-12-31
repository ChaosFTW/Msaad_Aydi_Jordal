<?php
require __DIR__ . '/config.php';
require __DIR__ . '/layout.php';

$error = '';
$username = $email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    if (!csrf_ok($_POST['csrf'] ?? null)) {
        $error = 'The form expired, please try again.';
    } elseif (!preg_match('/^[A-Za-z0-9_]{3,30}$/', $username) || strtolower($username) === 'you') {
        $error = 'Username: 3 to 30 letters, numbers or _ ("you" is reserved).';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = 'Enter a valid email address.';
    } elseif (strlen($password) < 8) {
        $error = 'Password must be at least 8 characters.';
    } elseif (query('SELECT 1 FROM users WHERE username = ? OR email = ?', [$username, $email])->fetchColumn()) {
        $error = 'This username or email is already used.';
    } else {
        query(
            'INSERT INTO users (username, email, password_hash, display_name) VALUES (?, ?, ?, ?)',
            [$username, $email, password_hash($password, PASSWORD_DEFAULT), $username]
        );
        login_user((int) db()->lastInsertId());
        header('Location: index.php');
        exit;
    }
}

page_start('Create account');
?>
<div class="box">
    <img class="brand" src="assests/logo.png" alt="Jordal">
    <h1>Create account</h1>
    <?php if ($error): ?><p class="error"><?= e($error) ?></p><?php endif; ?>
    <form method="post">
        <?= csrf_field() ?>
        <label>Username <input name="username" value="<?= e($username) ?>" required></label>
        <label>Email <input type="email" name="email" value="<?= e($email) ?>" required></label>
        <label>Password <input type="password" name="password" minlength="8" required></label>
        <button>Sign up</button>
    </form>
    <p class="links"><a href="login.php">I already have an account</a></p>
</div>
<?php page_end(); ?>
