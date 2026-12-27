---
title: AI Chat Plugin
tags:
  - plugins
  - ai
---

!!! info
    Download from [Play Store](https://play.google.com/store/apps/details?id=org.eu.thedoc.zettelnotes.buttons.chat) or F-Droid

Chat with an AI model from the note you are writing, and put the replies into the note.

!!! note
    The chat works without an API key, using free AI from OVHcloud. You can also use your own [OpenAI API key](https://platform.openai.com/account/api-keys) or an OpenAI-compatible server. This is an unofficial app and isn't affiliated with OpenAI.

## Free AI

If you haven't set an API key, the chat uses [OVHcloud AI Endpoints](https://www.ovhcloud.com/en/public-cloud/ai-endpoints/). The plugin asks you once before it sends anything there.

The free AI answers about 2 messages a minute, shared by everyone on your network. If it is busy, wait a minute and send again. For more, connect to your own server.

## Connect to a server

Open the plugin's settings from the chat screen.

| Setting | What to enter |
| --- | --- |
| **API Key** | The key for your server. Leave it empty to use the free AI, or if your own server doesn't need a key. |
| **API Url** | The server's address. The host alone, an address ending in `/v1`, and the full `/chat/completions` address all work. The default is `https://api.openai.com`. |
| **Model** | Pick from the server's list, or type a model name. |
| **System Prompt** | Instructions on the style and behavior of the AI. |

Servers on your own network, such as Ollama or LM Studio, can use an `http://` address, for example `http://192.168.1.20:11434`. All other servers must use `https://`.

## Use a reply

Finished replies have these buttons:

| Button | Action |
| --- | --- |
| **Insert** | Adds the reply to the note. Shown when you opened the chat from a note. |
| **Replace** | Replaces the text you selected in the note. Shown when you opened the chat with text selected. |
| **Copy** | Copies the reply. |

While a reply is arriving, the send button turns into a stop button. The text received so far is kept.

## Chat about the current note

Turn on **Include this note** above the message box to send the note's text along with your messages. It is off each time you open the chat. For long notes, only the first 100,000 characters are sent.

If you select text before you open the chat, that text goes in the message box instead, and **Include this note** and the quick prompts are hidden.

The quick prompts **Summarise**, **Find gaps**, **Suggest tags** and **Suggest links** turn it on and send right away. **Suggest links** proposes topics to link to; the plugin can't see your other notes.

## Saved chats

Chats are saved on your device, and the last one reopens when you return. From the chat screen you can start a new chat, open or delete saved chats, and use **Save chat as note** to turn a chat into a note.

To stop saving new chats, turn off **Save chats** in the plugin's settings. Chats already saved stay until you delete them.

## Colors

The chat uses your wallpaper colors on Android 12 and later. Turn off **Material You colours** in the plugin's settings to use the standard colors.

## Privacy

- Your messages, and the note's text while **Include this note** is on, are sent to the server you set in **API Url**, or to OVHcloud if you use the free AI.
- OVHcloud says it doesn't store messages or train AI on them, and runs its models in the EU. It logs your IP address.
- The API key and saved chats are encrypted on your device and left out of Android backups. Enter the key again after moving to a new device.
