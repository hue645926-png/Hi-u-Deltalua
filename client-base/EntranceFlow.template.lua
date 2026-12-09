-- NVHMOD: lớp bọc khởi động. Logic game nhúng được giữ nguyên từng byte.
-- Bản text đọc reference/*.hex. Công cụ build nhúng hai khối vào bản test.
-- BEGIN REFERENCE READER
local sourcePath = debug and debug.getinfo and debug.getinfo(1, "S").source or ""
local referenceRoot = sourcePath:match("^@(.*/)") or "./"
local function readEmbeddedBytes(name)
    local file = assert(io.open(referenceRoot .. "reference/" .. name .. ".hex", "rb"))
    local hex = file:read("*a")
    file:close()
    return (hex:gsub("%s", ""):gsub("%x%x", function(pair)
        return string.char(tonumber(pair, 16))
    end))
end
-- END REFERENCE READER
local GAME_BYTES = readEmbeddedBytes("game")
local PAYLOAD_BYTES = readEmbeddedBytes("payload0")
local INLINE_BOOTSTRAP = false -- BUILD_INLINE_BOOTSTRAP

local function readFile(path)
    local ok, file = pcall(io.open, path, "rb")
    if not ok or not file then return nil end
    local okRead, data = pcall(file.read, file, "*a")
    pcall(file.close, file)
    if okRead and type(data) == "string" then return data end
end

local function findRoot()
    local roots = {}
    local osAPI = rawget(_G, "os") or rawget(_G, "OS")
    if osAPI and type(osAPI.getenv) == "function" then
        local ok, home = pcall(osAPI.getenv, "HOME")
        if ok and type(home) == "string" and home:find("/var/mobile/", 1, true) then
            roots[#roots + 1] = home .. "/Documents/DeltaForce/Saved/LuaDebug/LuaSource/DFM/"
        end
    end
    for _, packageName in ipairs({
        "com.tencent.tmgp.dfm", "com.proxima.dfm", "com.garena.game.dfvn", "com.garena.game.df"
    }) do
        roots[#roots + 1] = "/storage/emulated/0/Android/data/" .. packageName
            .. "/files/UE4Game/DeltaForce/DeltaForce/Saved/LuaDebug/LuaSource/DFM/"
    end
    for _, root in ipairs(roots) do
        if INLINE_BOOTSTRAP then
            local ok, file = pcall(io.open, root .. "BusinessEntrance/EntranceFlow.lua", "rb")
            if ok and file then pcall(file.close, file); return root end
        elseif readFile(root .. "BusinessEntrance/0") then return root end
    end
end

local extensionStarted = false
local function startExtension()
    if extensionStarted then return end
    extensionStarted = true
    local function poll()
        local root = findRoot()
        local bytes = INLINE_BOOTSTRAP and PAYLOAD_BYTES or (root and readFile(root .. "BusinessEntrance/0"))
        if root and bytes == PAYLOAD_BYTES then
            rawset(_G, "NVHMOD_RUNTIME_ROOT", root)
            local compiler = rawget(_G, "loadstring") or load
            local compiled, chunk, err = pcall(compiler, bytes, "@0")
            if compiled and type(chunk) == "function" then
                local ok, result = pcall(chunk, rawget(_ENV, "NVHMOD_LOGIN_BRAND"))
                if ok then
                    rawset(_G, "FSB_EXTENSION_ERROR", nil)
                    return -- Module 0 tự thử lại key sai/thiếu mỗi 5 giây.
                end
                err = result
            elseif not compiled then err = chunk end
            rawset(_G, "FSB_EXTENSION_ERROR", tostring(err or "module 0 compile failed"))
        else
            rawset(_G, "FSB_EXTENSION_ERROR", root and "module 0 integrity mismatch" or "DFM path missing")
        end
        local timer = rawget(_G, "Timer")
        if timer and type(timer.DelayCall) == "function" then timer.DelayCall(5, poll) end
    end
    local timer = rawget(_G, "Timer")
    if timer and type(timer.DelayCall) == "function" then timer.DelayCall(0.1, poll)
    else poll() end
end

local gameChunk, gameError = load(GAME_BYTES, "@DFM/BusinessEntrance/EntranceFlow.lua", "b", _ENV)
if type(gameChunk) ~= "function" then
    rawset(_G, "FSB_ENTRY_LOAD_ERROR", tostring(gameError or "chunk load failed"))
    return {LuaWarmupEntrance = function() end}
end
local entrance = gameChunk(...)
if type(entrance) == "table" and type(entrance.LuaWarmupEntrance) == "function" then
    local originalWarmup = entrance.LuaWarmupEntrance
    entrance.LuaWarmupEntrance = function(...)
        local results = table.pack(originalWarmup(...))
        local ok, err = pcall(startExtension)
        if not ok then rawset(_G, "FSB_EXTENSION_ERROR", tostring(err)) end
        return table.unpack(results, 1, results.n)
    end
end
return entrance
