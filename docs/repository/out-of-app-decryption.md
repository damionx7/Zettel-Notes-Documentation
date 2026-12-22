---
title: Out-of-App Decryption
tags:
  - repositories
  - security
  - encryption
---

Notes encrypted with [Password-Based Encryption](encryption.md#2-password-based-encryption) use an `iv:mac:ciphertext` format (Base64-encoded, colon-separated) with a SHA-256 hex-hashed password, PBKDF2-HMAC-SHA1 (10,000 iterations), AES-128-CBC with PKCS#7 padding, and HMAC-SHA256 verification. Because of this format, a single `openssl` command cannot decrypt them directly. You can use the Python script below on a computer instead.

!!! warning

    Back up your encryption salt from `Settings > Security > Encryption Salt` before you lose access to your device. Without both the password and the salt, password-encrypted notes cannot be decrypted.

## Requirements

- Python 3
- The `cryptography` package:

```bash
pip install cryptography
```

## Script

Save the following script as `decrypt_zettel.py`:

```python
#!/usr/bin/env python3

import sys
import base64
import hashlib
import hmac
import argparse
from pathlib import Path

try:
    from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
    from cryptography.hazmat.primitives import padding
    from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
    from cryptography.hazmat.primitives import hashes
    from cryptography.hazmat.backends import default_backend
except ImportError:
    print("Install dependency: pip install cryptography", file=sys.stderr)
    sys.exit(1)

AES_KEY_BYTES = 16
HMAC_KEY_BYTES = 32


def sha256_hex(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def derive_keys(password_hash: str, salt: bytes):
    kdf = PBKDF2HMAC(
        algorithm=hashes.SHA1(),
        length=AES_KEY_BYTES + HMAC_KEY_BYTES,
        salt=salt,
        iterations=10000,
        backend=default_backend(),
    )
    key = kdf.derive(password_hash.encode("utf-8"))
    return key[:AES_KEY_BYTES], key[AES_KEY_BYTES:]


def decrypt_string(cipher_text_iv_mac: str, password: str, salt_hash: str) -> str:
    parts = cipher_text_iv_mac.strip().split(":")
    if len(parts) != 3:
        raise ValueError("Invalid format")

    iv = base64.b64decode(parts[0])
    mac = base64.b64decode(parts[1])
    ciphertext = base64.b64decode(parts[2])
    salt = base64.b64decode(salt_hash)

    aes_key, hmac_key = derive_keys(sha256_hex(password), salt)
    expected_mac = hmac.new(hmac_key, iv + ciphertext, hashlib.sha256).digest()
    if not hmac.compare_digest(expected_mac, mac):
        raise ValueError("Wrong password, salt, or corrupted data")

    cipher = Cipher(algorithms.AES(aes_key), modes.CBC(iv), backend=default_backend())
    decryptor = cipher.decryptor()
    padded = decryptor.update(ciphertext) + decryptor.finalize()

    unpadder = padding.PKCS7(128).unpadder()
    plaintext = unpadder.update(padded) + unpadder.finalize()
    return plaintext.decode("utf-8")


def main():
    parser = argparse.ArgumentParser(description="Decrypt ZettelNotes PasswordEncryption data")
    parser.add_argument("files", nargs="*")
    parser.add_argument("-p", "--password")
    parser.add_argument("--password-file")
    parser.add_argument("-s", "--salt-hash")
    parser.add_argument("--salt-file")
    parser.add_argument("--string")
    parser.add_argument("-o", "--output")
    parser.add_argument("-d", "--directory")
    parser.add_argument("--ext", default=".txt")
    args = parser.parse_args()

    if args.password_file:
        password = Path(args.password_file).read_text().splitlines()[0].strip()
    elif args.password:
        password = args.password
    else:
        import getpass
        password = getpass.getpass("Password: ")

    if args.salt_file:
        salt_hash = Path(args.salt_file).read_text().splitlines()[0].strip()
    elif args.salt_hash:
        salt_hash = args.salt_hash
    else:
        salt_hash = input("Salt hash: ").strip()

    if args.string:
        print(decrypt_string(args.string, password, salt_hash))
        return

    files = list(args.files)
    if args.directory:
        files += [str(f) for f in sorted(Path(args.directory).rglob(f"*{args.ext}"))]
    if not files:
        parser.print_help()
        sys.exit(1)

    multi = len(files) > 1
    out_dir = Path(args.output) if multi and args.output else None
    if out_dir:
        out_dir.mkdir(parents=True, exist_ok=True)

    had_error = False
    for file in files:
        path = Path(file)
        try:
            plaintext = decrypt_string(path.read_text(encoding="utf-8").strip(), password, salt_hash)
            if multi:
                dest = (out_dir / path.name) if out_dir else path.with_suffix(".decrypted" + path.suffix)
                dest.write_text(plaintext, encoding="utf-8")
                print(dest)
            elif args.output:
                Path(args.output).write_text(plaintext, encoding="utf-8")
            else:
                print(plaintext)
        except Exception as e:
            print(f"{file}: {e}", file=sys.stderr)
            had_error = True

    if had_error:
        sys.exit(1)


if __name__ == "__main__":
    main()
```

## Usage

Decrypt a single note (you are prompted for the password and salt if omitted):

```bash
python3 decrypt_zettel.py note.md -o note.decrypted.md
```

Decrypt all `.md` files in a directory into an output folder:

```bash
python3 decrypt_zettel.py -d /path/to/notes --ext .md -o /path/to/output
```

Decrypt an inline encrypted string using a password file and salt file:

```bash
python3 decrypt_zettel.py --string "<iv:mac:ciphertext>" --password-file pass.txt --salt-file salt.txt
```

| Option | Description |
| --- | --- |
| `files` | One or more encrypted note files to decrypt. |
| `-p`, `--password` | Encryption password. Prompted interactively if omitted. |
| `--password-file` | Read the password from the first line of a file. |
| `-s`, `--salt-hash` | Base64 encryption salt from `Settings > Security > Encryption Salt`. Prompted if omitted. |
| `--salt-file` | Read the salt hash from the first line of a file. |
| `--string` | Decrypt a single inline `iv:mac:ciphertext` string and print the result. |
| `-o`, `--output` | Output file path (single file) or output directory (multiple files). |
| `-d`, `--directory` | Recursively decrypt all files matching `--ext` in a directory. |
| `--ext` | File extension to match with `--directory` (default: `.txt`). |

!!! tip

    Pass `--password-file` or omit `-p` so your password is not saved in your shell history.
