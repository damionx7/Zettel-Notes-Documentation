---
title: Note Encryption
tags:
  - repositories
  - security
  - encryption
---

Encryption is configured per repository. To enable it, go to `Repositories > Long press on a repository > Encryption`

## Encryption Methods

### 1. End-to-End Encryption

- All **newly created notes** in this repository will be encrypted.  
- Your **password** is securely stored in the **Android Keystore**.  
- The **salt** and other decryption details are embedded within each encrypted note file.  
- You can **share encrypted notes** with others (e.g., via email); the recipient only needs the **password** to decrypt them.

### 2. Password-Based Encryption

- Notes are encrypted using a **user-defined password**.  
- If you **uninstall Zettel Notes** (which clears the SALT) or **forget the password**, the notes **cannot be decrypted**.  
- Decryption is possible **between Android devices** if the same `salt` is used.  
  - To do this, copy the salt from `Settings > Security > Encryption Salt`  
- If two devices have the **same salt** and the user knows the password, encrypted notes can be **shared and decrypted** across devices.  
- Only a **one-way password hash** (Argon2id, with a random salt) is stored **locally**. This hash is used to verify the password during decryption.  
- The **user password is never stored** in Zettel Notes.  
- If the password is reasonably strong, it is **not possible** to recover it from the stored hash.

### 3. OpenPGP Encryption

- Notes are encrypted using a **PGP key provided by an external OpenPGP application**.  
- This is enabled through integration with [**OpenKeychain: Easy PGP**](https://play.google.com/store/apps/details?hl=en&id=org.sufficientlysecure.keychain).  

### 4. PGP Key Encryption

- An **in-app PGP key** is used for encryption.  
- You can **generate the key** via `Settings` > `Keys Manager`  
- Note encryption and decryption are **seamless**, similar to **End-to-End Encryption**.

## Encrypted repositories (gocryptfs)

Besides per-note encryption, a whole repository can be stored in a [gocryptfs](https://github.com/rfjakob/gocryptfs) encrypted folder [v3.1.4](../changelog.md#314){ .zn-version }. gocryptfs encrypts each file, and its file name, separately, so an encrypted repository works with file-based sync tools.

You can set one up from the redesigned repository creation screen in two ways:

| Option | Use it when |
| --- | --- |
| Create a new encrypted repository | You are starting a new vault for your notes. |
| Use an existing encrypted repository | You already have a gocryptfs folder, for example one created on a computer or with another Android app. |

When a gocryptfs repository syncs, only its encrypted files are uploaded and downloaded. Decrypted notes never leave the device. See [Encrypted notes and repositories](synchronization/index.md#encrypted-notes-and-repositories).

Encrypted repositories need a device with a 64-bit ARM or x86_64 processor ([v3.1.6](../changelog.md#316){ .zn-version } added x86_64). On other devices the option is not shown.

!!! warning

    If you forget the password of a gocryptfs repository, its notes cannot be decrypted.

## Biometric unlock

[v3.1.7](../changelog.md#317){ .zn-version }

Encrypted repositories (gocryptfs) and password-based encryption repositories can be unlocked with your fingerprint or face instead of the password.

- Turn it on when you create an encrypted repository, after you unlock it with the password (**Unlock with biometrics next time?**), or with **Unlock with biometrics** in the repository settings.
- The password always works as a fallback.
- Your password is not stored. Zettel Notes stores only the derived key, protected by the Android Keystore, and it can be used only after a biometric check.
- Biometric unlock is turned off automatically when the fingerprints or faces on the device change, the repository password changes, or the encryption salt changes. Enter the password and turn it on again.

This is separate from [App Lock](../app-lock.md).

## Encryption and search

Encrypted notes are decrypted only when you open them. By default, their content is still indexed so that search can find them. To keep encrypted content out of the search index, change the option in `Settings > Security`.

[Note history](../note/editor/index.md#revision-note-history-button) of encrypted notes is encrypted as well.

## Decrypt password-encrypted notes outside the app

To decrypt [Password-Based Encryption](#2-password-based-encryption) notes on a computer using your password and encryption salt, see [Out-of-App Decryption](out-of-app-decryption.md).

