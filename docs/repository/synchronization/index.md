---
title: Synchronization
tags:
  - sync
---

## Supported protocols

- [Git](git.md)
- [Dropbox](dropbox.md)
- [WebDAV](webdav.md)
- [SSH / SFTP](sftp.md)

## Features

You can sync a subfolder instead of the whole remote folder, e.g. only `root/notes` within `root`.

You can generate private and public ssh keys within Zettel Notes. [Git](./git.md) and [SSH](./sftp.md) synchronization support keys generated via Keys Manager. See [Keys Manager](./keys-manager.md)

To sync every time a note is saved, enable `Settings > Synchronization > Trigger sync on saving note`.

## Background synchronization

To enable background sync, turn on `Settings > Synchronization > Enable background synchronization`

Optional constraints:

- Only sync while device is charging
- Only sync while on WiFi
- Only sync when battery level is above defined level

Available intervals:

- 5 mins [v3.0.2](../../changelog.md#302){ .zn-version }
- 10 mins [v3.0.2](../../changelog.md#302){ .zn-version }
- 15 mins
- 30 mins
- 1 hour
- 3 hours
- 6 hours
- 12 hours
- 24 hours

If syncing is slow, you can restrict it to run only while the app is in the background.

!!! tip

    Sync settings can be overridden per repository, e.g. Wi-Fi only for one and charging only for another. Go to `Repositories > <Repository> Setting > Edit Synchronization > Configure synchronization`.

### Manual synchronization

To sync only manually, disable these options in `Settings > Synchronization`

- Enable background synchronization
- Trigger synchronization on
    - Application start
    - Saving note 
    - Swipe refresh

Then sync by tapping the sync button in the left navigation drawer.

![manual synchronization](../../assets/img/nav-drawer-manual-synchronization.jpeg)

## Configure Conflict Resolution 

Configure conflict handling in `Settings > Synchronization` with the **Conflict Resolution** and **Merge Strategy** options. **Conflict Resolution** applies to all sync methods. **Merge Strategy** applies to Dropbox, WebDAV and SFTP; Git merges changes itself (see [Git](git.md#how-sync-handles-conflicts)).

- **Conflict Resolution**
    - Auto
        - The default strategy
    - Prefer Local Changes
        - Changes in Zettel Notes overwrite changes on the server
    - Prefer Remote Changes
        - Changes on the server overwrite changes in Zettel Notes
- **Merge Strategy**
    - These options are enabled only for Auto Conflict Resolution strategy
    - 3 options are provided
        - Default
            - Merge changes from Zettel Notes and the server
        - Prefer Old Changes
            - Older changes win, from either side
        - Prefer New Changes (Preferred Option)
            - Newer changes win, from either side

### Encrypted notes and repositories

- [Encrypted notes](../encryption.md) are never merged line by line, because the result could not be decrypted. With **Auto**, the newer file is kept and the other one is saved, still encrypted, as a copy named `Note (conflict <date time>).md`. With **Prefer Local Changes** or **Prefer Remote Changes**, that side is kept.
- [Encrypted repositories (gocryptfs)](../encryption.md#encrypted-repositories-gocryptfs) sync only their encrypted files, never decrypted notes. When a file changed on both sides, the newer file is kept.