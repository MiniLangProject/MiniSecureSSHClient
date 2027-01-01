// Copyright 2027 Nils Kopal
// SPDX-License-Identifier: Apache-2.0
// Narrow x64 ABI. The MiniLang caller owns all buffers, including the output.
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include "monocypher.h"
#include "optional/monocypher-ed25519.h"
#include "mbedtls/aes.h"
#include "mbedtls/platform_util.h"

#ifdef _WIN32
#define API __declspec(dllexport)
#else
#define API __attribute__((visibility("default")))
#endif

int bcrypt_pbkdf(const char *, size_t, const uint8_t *, size_t, uint8_t *, size_t, unsigned int);

// The OpenSSH caller needs 32 bytes of key and 16 bytes of counter.
API int msssh_bcrypt(const char *password, size_t n, const uint8_t *salt, size_t m,
                     unsigned rounds, uint8_t *out, size_t size) {
    if (!password || !n || !salt || m < 8 || m > 64 || rounds < 1 || rounds > 512 ||
        !out || size != 48) return -1;
    return bcrypt_pbkdf(password, n, salt, m, out, size, rounds);
}

// PuTTY v3 takes the encryption key, IV and MAC key from a single Argon2 output.
// Limit memory and work before allocating anything based on a key file.
API int msssh_argon(const uint8_t *password, size_t n, const uint8_t *salt, size_t m,
                    unsigned memory, unsigned passes, unsigned lanes, unsigned type,
                    uint8_t *out, size_t size) {
    if (!password || !n || !salt || m < 8 || m > 64 || !out || size != 80 ||
        lanes < 1 || lanes > 16 || memory < 8 * lanes || memory > 262144 ||
        passes < 1 || passes > 128 || memory * passes > 2097152 || type > 2) return -1;
    if (n > UINT32_MAX) return -1;
    size_t bytes = (size_t)memory * 1024;
    void *workspace = malloc(bytes);
    if (!workspace) return -1;
    crypto_argon2_config params = {type, memory, passes, lanes};
    crypto_argon2_inputs input = {password, salt, (uint32_t)n, (uint32_t)m};
    crypto_argon2(out, size, workspace, params, input, crypto_argon2_no_extras);
    crypto_wipe(workspace, bytes);
    free(workspace);
    return 0;
}

// Monocypher consumes its seed. Keep the caller's vault buffer intact.
API int msssh_ed(const uint8_t *seed, size_t n, const uint8_t *message, size_t length,
                 uint8_t *out, size_t size) {
    if (!seed || n != 32 || !out || (size != 32 && size != 64) || (!message && length)) return -1;
    uint8_t private_key[64], public_key[32], copy[32];
    memcpy(copy, seed, 32);
    crypto_ed25519_key_pair(private_key, public_key, copy);
    if (size == 32) memcpy(out, public_key, 32);
    else crypto_ed25519_sign(out, private_key, message, length);
    crypto_wipe(private_key, sizeof private_key);
    return 0;
}

API int msssh_cbc(int encrypt, const uint8_t *material, size_t size,
                  const uint8_t *data, size_t n, uint8_t *out, size_t cap) {
    if (!material || size != 80 || !data || !out || n != cap || !n || n % 16) return -1;
    mbedtls_aes_context ctx;
    uint8_t iv[16];
    memcpy(iv, material + 32, sizeof iv);
    mbedtls_aes_init(&ctx);
    int rc = encrypt ? mbedtls_aes_setkey_enc(&ctx, material, 256)
                     : mbedtls_aes_setkey_dec(&ctx, material, 256);
    if (!rc) rc = mbedtls_aes_crypt_cbc(&ctx, encrypt ? MBEDTLS_AES_ENCRYPT : MBEDTLS_AES_DECRYPT,
                                        n, iv, data, out);
    mbedtls_aes_free(&ctx);
    mbedtls_platform_zeroize(iv, sizeof iv);
    return rc;
}
