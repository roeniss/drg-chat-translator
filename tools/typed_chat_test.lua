-- Typing in the real chat box, as client and as host (the bridge must run with --fake --defaults).
--   lua5.4 tools/typed_chat_test.lua <IPC folder> [client|host]
local dir, role = arg[1], arg[2] or "client"
local here = arg[0]:match("^(.*)[/\\]") or "."
package.path = here .. "/?.lua;" .. here .. "/../mod/DRGTranslate/Scripts/?.lua;" .. package.path
local mock = require("mock_ue4ss")
mock.install()
mock.make_world({ player_name = "Kiyo", is_host = role == "host", players = 4 })
local config = require("config")
config.ipc.dir = dir
config.host_relay.as_client = true
config.translation_prefix = "[AutoTranslate] "
dofile(here .. "/../mod/DRGTranslate/Scripts/main.lua")

local failures = 0
local function check(ok, label, detail)
    print((ok and "  ok   " or "  FAIL ") .. label .. (detail and ("  -> " .. tostring(detail)) or ""))
    if not ok then failures = failures + 1 end
end
local function pump(n) for _ = 1, n do mock.tick(); mock.sleep(0.05) end end
local function hook(path) local h = mock.hooks[path]; return h and h.pre end

--- What the game does when Enter is pressed. A client only sends the RPC to the host.
local function type_in_chat(text)
    local sender_type = hook("/Script/FSD.FSDPlayerState:GetChatSenderType")
    if sender_type then sender_type(mock.Param({})) end
    if role == "host" then
        hook("/Script/FSD.FSDPlayerController:Server_NewMessage")(mock.Param(mock.pc))
    end
    mock.receive("Kiyo", text)
end

for _ = 1, 100 do if require("ipc").connected then break end; pump(1) end
for i, text in ipairs({ "回復お願いします", "弾がない", "左から来てる" }) do
    local before = #mock.sent
    type_in_chat(text)
    pump(i == 1 and 70 or 25)
    check(#mock.sent == before + 1, role .. ": typed line " .. i .. " is translated once",
          #mock.sent - before)
end
local before = #mock.sent
mock.receive("Kiyo", "ナイトラある？")
pump(25)
check(#mock.sent == before, role .. ": a line from someone with the same name is not sent as mine")
before = #mock.sent
mock.receive("Karl", "need ammo over here")
pump(25)
local as_karl = 0
for i = before + 1, #mock.sent do if mock.sent[i].sender == "Karl" then as_karl = as_karl + 1 end end
check(as_karl == 0, role .. ": Karl's line is never sent under Karl's name")
check(#mock.sent == before + 1, role .. ": Karl's line is relayed to everyone once", #mock.sent - before)
local relay = mock.sent[#mock.sent].text
check(relay:find("[AutoTranslate] Karl: ", 1, true) == 1, role .. ": the relay line has the mark and the name", relay)
local shown = 0
for _, d in ipairs(mock.displayed) do
    if tostring(type(d) == "table" and d.text or d):find("need ammo", 1, true) then shown = shown + 1 end
end
check(shown == 0, role .. ": no second private copy", shown)
for _, m in ipairs(mock.sent) do
    check(m.text:find("[AutoTranslate] ", 1, true) == 1, role .. ": marked", m.text)
end

before = #mock.sent
mock.receive("Kiyo", relay)
mock.receive("Molly", "[AutoTranslate] Karl: necesito municion")
pump(25)
check(#mock.sent == before, role .. ": marked lines are not translated again")

local f9
for _, k in pairs(mock.keys or mock.keybinds or {}) do f9 = type(k) == "table" and k.callback or k end
check(type(f9) == "function", role .. ": F9 is registered")
if f9 then
    f9()
    before = #mock.sent
    mock.receive("Karl", "where is the molly")
    type_in_chat("助けてください")
    pump(25)
    check(#mock.sent == before, role .. ": F9 OFF stops everything", #mock.sent - before)
    f9()
    mock.receive("Karl", "come back to the ship")
    type_in_chat("今行きます")
    pump(40)
    check(#mock.sent == before + 2, role .. ": F9 ON starts everything again", #mock.sent - before)
end
-- The polling loop runs on its own thread in the game: a line typed while it writes
-- to the bridge must not get lost, and it must not touch the list of typed lines
local real_open, typed = io.open, false
io.open = function(path, mode)
    if mode == "ab" and not typed then
        typed = true
        type_in_chat("二つ目の発言")
    end
    return real_open(path, mode)
end
before = #mock.sent
type_in_chat("一つ目の発言")
pump(40)
io.open = real_open
check(#mock.sent == before + 2, role .. ": a line typed during a write is not lost", #mock.sent - before)

local on_loop_thread, later, touched = false, {}, 0
local real_remove, real_execute = table.remove, ExecuteInGameThread
ExecuteInGameThread = function(fn) if on_loop_thread then later[#later + 1] = fn else fn() end end
table.remove = function(t, i)
    if on_loop_thread and type(t[1]) == "number" then touched = touched + 1 end
    return real_remove(t, i)
end
local cue = hook("/Script/FSD.FSDPlayerState:GetChatSenderType")
if cue then cue(mock.Param({})) end
for _ = 1, 70 do
    on_loop_thread = true
    for _, l in ipairs(mock.loops) do l.fn() end
    on_loop_thread = false
    local due = later
    later = {}
    for _, fn in ipairs(due) do fn() end
end
table.remove, ExecuteInGameThread = real_remove, real_execute
check(cue ~= nil and touched == 0, role .. ": the loop leaves the typed lines alone", touched)
print("typed_chat_test " .. role .. ": " .. failures .. " failure(s)")
if failures > 0 then error("failed") end
