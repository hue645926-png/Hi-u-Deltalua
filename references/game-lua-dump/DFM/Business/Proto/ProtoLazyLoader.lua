-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Proto.ProtoLazyLoader
-- Debug sources: @ProtoLazyLoader.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoLazyLoader = {}

-- Original source @ProtoLazyLoader.lua, lines 5-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLazyLoader][string:Initialize]
ProtoLazyLoader.Initialize = function()
  loginfo("ProtoLazyLoader.Initialize")
  pb = pb or {}
  setmetatable(pb, ProtoLazyLoader)
end

-- Original source @ProtoLazyLoader.lua, lines 11-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLazyLoader][string:__index]
ProtoLazyLoader.index = function(t, k)
  local v = rawget(t, k)
  if v ~= nil then
    return v
  end
  ProtoLazyLoader._CacheMiss(t, k)
  v = rawget(t, k)
  if v == nil then
    logerror("ProtoLazyLoader: __index, error:", t, k)
  end
  return v
end

-- Original source @ProtoLazyLoader.lua, lines 24-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLazyLoader][string:_CacheMiss]
ProtoLazyLoader.CacheMiss = function(t, k)
  loginfo("ProtoLazyLoader._CacheMiss", k)
  if k == nil then
    return
  end
  local path = ProtoLazyLoader.GetProtoFilePath(k)
  if path == nil then
    logerror("ProtoLazyLoader._CacheMiss, path is nil, k = ", k)
    return
  end
  require(path)
  loginfo("ProtoLazyLoader._CacheMiss, reload: ", k, path)
end

-- Original source @ProtoLazyLoader.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLazyLoader][string:GetProtoFilePath]
ProtoLazyLoader.GetProtoFilePath = function(k)
  local path = ProtoLUT.ProtoName2FileName(k)
  return path
end

return ProtoLazyLoader
