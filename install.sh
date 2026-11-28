#!/bin/zsh
# Installs the script, the Services menu item and, if Hammerspoon is installed, the ⌃⌥⌘C hotkey.
set -euo pipefail
cd "${0:A:h}"

SERVICE="New Claude Code Session from Selection.workflow"

[[ -d /Applications/Claude.app ]] || print -u2 "warning: Claude desktop app not found in /Applications; the session opens through its claude:// links."

mkdir -p ~/.local/bin ~/Library/Services
install -m 755 bin/claude-from-selection ~/.local/bin/claude-from-selection
rm -rf ~/Library/Services/$SERVICE
cp -R services/$SERVICE ~/Library/Services/
/System/Library/CoreServices/pbs -update
print "Installed the Services item: right-click selected text → Services → New Claude Code Session from Selection"

if [[ -d /Applications/Hammerspoon.app ]]; then
  mkdir -p ~/.hammerspoon
  cp hammerspoon/claude_from_selection.lua ~/.hammerspoon/
  grep -qs 'require("claude_from_selection")' ~/.hammerspoon/init.lua \
    || print 'require("claude_from_selection")' >> ~/.hammerspoon/init.lua
  print "Installed the ⌃⌥⌘C hotkey: reload your Hammerspoon config to enable it."
else
  print "Hammerspoon not found; skipped the ⌃⌥⌘C hotkey (brew install --cask hammerspoon, then re-run)."
fi
