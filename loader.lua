-- Banana Cat Hub - keyless GitHub loader
-- Upload main.lua, vm.bin and this loader.lua to the same GitHub folder,
-- then replace BASE with your raw GitHub URL.
local BASE = "https://raw.githubusercontent.com/dung5409p/by-pass-banana/main/"

-- Optional: only set this if the menu itself asks for a key.
-- getgenv().Key = "PUT_YOUR_KEY_HERE"

repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer

local source = game:HttpGet(BASE .. "main.lua")
local packed = game:HttpGet(BASE .. "vm.bin")

local inner = loadstring(source, "BananaCatHub")
if not inner then
    error("[BananaCatHub] loadstring(main.lua) failed")
end

local menu = inner(buffer.fromstring(packed))
if type(menu) ~= "function" then
    error("[BananaCatHub] inner VM did not return a function")
end

return menu()
