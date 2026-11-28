# Quick Select Claude Code

Select text anywhere on your Mac and open a new **Claude Code** session with it in the prompt box. Useful for a stack trace in a browser, an error in Slack, or a snippet in a doc.

```
select text → right-click → Services → New Claude Code Session from Selection
           or ⌃⌥⌘C
         → pick a folder (recent ones first, last one preselected)
         → Claude app opens a Code session in that folder, text prefilled
```

The text is **prefilled, not sent**. You add your question and press Enter.

## Requirements

- macOS
- [Claude desktop app](https://claude.ai/download), signed in with Claude Code available
- Optional: [Hammerspoon](https://www.hammerspoon.org), for the global hotkey

## Install

```sh
git clone https://github.com/amitgiri0001/quick-select-claude-code.git
cd quick-select-claude-code
./install.sh
```

This installs:

| File | Purpose |
|---|---|
| `~/.local/bin/claude-from-selection` | The script that does the work |
| `~/Library/Services/New Claude Code Session from Selection.workflow` | Right-click → Services menu item |
| `~/.hammerspoon/claude_from_selection.lua` | ⌃⌥⌘C hotkey. Installed only if Hammerspoon is present; adds a `require` line to your `init.lua` |

## Use

**Services menu.** Select text, right-click, then choose **Services → New Claude Code Session from Selection**. To give it a shortcut, go to System Settings → Keyboard → Keyboard Shortcuts → Services → Text.

**Hotkey (any app, including Slack and VS Code).** Select text and press **⌃⌥⌘C**. Hammerspoon needs Accessibility permission (System Settings → Privacy & Security → Accessibility). Your clipboard is restored afterwards. To change the key, edit `MODS`/`KEY` at the top of `~/.hammerspoon/claude_from_selection.lua`.

**Folder picker.** You choose a folder each time:

- The list shows your recent folders, newest first, with the last one preselected. Press Enter to reuse it.
- **Browse…** opens the standard folder chooser.
- **Cancel** opens nothing.
- History is kept in `~/.config/claude-from-selection/recent-folders`, up to 10 folders.

**Test without opening anything.** This shows the picker, then prints the folder and prompt:

```sh
claude-from-selection --dry-run "some text"
```

## How it works

The script wraps the text in a code block and opens the Claude app's deep link:

```
claude://code/new?folder=<folder>&q=<text>&source=services
```

## Limits

- **This link is undocumented.** It's the one the Claude app's own "New Claude Code Session Here" Finder action uses, so a Claude app update could change it.
- **Long text is cut.** The app silently cuts `q` at 14,336 characters. The script caps the prompt at 14,000 and ends it with `…[truncated]`, so you can see when text was dropped.
- **First use of a folder asks for trust.** The Claude app shows a trust prompt the first time you open each folder.
- **The Services menu doesn't work everywhere.** Most Electron apps (Slack, VS Code) don't send selected text to Services. Use the hotkey there.
- **The hotkey may miss the selection.** If it shows "No text selected" even with Accessibility granted, the ⌃⌥⌘ keys may still be held when it sends ⌘C. Try a different hotkey.

## Uninstall

```sh
rm ~/.local/bin/claude-from-selection
rm -r ~/Library/Services/"New Claude Code Session from Selection.workflow"
rm ~/.hammerspoon/claude_from_selection.lua   # then remove the require line from ~/.hammerspoon/init.lua
rm -r ~/.config/claude-from-selection
```

## License

MIT
