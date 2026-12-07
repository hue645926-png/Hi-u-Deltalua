-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SnapshotTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SnapshotTool = {}

-- Original source @SnapshotTool.lua, lines 8-146.
-- First live path: PRIMARY._G[string:LuaSnapshot]
SnapshotTool.LuaSnapshot = function()
  loginfo("[SnapshotTool]Start Persist Lua Env.")
  local a = os.clock()
  collectgarbage("stop")
  local perms = {}
  local extraFunctionMapping = {}
  local defaultIndexName = "index@"
  extraFunctionMapping[__optimizedObjIndex] = "index1@"
  extraFunctionMapping[getmetatable(Module).__index] = "index2@"
  extraFunctionMapping[getmetatable(makeweak({})).__index] = "index3@"
  extraFunctionMapping[getmetatable(makerecycle({})).__index] = "index4@"

  local function fCheckIsMetaIndex(k, v)
    if k == "__index" and type(v) == "function" then
      local prefix = extraFunctionMapping[v]
      if prefix then
        return prefix
      else
        return defaultIndexName
      end
    end
    return nil
  end

  local processed = {}
  local uds = {}
  local type = _ENV.type
  local pairs = _ENV.pairs
  local tostring = _ENV.tostring
  local getmetatable = _ENV.getmetatable

  local function flattenAndStore(t)
    for k, v in pairs(t) do
      if perms[k] == nil then
        local kt = type(k)
        if "function" == kt then
          perms[k] = defaultFunctionName .. tostring(k)
        elseif "userdata" == kt then
          uds[k] = true
          perms[k] = defaultUDName .. tostring(k)
        elseif "table" == kt and not processed[k] then
          processed[k] = true
          flattenAndStore(k)
          local mt = getmetatable(k)
          if mt and not processed[mt] then
            flattenAndStore(mt)
          end
        end
      end
      if perms[v] == nil then
        local vt = type(v)
        if "function" == vt then
          local prefix = fCheckIsMetaIndex(k, v)
          if not prefix then
            if k == "__pairs" then
              prefix = "pairs@"
            elseif k == "__ipairs" then
              prefix = "ipairs@"
            end
          end
          if prefix then
            perms[v] = prefix .. tostring(k)
          else
            perms[v] = defaultFunctionName .. tostring(k)
          end
        elseif "userdata" == vt then
          uds[v] = true
          perms[v] = defaultUDName .. tostring(v)
        elseif "table" == vt and not processed[v] then
          processed[v] = true
          flattenAndStore(v)
          local mt = getmetatable(v)
          if mt and not processed[mt] then
            flattenAndStore(mt)
          end
        end
      end
    end
  end

  flattenAndStore(_G)
  flattenAndStore(debug.getregistry())
  local b1 = os.clock()
  loginfo("[SnapshotTool]Start Persist Lua Env - Preprocess(step 1) done. Cost:", b1 - a)
  for ud, _ in pairs(uds) do
    local t = slua.collectUDProperty(ud)
    if t then
      uds[ud] = t
    end
  end
  __uds = uds
  local b2 = os.clock()
  loginfo("[SnapshotTool]Start Persist Lua Env - Preprocess(step 2) done. Cost:", b2 - b1)
  local data, reason = eris.persist(perms, _G)
  local c1 = os.clock()
  loginfo("[SnapshotTool]Start Persist Lua Env - Persist done. Cost:", c1 - b2)
  local saveDir = ULuaSubsystem.Convert2PublicSavedPath() .. "LuaSS/"
  if not ULuaExtension.Ext_DirectoryExists(saveDir) then
    ULuaExtension.Ext_MakeDirectory(saveDir)
  end
  local savePath = saveDir .. string.format(snapshotFileNameFormat, tostring(os.date("%Y-%m-%d %H-%M-%S")))
  if not data then
    io.stderr:write("Failed to persist environment: " .. tostring(reason) .. "\n")
  else
    local f, reason = io.open(savePath, "wb")
    if not f then
      io.stderr:write("Failed to save environment: " .. tostring(reason) .. "\n")
    else
      f:write(data)
      f:close()
    end
  end
  local c2 = os.clock()
  loginfo("[SnapshotTool]Start Persist Lua Env - Save file done. Cost:", c2 - c1)
  collectgarbage("restart")
  collectgarbage("collect")
  collectgarbage("collect")
  local d = os.clock()
  loginfo("[SnapshotTool]Stop Persist Lua Env. Cost:", d - c2)
  Module.CommonTips:ShowSimpleTip("采集LuaSnapshot成功")
end

return SnapshotTool
