---
title: Changelog
tags:
  - reference
---

### 3.2.9

⭐ Combine Copy and Move actions in NoteBottomSheet  
🐛 Fix memory leaks and crashes

### 3.2.8

⭐ New! Toolbar size slider (75%–300%) for editor buttons, meta keys, and group popups  
⭐ New! Reorder and toggle meta keys from the editor toolbar  
🐛 Fix URLs opening by default in Edit Mode and ignore links inside code  
🐛 Fix scroll position when switching or double-tapping between view and edit modes  
🐛 Fix SSH key picker and allow multi-line paste when setting up Git  
🐛 Fix automatic backups ignoring Maximum Files

### 3.2.7

⭐ New! `$clipboard$` variable in templates and text snippets  
⭐ Settings option to hide text selection menu entries  
⭐ Separator setting for Add to Note  
⭐ Empty note name allowed when a hidden date prefix is set  
⭐ Navigation drawer highlights the open repository  
⭐ Plugin Manager lists every plugin with a short description and price  
🐛 Fix crash when sorting editor toolbar buttons

### 3.2.6

⭐ Repository picker highlights the current repository  
🐛 Fixed Back in dialogs on Android 16

### 3.2.5 

⭐ Improve adding Git repository  
🐛 Fix crash when selecting text in the note viewer  
🐛 Fix cloning a new Git repository whose folder already exists  
🐛 Fix wide headings wrapping to an empty line

### 3.2.4

⭐ Edit repository config from the repository viewer  
🐛 Fix code blocks not wrapping in view mode when Line Wrap is on  
🐛 Fix trailing-space highlight on full-width lines  
🐛 Fix recent notes dropping off the Recent widget after an edit

### 3.2.3

🐛 Fix Editor Toolbar buttons (if no buttons shown, then reset from toolbar)

### 3.2.2

⭐ Settings option to disable syncing config (.zettel-notes) folder  
🐛 Fix error when syncing broken git repository  
🐛 Fix crashing sync intents without extras

### 3.2.1

⭐ New! Sync stops if it would delete most files; deleted files go to a sync-trash folder  
⭐ New! Backups include encrypted repositories and keys, with AES-256 zip passwords  
⭐ App settings folder (.zettel-notes) now syncs across devices  
🐛 Fix code blocks going blank after returning to the app  
🐛 Fix blank repository list after a cancelled or failed unlock

### 3.2.0

⭐ New! Themed (monochrome) app icon on Android 13+  
⭐ New! Links to a heading in another note `[[note#Heading]]`  
🐛 Fix Git sync deleting many files at once (sync now stops instead)  
🐛 Fix files lost when moving a folder to another repository  
🐛 Fix letters dropped from file names in Hindi and other scripts  
🐛 Fix note title when the first heading is underlined with ===

### 3.1.9

🐛 Fix opening encrypted note from widgets  
🐛 Fix saving while two notes are open side-by-side

### 3.1.8

⭐ New! Dried Lilac and Tropical Blue accent colours  
🐛 Fix edits not syncing when leaving the app  
🐛 Fix recent edits being lost on rotation or after returning to the app  
🐛 Fix password asked twice when returning to an encrypted repository

### 3.1.7

⭐ New! Biometric unlock for encrypted repositories  
⭐ New! System (Material You) colours on Android 12+  
🐛 Fix showing notes list before decrypting repository

### 3.1.6

⭐ Support 'gocryptfs' encrypted repositories on x86 devices  
🐛 Fix task list not updating when changed in editor  
🐛 Fix crash on switching apps

### 3.1.5

🐛 Fix importing PGP Key

### 3.1.4

⭐ New! Encrypted repositories (gocryptfs)  
⭐ New! Option to use a custom action toolbar  
✨ Redesigned Repository screen  
🐛 Fix crash when a toast is shown from a background thread

### 3.1.3

⭐ New! Tasker action to add content to existing note  
⭐ New! Horizontal scroll for code spans  
🐛 Fix write on encrypted mounted volumes (e.g. DroidFS)

### 3.1.2

⭐ Feature to exclude certain tags via Repository config (excluded_tags)  
🐛 Fix foreground service crash

### 3.1.1

⭐ Bump Plugins Api to v30  
⭐ Open external images in WebView  
⭐ Pin Memo on long press  
🐛 Fix TOC headings in code blocks showing in outline

### 3.1.0

⭐ Add new background colors  
⭐ Change 'Draft Notes' to 'Memo'  
⭐ Change default repository icon  
⭐ Option to open images with other apps  
⭐ Upgrade target android sdk to 36 and min sdk to 26  
🐛 Fix divider color  
🐛 Fix double space line ending highlight  
🐛 Fix selecting none option for viewer and editor font

### 3.0.9

🐛 Fix crash in search view

### 3.0.8

⭐ Escape author and tags with '\' eg. \#tag  
⭐ Highlight double space endings in editor  
⭐ Option to add text to draft notes on long pressing editor button  
⭐ Share text to add to draft notes  
⭐ Support quotes in repository excluded_paths option  
⭐ Use max lines for note content in notes list instead of word limit  
🐛 Fix initial editor selection and scroll on pasting text  
🐛 Fix swipe refresh not working after initial refresh in notes list  

### 3.0.7

⭐ Include Font Files in Backup  
⭐ Allow user to select backup options  
⭐ Option to exclude files from repository (Repository config > 'excluded_files')  
🐛 Fix deleting PGP key

### 3.0.6

🐛 Fix crash due to encrypted prefs

### 3.0.5

🐛 Fix crash if no icon is set in settings

### 3.0.4

⭐ Add description variable for video notes  
⭐ Settings option to disable showing created note snack-bar  
🐛 Fix corner size in compact notes list  
🐛 Fix over-scrolling in headings list in right drawer

### 3.0.3

⭐ Option to back up and restore fonts  
🐛 Fix skipping first image while downloading images

### 3.0.2

📌 Increase minSDK to 25  
⭐ Add 5 and 10 mins for synchronization interval  
⭐ Add settings option to toggle note divider (Settings > Notes List)  
⭐ Add support for keywords yaml property of Zettlr for tags  
🐛 Fix Notes List widget not working

### 3.0.1

🐛 Fix Status Bar color on Android 16

### 3.0.0

⭐ Add Brazilian Portuguese Language  
⭐ Allow aliases in text shortcuts (separate by space)  
⭐ Feature to change Repository Icon  
⭐ Support org mode properties syntax for setting note id  
🐛 Overwriting note bug on double tap  
🐛 Fix skipping biometrics from launcher shortcuts (need to create new shortcuts)  
🐛 Fix Widgets not following filename preference  
🐛 Fix space in extended tags

### 2.9.9

⭐ Export and Import Draft notes  
⭐ Improve Log Screen  
⭐ Option to hide title and change text size in widget  
⭐ Show UID on long pressing note title in Info Dialog    
⭐ Show Undo on Checking Task in Task Note  
⭐ Support parsing org roam id `[[id:fedcba98-7654-3210-fedc-ba9876543210][Linked Note Title]]`  
⭐ UUID variable for templates and text snippets

### 2.9.8

⭐ Draft Notes (Access via widget, text share, right drawer and editor button)  
⭐ Password encrypted auto backups (Settings > Backup and Restore)  
⭐ Settings option to toggle single line for task note  
🐛 Fix saving note file with empty title  
🐛 Fix search losing focus in Editor and Viewer  
🐛 Fix random crash on text selection

### 2.9.7

⭐ New Encryption Method: In-App PGP Key Encryption  
⭐ Provide Intent to trigger Notes Scanner (eg. via tasker)  
⭐ Option to change Text Shortcuts (Settings > Editor and Viewer)  
⭐ Support `<details>` HTML Tag  
🐛 Fix Deleting More than 999 Files  
🐛 Fix Audio Recording limit of 3 minutes  
🐛 Fix Arrow Keys movement in Editor

### 2.9.6

⭐ Add all shared images into a single note  
⭐ New option to define Repository UID using regex  
⭐ Long press links in the editor to open them  
⭐ Share rendered HTML directly to the clipboard  
⭐ Display hex color values in the viewer  
⭐ Option to insert logs at the beginning of the log note  
⭐ New widgets for folder, recent notes, and tags  
🐛 Fix ED25519 key

### 2.9.5

⭐ Option to Backup and Restore Markdown Buttons  
⭐ Tabs in Right Drawer (Outline, Navigation, Backlinks, Tags)  
⭐ Long press to pin / unpin navigation history  
⭐ Replace `[TOC]` with table of contents anywhere in text  
⭐ Repository option to use first line of note as title  
🐛 Fix Get Commits Crash

### 2.9.4

⭐ Option to Backup and Restore Text Snippets  
⭐ Replace spaces in "Zettel Link format" with `%20`  
🐛 Fix Restoring Note on Screen Rotation  
🐛 Fix Fullscreen Editor Button

### 2.9.3

⭐ Option to Export All Templates and Themes  
⭐ Updated Icons (3872+)  
⭐ Open daily note if exists on storage  
⭐ Regex in search and replace dialog  
🐛 Fix Randomly Hiding Folder Icons  
🐛 Fix Status Bar Color

### 2.9.2

⭐ Swipe Right on Notes List to open Left Drawer  
⭐ Sequential Tag search in Notes List  
⭐ In `[]()` links, space will be replaced with `%20`  
🐛 Fix crash in Editor

### 2.9.1

⭐ Editor Button to Toggle Meta Keys Toolbar  
⭐ Filter Chips in Gallery  
🐛 Fix Attribute Search  
🐛 Fix Bigger Headings

### 2.9.0

⭐ YAML Property Search: Access it from Left Drawer > Add Attribute  
⭐ Improved quality when sharing as an image  
🐛 Fixed problems with empty tags and authors  
🐛 Fonts now update correctly in markdown styles  
🐛 Resolved issues with editing WebDAV details

### 2.8.9

⭐ Backup and Restore Saved searches  
⭐ Support `#@_-/` in search  
🐛 Fix disabling Editor Toolbar buttons  
🐛 Fix Note date in Notes List has zero seconds  
🐛 Fix Note Widget Title

### 2.8.8

⭐ Icon support for Saved Search  
⭐ PDF Image Link Preview `![](file.pdf)`  
⭐ Option to disable Update Announcement  
⭐ Select Default Template in Add Note Dialog  
⭐ Share Note as Image  
🐛 Fix Pasting text doesn't always update View Mode  
🐛 Fix Icon Color in Dark Themes

### 2.8.7

⭐ Option to change app wide date format (Settings > Theme > Misc)  
⭐ Option to toggle relative path for attachments (Settings > Editor and Viewer)  
⭐ Share Menu button in Markdown Viewer Fragment  
⭐ Update Emojis  
🐛 Fix Note List Padding and Margins  
🐛 Fix Delete and Select Lines Editor Buttons

### 2.8.6

⭐ 15 alternate App Icons (Misc > Switch App Icon)  
⭐ New Link format `[Title](../Filename.md)`  
⭐ Option to toggle relative path for attachments  
⭐ Tap to share files in Storage Manager (Misc > Storage Manager)  
🐛 Fix selecting multiple files from storage  
🐛 Fix URL regex

### 2.8.5

🐛 Fix persistent synchronization dialog  

### 2.8.4

⭐ Added 5 new attributes in markdown style  
⭐ Added Editor Button to toggle Blockquote on selected lines  
⭐ Option to disable double press to exit (Settings > Misc)  
⭐ Option to keep maximum number of backup files  
⭐ Option to rename note from Note Info dialog  
⭐ Option to set columns in editor toolbar folder  
⭐ Prefer existing daily note  
⭐ Remember last chosen folder while sharing to create note  
⭐ Widget for Task Note  
🐛 Fix search not working after opening Note via link  
🐛 Fix opening notes with HTML escaped links

### 2.8.3

⭐ 4 New Editor Buttons (Rotate Screen, Add Icon, Ordered List, Unordered List)  
⭐ Daily Note Shortcut  
⭐ Customizable Markdown Button Icons  
⭐ Updated Launcher Icon!  
🐞 Fixed Dropdown Spinners

### 2.8.2

⭐ 1600+ New Icons!  
⭐ New Tasker action: List Notes  
⭐ Option to list non-markdown files (Settings > Misc)  
⭐ Save Task Adapter state  
🐛 Remove Google Drive synchronization

### 2.8.1

🐛 Fix Space between Checked Tasks  
🐛 Fix Slow Image Loading

### 2.8.0

⭐ Update Translations  
🐛 Fix Spoiler Tag

### 2.7.9

⭐ Backup/Restore Keyboard Shortcuts  
⭐ New! Keyboard shortcut to open Text Snippets  
⭐ Settings option to disable Editor hot-words (eg. `@@`,`#?`,`::`)  
⭐ Show Recent Notes in Navigation Drawer  
🐛 Fix parsing images from HTML img tag

### 2.7.8

⭐ YAML Checker in Editor  
🐛 Fix Background Synchronization

### 2.7.7

⭐ Default template option for fleeting notes (Template > Set as default)  
⭐ Editor shortcut `::` for inserting Text Snippets  
⭐ Proportionate Heading size in Editor (Settings > Editor and Viewer > Large headings)  
🐛 Fix Markdown Links displayed differently in Editor and Viewer

### 2.7.6

⭐ Add 2 Editor Buttons (Toggle Focus Mode and Clean Sync Tags)  
⭐ Add Markdown Style Blockquote Font option  
⭐ Options for changing Note Auto-Save timeout (Settings > Editor and Viewer)  
⭐ Option to import SSH key in Keys Manager  
⭐ Support [Custom Checkboxes](note/editor/markdown/#custom-checkboxes)  
🐛 Accent color not shown in some places  
🐛 Fix Table of Contents scroll

### 2.7.5

⭐ KBD HTML Tag support  
🐛 Fix Templates above Keyboard  
🐛 Fix WebDAV sub-folder synchronization  
🐛 Fix MIUI text selection

### 2.7.4

⭐ Backup / Restore Editor Toolbar Buttons  
⭐ Option to Delete Note from Note Info Dialog  
⭐ Settings option for absolute note links (Settings > Editor and Viewer)  
🐛 Fix WebDAV synchronization

### 2.7.3

🐛 Fix Plugin Crash  
🐛 Fix Line Numbers in Editor

### 2.7.2

⭐ Auto save note (Settings > Editor and Viewer > Auto-Save when Idle)  
⭐ Create YAML attributes like tags and author (Left drawer > Add Attribute)  
⭐ Delete tasks on check (Settings > Note Formats)  
⭐ Focus mode while editing (Settings > Editor and Viewer > Focus Mode)  
⭐ Support `[[../file.md]]` relative links in notes  
⭐ Text selection options for bold, italics, underline and highlight in editor  
🐛 Fix crash when multiple instances

### 2.7.1

⭐ Background worker notifications option (Settings > Miscellaneous)  
⭐ Code syntax support for `bash`,`zsh` and `sh` languages  
⭐ Dark theme for code syntax highlight (Markdown style > Tick Dark Theme)  
⭐ Increase minimum android version (24)  
🐛 Fix restoring settings from backup file

### 2.7.0

🐛 Fix Git synchronization overwriting commits  
🐛 Fix auto backups not working (Please re-enable the auto-backup option in settings)

### 2.6.9

⭐ Compatibility with obsidian image syntax  
🐛 Fix crash in yaml parser

### 2.6.8

⭐ Indent multiple selected lines in editor  
⭐ "Repository Default Text" variable for template  
⭐ Restore editor lock / unlock state on start  
⭐ Option to change launcher shortcut label  
⭐ Setting option to disable automatic numbering in ordered lists  
⭐ Show characters in note info  
🐛 Fix rename error when extension is left out

### 2.6.7

⭐ Settings option to toggle inline LaTeX symbol (`$`)  
🐛 Fix parsing emoji and tag in code blocks  
🐛 Fix OpenKeyChain Integration

### 2.6.6

⭐ Added Bulgarian Translation  
⭐ LaTeX support is now available in shared PDFs  
🐛 Fix an issue with adding tags from fenced code blocks

### 2.6.5

⭐ New! Markdown folder links: `[folder](/folder/)`  
⭐ Allow commas in YAML tags  
⭐ Added support for pasting images from clipboard  
⭐ Support using a single `$` for inline LaTeX eg. `$a=b$`  
🐛 Fixed issue with tag search in notes list

### 2.6.4

⭐ Play audio files in in-built Audio Player  
🐛 Fix editor toolbar buttons

### 2.6.3

⭐ Add previous button for note search  
⭐ Option to change image link format in settings (`![[image.png]]`)  
🐛 Fix backlinks search  
🐛 Fix heading editor button icon

### 2.6.2

🐛 Fix crash while opening note

### 2.6.1

⭐ New! Charcoal background color  
⭐ New! HTML to Markdown converter for websites that require login  
⭐ New! Image editor for in-built gallery  
⭐ Settings option to change scrollbar size  
🐛 Fix editor scroll jumps  
🐛 Fix text to speech not working for large text

### 2.6.0

⭐ Export note as PDF directly instead of using print dialog  
⭐ Show ellipsize in note content  
🐛 Fix slow scrolling with line numbering  
🐛 Fix inline latex rendering as date time

### 2.5.9

⭐ Settings option to change UI Font (Default / Lato / Roboto)  
⭐ Share note via info dialog  
⭐ Pandoc export now supports relative image links  
🐛 Fix editor margins when line numbering is used

### 2.5.8

⭐ New option to change note margins (Settings > Editor and Viewer)  
⭐ New option in link dialog to insert youtube links unformatted  
⭐ Now Pandoc share works for encrypted files also  
🐛 Fix widget crash

### 2.5.7

⭐ GIF support!  
⭐ Markdown theme option for changing heading size   
⭐ Option to edit .gitignore for GIT synchronization  
⭐ Share note as DOCX, EPUB, ODT using Termux  

### 2.5.6

🐛 Fix SSH synchronization  

### 2.5.5

⭐ Launch web urls in custom tabs  
🐛 Fix SSH synchronization  

### 2.5.4

⭐ New! Settings options for synchronization merge preference and conflict resolution  
⭐ New! Settings option for switching between old and new launcher icon  
⭐ Allow replacing text in editor with empty string  
🐛 Fix stuck images in image viewer  
🐛 Fix restoring previous repository on app restart

### 2.5.3

⭐ New! Settings option to toggle editor line numbering  
⭐ Improve note multi selection  
⭐ Plugins Api Reworked (You will need to have latest plugins)  
🐛 Fix location image  

### 2.5.2

⭐ New! Long press home button to change repositories quickly  
⭐ New! Repositories will be shown in left drawer  
⭐ Option to disable code syntax highlighting (Settings > Editor and Viewer)  
⭐ Option to change content size and content length in notes list (Settings > Notes List)  
⭐ Option to toggle left drawer items (Settings > Notes List)  

### 2.5.1

⭐ Markdown code syntax highlight  
⭐ Settings option to show note content  
🐛 Not refreshing notes on directory rename  
🐛 URL encoding issue while sharing webpages  

### 2.5.0

⭐ Show all note images in inbuilt image viewer  
⭐ Option to share note file directly via telegram or mail  
🐛 Fix opening markdown files from file manager  
🐛 Fix crash while opening invalid links  

### 2.4.9

⭐ Inbuilt image viewer  
⭐ Allow user to change default attachment prefixes (Settings > Editor and Viewer)  
⭐ New Tasker plugin action to get note content  
🐛 Fix non specific backlinks  

### 2.4.8

⭐ Allow user to enable / disable plugins  
⭐ Load unsigned plugins also  
⭐ Option to download from 2,594 CSL styles in bibtex manager  
⭐ Search and Replace button in editor  
🐛 Fix repeating headline in viewer  

### 2.4.7

⭐ Allow @[] in filenames  
🐛 Fix crash on android 6  

### 2.4.6

⭐ 7 new markdown styles!  
⭐ Show associated notes option for media files  
🐛 Fix backlinks search causing slow loading  
🐛 Fix google drive client for testers  
🐛 Fix heading formatting in note title  
🐛 Make heading links confirm to specifications  

### 2.4.5

⭐ Press on markdown styles to show it  
🐛 Fix changing filename extension on note save  
🐛 Fix gallery markdown links  
🐛 Fix disabling undo redo editor buttons  

### 2.4.4

⭐ 2 new launcher shortcuts (Synchronize in download or upload only mode)  
⭐ Allow user to set editor button groups in between buttons  
⭐ Disable undo redo buttons if nothing to change  
⭐ Increase scrollbar thumb width  
⭐ New editor button (download online images to local storage)  
🐛 Fix showing incorrect markdown style

### 2.4.3

WARN! Editor buttons will be reset with this update. Please setup them again.  

⭐ 3 new editor buttons (Go to line, Scroll to top, Scroll to bottom)  
⭐ Allow user to change icon for all editor buttons (except plugins)  
🐛 Fix scroll bug  

### 2.4.2

⭐ Settings option for initial cursor position in editor  
⭐ Show link url on long press  
⭐ Support `$id$ $title$ $filename$` variables for attachment suffix  
⭐ Rename Editor order buttons to Editor toolbar  
🐛 Fix crash on search in editor  
🐛 Fix overwriting encrypted note extension on save  

### 2.4.1

⭐ Show confirmation dialog when deleting fonts  
⭐ Settings option to change initial editor cursor position (`Settings > Editor and Viewer`)
🐛 Fix cursor jump on loading note  

### 2.4.0

⭐ Icons! for editor toolbar groups (1000+)  
⭐ Allow user to create style buttons in editor toolbar  
⭐ Swipe to delete editor buttons in button order screen  
⭐ Settings option for Table of contents first heading level  
⭐ New YAML variables related to note file `${id}$ ${title}$ ${filename}$ ${mdate}$ ${accessed}$ ${wordcount}$`  
🐛 Fix bottom sheets collapsing in landscape mode  

### 2.3.9

⭐ User defined groups for Editor buttons (Editor buttons order > New group)  
⭐ Indent Table of Contents  
⭐ Settings options for viewer and editor line wrap (Settings > Editor and Viewer)  
⭐ Trigger search on pressing enter only  
🐛 Fix Google Drive synchronization  
🐛 Fix punctuations in italics regex  
🐛 Fix selection clearing on scroll in viewer  

### 2.3.8

⭐ New! Editor button to toggle keyboard  
⭐ Launcher shortcuts for most accessed notes  
⭐ Swipe button to rename task (Task Note)  
⭐ Support arrays in [YAML variable](./note/yaml-frontmatter.md)  
⭐ Minimum android version is now 6 (from 5.1)  
🐛 Fix crash while restoring large note  

### 2.3.7

⭐ Support multiple sources in YAML front-matter  
⭐ Change YAML variables format to (`${property}$`)  
⭐ Separate Copy / Move notes from Share section  

### 2.3.6

🐛 Fix search launcher shortcut  

### 2.3.5

⭐ New! Fleeting note launcher shortcut with specific template  
⭐ Calendar highlight color is set according to number of notes  
⭐ Settings option to parse hidden media folders  
⭐ Settings option to change LaTeX text size (Editor and Viewer)  

### 2.3.4

⭐ HTML center tag to align images  
⭐ Click code blocks to code text to clipboard  
⭐ Reimplement Table of Contents heading levels  
⭐ Settings option for [Web clipper](./web-clipper.md) (Note Formats)  
🐛 Fix Latex Omega sign  
🐛 Fix large tooltip size in toolbar  

### 2.3.3

⭐ Trigger Git synchronization on saving file  
⭐ Improve! Table of contents  
⭐ Set image size using HTML width for img tag  
🐛 Fix not rendering latex matrix  

### 2.3.2

⭐ New! [Todo.txt plugin](https://play.google.com/store/apps/details?id=org.eu.thedoc.zettelnotes.buttons.todotxt)  
🐛 Fix note date not updating  
🐛 Fix task adapter for RTL languages  

### 2.3.1

⭐ Settings option to disable mounting internal repositories (Settings > Security)  
⭐ Improve [HTML to markdown conversion](./web-clipper.md)  
🐛 Fix webdav not syncing files inside folder  

### 2.3.0

⭐ Manual synchronization button in left drawer  
⭐ [Mount](./repository/index.md/#additional-properties) internal repositories using documents provider (open in native Files app)  
🐛 Fix saved searches counter  

### 2.2.9 

⭐ New! [Storage Manager](./storage-manager.md) (Android Settings > Zettel Notes > Storage and Cache > Manage Space)  
🐛 Fix webdav synchronization  
🐛 Fix links not working after rotation  

### 2.2.8

⭐ New! Toolbar Color setting  
⭐ Dividers in compact notes list  
⭐ Support `#` in file names  
🐛 Fix launching from recents screen  

### 2.2.7

⭐ New [Log note](note/note-types.md#log-note)  
⭐ New Launcher shortcut : Search shortcut (Directly open app with search focused)  
⭐ Inline Heading links (`[Heading](#heading)`)  
⭐ Open first searched item on pressing enter  
⭐ Long press to delete font file in font selection dialog  
🐛 Fix Dropbox synchronization  
🐛 Fix saving encrypted file  

### 2.2.6

⭐ Trigger synchronization on note save (Settings > Synchronization > Trigger sync on saving note)  
⭐ Settings option for note list corner, padding and text size (Settings > Notes List > Display)  
🐛 Fix audio note attachments  
🐛 Fix salt detection method  

### 2.2.5

⭐ Fleeting Note launcher shortcut (Widgets > Create launcher shortcut)  
⭐ Folders and repository launcher shortcuts  
⭐ New drawing note quick tile  

### 2.2.4

⭐ New initial editor screen  
⭐ Settings option for add note button (Notes List > Customize Add Note Button)  
🐛 Fix flickering notes list  
🐛 Fix delete editor button  

### 2.2.3

🐛 Bug fixes  

### 2.2.2

⭐ Crash reporting library  
⭐ Dutch language  
⭐ New End to end encryption (Enable in Repository > Encryption > E2E)  
🐛 Fix slow launch  
🐛 Fix widget update  

### 2.2.1

⭐ Use strong hash (argon2) for password encryption (existing users using password encryption should upgrade in repository settings)  
⭐ Rounded corners for toast messages  
🐛 Fix launcher shortcuts for encrypted files  

### 2.2.0

⭐ Emoji editor button  
⭐ Note Layouts (Compact, Normal, Grid)  
⭐ Hide / Show completed tasks button in Task Note  
⭐ Support `code`,`pre`,`strike` and `spoiler` HTML tags  
⭐ Settings option to strike completed tasks (`Settings > Note Formats > Strike completed tasks`)  
⭐ Settings option for attachment (eg. drawing) suffix (`Settings > Editor and Viewer > Attachment Suffix`)  
⭐ Settings option disable Soft break adding new line in viewer (`Settings > Editor and Viewer > Soft break adds new line`)  
⭐ 4 new markdown style settings (Code Font, Heading Font, Editor and Viewer Font)  
🐛 Fix password encryption  

### 2.1.9

⭐ Integration of Task Note with Alarm Plugin  
🐛 Fix cursor position in editor  
🐛 Fix WebDav connection timeouts  

### 2.1.8

🐛 Fix slow image loading  
🐛 Fix plugin not being detected  

### 2.1.7

⭐ New Alarm Plugin!  
⭐ Editor highlighter for comments  
⭐ Undo and Redo while drawing  
🐛 Webdav Synchronization  
🐛 Fix launcher shortcuts  

### 2.1.6

⭐ 4 new languages (Catalan, French, Tagalog, Vietnamese)  
⭐ New UI for Note History (Patch) dialog  
⭐ Repository option to import notes from StyleNote HTML  
⭐ Support `&!` in filename  
⭐ Editor settings option to disable editor formatting and note cursor restore  
⭐ New Cut text editor button  
🐛 Fix deep links  
🐛 Fix search highlight clashing with note highlight ==highlight==  

### 2.1.5

⭐ Note Widget  
⭐ Button to close pinned notification  
⭐ 5 new markdown theme options (Highlight Text Foreground and others)  
⭐ Support obsidian comments (`%% comment %%`)  
⭐ Click on color picker to enter hex color  
⭐ Website link as zettel link (Deep links) eg. `https://thedoc.eu.org/../repository/note.md`  

### 2.1.4

⭐ Added multi-selection (Long press notes to activate)  
⭐ New CheckUncheck All tasks editor button  
⭐ New YAML id(uid) property  
⭐ New Zettel link format (znotes://repository/?id=123456)  
⭐ Use default remote origin branch for git synchronization (if not set by user)  
⭐ Show all branches in VCS Screen (-> Renamed to List Commits)  
⭐ Use system and user imported CA in git synchronization (includes self-signed CAs)  
⭐ Save cursor position in editor  
⭐ Save filters with saved searches  
🐛 Git synchronization merging branches  
🐛 Fix crash while opening external files  

### 2.1.3

🚀 BibTex parser now supports JSON files
✨ 7 new editor buttons added (Lock editing, Move lines, Next/Prev line, Toggle checkbox, Delete line)
🐛 Bug fixes for slow search, invalid note links for obsidian:// and evernote://, task note, and link clashes with identical filenames  

### 2.1.2

⭐ Long press to copy spoiler text  
🐛 Fix note parser crash if yaml tag empty  

### 2.1.1

⭐ Repository option to select attachment folder in note folder  
⭐ Add Text Color in Markdown Theme  
⭐ Support `,~` in file names  
🐛 Note sorting reset after changing language  

### 2.1.0

⭐ Use shortest link path for attachments  
🐛 Fix Undo / Redo reset on rotation  
🐛 Fix task note not showing tasks when launched from launcher shortcut  
🐛 Git synchronization  

### 2.0.9

⭐ Support () in file name  
🐛 Fix Task note not working from launcher shortcut  
🐛 Use shortest link path for attachments  

### 2.0.8

⭐ Support RTL layout  
⭐ Support Space and dots in repository title  
🐛 Fix Note title being changed to safe filename while adding note  
🐛 Fix language change not working on lower android devices (Api 21-25)  
🐛 Fix note info dialog not working on lower android devices (Api 21-23)  

### 2.0.7

⭐ Repository option to select attachment folder  
🐛 Fix showing images from subfolder (subfolder/image.png) or main folder (/image.png)  
🐛 Fix multi lingual file names  

### 2.0.6

⭐ Show HEX color in color picker  
⭐ New Terminal theme  
🐛 Fix creating duplicate files while sharing to add note  
🐛 Fix subfolder reset on changing order  

### 2.0.5

⭐ Arabic translation  
⭐ Use `@{citekey}` instead of `{cite:id}` in citations  
🐛 Bibliography duplication  
🐛 Searching in subfolder when changing order  

### 2.0.4

🐛 Fix note encryption and share as pdf  

### 2.0.3

🐛 Fix sharing incomplete pdf and html files  
🐛 Fix Note list tags view  
🐛 Fix SSL error for share to add note  
🐛 Fix errors in webdav authentication  

### 2.0.2

⭐ Recycle bin restore to original location (like Windows and Linux)  
🐛 Fix calendar dates  
🐛 Fix table of contents  

### 2.0.1

🐛 Fix search  

### 2.0.0

⭐ Support large text files  
🐛 Fix scanning notes only when user is online  
🐛 Fix biometrics while appending note  
🐛 Fix recycle bin crash  
🐛 Fix error while generating bibliography  

### 1.0.98

⭐ Ask for decryption only on opening encrypted note (not on repository start)  
⭐ User can select subfolder when adding new note from share  

### 1.0.97

⭐ Tasker Plugin to add note  
⭐ Settings option to change Git commit message  
⭐ Request Post Notifications permission (Android 14)  
🐛 Fix Location Image  
🐛 Fix Bottom sheet hiding last item in recycler view  
🐛 Fix Font reset if none selected  

### 1.0.96

🐛 Fix synchronization  
🐛 Fix Git lock file issue  
🐛 Don't restart application when clicking on launcher icon  

### 1.0.95

⭐ Swipe buttons for Audio Note and Task Note  
⭐ Add YAML property `bookmark` ("bookmark: true" will bookmark the note)  
⭐ Update note after sharing text or adding from launcher shortcut  
⭐ Support Subscript (^word^) and Superscript (~word~) in markdown  
⭐ Settings option to restrict search to subfolder  
⭐ Share to Pin Note as notification  
🐛 BibTex parser  
🐛 Google drive synchronization  

Git synchronization
⭐ Support for lower android versions  
⭐ User can select git branch  
🐛 Fix author name in commits  

### 1.0.93

⭐ Swipe buttons for Audio Note and Task Note  
⭐ Add YAML property `bookmark` ("bookmark: true" will bookmark the note)  
⭐ Update note after sharing text or adding from launcher shortcut  
⭐ Support Subscript (^word^) and Superscript (~word~) in markdown  
⭐ Settings option to restrict search to subfolder  
⭐ Share to Pin Note as notification  
🐛 BibTex parser  

#### Git synchronization

⭐ Support for lower android versions  
⭐ User can select git branch  
🐛 Fix author name in commits  

### 1.0.90

⭐ Keys Manager (SSH)  
⭐ Follow System Theme Option  
⭐ Insert Link From Gallery in Editor  
🐛 Task and Spoiler click in View mode  

### 1.0.89

⭐ New Theme Options  
⭐ User can modify print css  
⭐ Support `[[Link|Label]]` wiki links  
⭐ Option to remove backup older than days  
⭐ Fade Task on Click  
⭐ Rename and Delete Folders  
⭐ Separate theme colors for Bold and Italics  
🐛 Email intent  

### 1.0.88

🐛 Crash in Note Move / Copy Dialog  

### 1.0.87

🐛 Not showing notes in some devices (HUAWEI)  
⭐ Changelog in About section  

### 1.0.86

⭐ Keywords as chips in BibTex Manager  
⭐ URL and File buttons in BibTex Manager  
⭐ Option to show markdown theme in theme section  

### 1.0.85

⭐ Clickable links in Tasks and Tables  
⭐ Contribute Translators in About Section (Thank you 🥳)  
⭐ Folder navigation toolbar / Breadcrumbs navigation  
⭐ New Editor Button : FullScreen  
⭐ Update SQLite parser to search fuzzy (Its awesome. Just try it.)  
⭐ Read time in Note Info Dialog  
⭐ Settings option to show filename in notes list  
⭐ Sort via filename  

### 1.0.84

⭐ Translation in 13 languages (in progress)  
⭐ Custom scheme for notes (`znotes://repository/note.md`). `Long press Note > Share > Share as Zettel Link`  
⭐ Long press media file / bibtex file to create launcher shortcut  
🐛 Fix Crash due to Service  
Change default repository text to title only

### 1.0.82

⭐ Translation in 13 languages (still a wip)  
⭐ Long press media file to add launcher shortcut  
Change default repository text to title only

### 1.0.81

⭐ Fix backlinks  
⭐ Support asterisk for task note  
⭐ Double tap to edit note  
⭐ Use custom view for fonts select screen  

### 1.0.80

⭐ Auto Backup (disable battery optimization for exact time)  
⭐ Youtube Note (Share youtube video)  
⭐ Bookmark Note (Share and select bookmark note)  
⭐ Support bibtex files (per repo)  
⭐ Icons for each note type (Settings > Notes List > Modify Info Shown > Icons)  
⭐ Allow changing repository name  
⭐ Support url as alias for source in yaml  
⭐ Show supported variables in template dialog  
⭐ Settings option to disable zoom in view mode  
⭐ Record audio in background also  

### 1.0.79

⭐ Backup / Restore app data  
⭐ Hide repositories you rarely use  
⭐ Add Preferences for Audio Recorder  

### 1.0.78

⭐ Add Undo Redo buttons in text editor  
⭐ Add support for `text,mkd,mdwn,mdown,mdtxt,mdtext,markdown` file extensions  
⭐ Create note from note search dialog if note doesn't exist  

### 1.0.76

🐛 Crashes and ANRs  

### 1.0.75

🐛 Fix not opening notes when password set on openpgp keys  

### 1.0.70

⭐ Full Text Search ("tag OR tag1", "tag -tag1", "tag tag1" "tag*")  
⭐ New Saved Searches based on FTS search (Existing users will have to reset saved searches)  
⭐ Support disabling buttons in editor bar  
⭐ Search in View Mode  
⭐ Keyboard shortcuts for Headings (Existing users will have to click reset button in Shortcuts screen)  
⭐ Add Source URL in yaml while adding markdown note from webpage  
⭐ Prefs option to disable foreground sync  
🐛 Latex Support  
🐛 Restoring files in Recycle bin  
🐛 Showing partial notes in Note Search Dialog  

### 1.0.69

⭐ More Dynamic templates (define variables in templates as $variable$ and set value in add note dialog)  
⭐ YAML header variables (add yaml header and use $header$ in text to replace its value in view mode)  
⭐ Bottom Sheet for Media Files (Long Press to open)  
⭐ Rename Media File  
⭐ Open Media File in System Folder  
⭐ Support opening xml, json, yml, yaml extension from your file manager  
🐛 + being interpreted as tag  

### 1.0.67

⭐ `Text To Speech` option on long press on text anywhere  
⭐ Support Nested tags `#tag/subtag` and `#tag with space#`  
⭐ Download option in Link Dialog  
🐛 Not parsing yaml when \r\n line endings  
🐛 Git Sync failing when more than one branch  
🐛 Append in encrypted note  
🐛 Notification channels for sync and TTS notifications  

### 1.0.66

⭐ New Editor Buttons > Select Paragraph, Cut / Copy selection  
⭐ Long Press Calendar to Add Note (using default date format for repository)  
⭐ Markdown Link option in Settings > Note Edit / View > Link Style  
🐛 Plugins not added in Quick Note  

### 1.0.65

⭐ Full Dropbox access instead of App Folder (You will have to setup dropbox sync again)  
⭐ Show Note Count in Saved Searches in Navigation menu  
⭐ Custom Sort order for Editor Buttons (Settings > Note Preference > Custom Button Order )  
⭐ Pinch Zoom in Markdown Viewer  
⭐ Share note to add launcher shortcut (Note Long Press > Share > Create Launcher Shortcut)  
⭐ New Custom Button > TextSettings  

### 1.0.64

⭐ GIT support (Android version more than Oreo / 8)  
⭐ Calendar View  
⭐ Paste clipboard button  
🐛 Fix user offline due to 1.1.1.1 being blocked by isp  
🐛 Case insensitive support for image extension  

### 1.0.62

⭐ Support sharing and moving files in folders  
⭐ Show map image for location tag: `![map](latlong:%lat%,%long%)`  
⭐ Custom font (Settings > Display > Font > Custom)  
⭐ Attachment button in custom buttons bar (Supports camera image, drawing (doodle), audio record)  

### 1.0.61

⭐ Drawing Notes (Add Note Button > Drawing Note)  
⭐ Heading button inserts heading at start of line  
⭐ Show installed plugins in Navigation Drawer  
🐛 Task Toggle  

### 1.0.60

⭐ Drag and Drop support for Audio Note and Task Note  
⭐ Settings option to disable saving encrypted note content for search (Settings > Security)  
🐛 Remove ## shortcut for tag search dialog (#?, ++, +? are supported)  
🐛 Fix SFTP sync  

### 1.0.55

⭐ SFTP sync  
⭐ Recycler Bin with auto clean interval  
⭐ Subfolder support  
⭐ Audio Notes  
⭐ Open any file type with markdown link `[desc](file.ext)`  
⭐ New Plugin System / Location Button Plugin (separate app)  

### 1.0.54

⭐ Subfolder sync  
⭐ Auto Save note  
⭐ Open file links with respective android apps (`pdf,docx,doc,xlxs,xls,pptx,ppt,odt,ods,odp,odg,mp3,mp4,apk`)  
⭐ Encryption for patch / note history  
⭐ Sort repositories  
⭐ Option to disable patch (Settings > Note Preference)  
⭐ Option to disable spellcheck (Settings > Note Preference)  
⭐ Option to load last note on opening repo (Settings > Load last opened note)  
⭐ Option to load custom repo on app start (Settings > Load Custom Repo on Start)
