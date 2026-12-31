<?php
// Run: php tests/passwords.php (no database or credentials required).
require_once __DIR__ . '/../lib/passwords.php';

function check(bool $condition, string $message): void {
    if (!$condition) {
        fwrite(STDERR, "FAIL: $message\n");
        exit(1);
    }
    echo "PASS: $message\n";
}

check(registryArgon2Available(), 'PHP supports Argon2id');
$password = 'synthetic-test-password';
$old = password_hash($password, PASSWORD_BCRYPT);
check(password_verify($password, $old), 'existing bcrypt password verifies');
check(!password_verify('wrong-password', $old), 'bcrypt rejects wrong password');
check(registryPasswordNeedsRehash($old), 'bcrypt hash needs upgrade');

$new = registryPasswordHash($password);
check(password_get_info($new)['algoName'] === 'argon2id', 'new hash uses Argon2id');
check(password_verify($password, $new), 'same password verifies after upgrade');
check(!password_verify('wrong-password', $new), 'Argon2id rejects wrong password');
check(!registryPasswordNeedsRehash($new), 'current hash does not need another upgrade');
check($new !== registryPasswordHash($password), 'independent hashes use different salts');
