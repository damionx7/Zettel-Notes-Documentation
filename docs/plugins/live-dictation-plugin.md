---
title: Live Dictation Plugin
tags:
  - plugins
  - voice
---

Offline live dictation in a floating popup over your note, powered by [TinyASR](https://github.com/dkaraush/tinyasr) (Apache 2.0).

## How it works

1. Tap **Live Dictation** in the note editor toolbar.
2. On first use, grant microphone permission and download a language pack once (about 30–38 MB).
3. Speak while watching live words appear in grey below the editable box. Finished sentences move into the box automatically.
4. Edit your text while continuing to speak — new sentences append at the end and do not overwrite your edits.
5. Tap **Insert** to place the text at the note's cursor, **Copy** to copy it to the clipboard, or **Pause** / **Resume** recording.

Drag the popup by the handle in the top-left corner. Switching to another app pauses recording and keeps your text. Closing with text present asks for confirmation.

## Privacy

- Recognition runs completely offline on your device.
- Audio and dictated text are kept in memory only and are never written to disk or logged.
- Network access is used only to download language packs, which are verified before unpacking and stored in your device's no-backup app directory.

## Settings

Open the plugin settings to choose your default language, download additional packs, or delete downloaded packs to free space.

## Compatibility

- Requires a **64-bit** device (`arm64-v8a` or `x86_64`).
- For languages not yet covered by TinyASR (such as Catalan and Tagalog), or on 32-bit devices, continue using the [Speech to Text Plugin](speech-to-text-plugin.md).
- If the phone rotates while the popup is open and the note screen drops the result, reopen the popup and tap **Restore last dictation**.
