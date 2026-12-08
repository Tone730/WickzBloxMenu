-- WickzLeakz Loader v2 — executor-safe
local url = "https://raw.githubusercontent.com/Tone730/WickzBloxMenu/main/wickz_menu_2.0.lua"

local ls = loadstring or load
if not ls then
    warn("[WICKZ] loadstring not available on this executor")
    return
end

local ok, src = pcall(function()
    return game:HttpGet(url, true)
end)

if not ok or not src or src == "" then
    warn("[WICKZ] Failed to fetch script: " .. tostring(src))
    return
end

local fn, err = ls(src)
if not fn then
    warn("[WICKZ] Compile error: " .. tostring(err))
    return
end

local ok2, err2 = pcall(fn)
if not ok2 then
    warn("[WICKZ] Runtime error: " .. tostring(err2))
end
