<?php
// OWASP baseline for Argon2id; keep the working set modest on the 1 GB Droplet.
const REGISTRY_PASSWORD_OPTIONS = ['memory_cost' => 19456, 'time_cost' => 2, 'threads' => 1];

function registryArgon2Available(): bool {
    return in_array('argon2id', password_algos(), true);
}

function registryPasswordHash(string $password): string {
    if (!registryArgon2Available()) {
        throw new RuntimeException('PHP Argon2id support is required to set registry passwords');
    }
    return password_hash($password, PASSWORD_ARGON2ID, REGISTRY_PASSWORD_OPTIONS);
}

function registryPasswordNeedsRehash(string $hash): bool {
    // Existing bcrypt accounts remain usable if an older PHP build lacks Argon2id.
    return registryArgon2Available()
        && password_needs_rehash($hash, PASSWORD_ARGON2ID, REGISTRY_PASSWORD_OPTIONS);
}
