-- ⌃⌥⌘C: copy the selection in any app and open a new Claude Code session with it prefilled.
-- The work is done by ~/.local/bin/claude-from-selection (shared with the Services menu item).
-- Load from ~/.hammerspoon/init.lua with: require("claude_from_selection")
local MODS, KEY = {"ctrl", "alt", "cmd"}, "c"
local SCRIPT = os.getenv("HOME") .. "/.local/bin/claude-from-selection"

-- Module-level so the timer and task aren't garbage-collected mid-flight.
local poll, task

hs.hotkey.bind(MODS, KEY, function()
  local saved = hs.pasteboard.readAllData()
  local before = hs.pasteboard.changeCount()
  hs.eventtap.keyStroke({"cmd"}, "c", 20000)

  local tries = 0
  if poll then poll:stop() end
  poll = hs.timer.doEvery(0.05, function()
    tries = tries + 1
    local copied = hs.pasteboard.changeCount() ~= before
    if not copied and tries < 10 then return end
    poll:stop()

    local text = copied and hs.pasteboard.readString() or nil
    if copied then
      if saved and next(saved) then hs.pasteboard.writeAllData(saved) else hs.pasteboard.clearContents() end
    end
    if not text or not text:match("%S") then
      hs.alert.show("No text selected")
      return
    end
    task = hs.task.new(SCRIPT, nil, {text})
    task:start()
  end)
end)
