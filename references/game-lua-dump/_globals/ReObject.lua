-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ReObject.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReObject = {}

-- Original source @ReObject.lua, lines 4-6.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:ReleaseAllPool].<upvalue:log>
ReObject.GoodsItemStruct_ReleaseAllPool = function(...)
  logwarning("[ ReObject Debug ]  ", ...)
end

-- Original source @ReObject.lua, lines 20-23.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GenReObjectId]
ReObject.GoodsItemStruct_GenReObjectId = function()
  reObjectIdSeed = reObjectIdSeed + 1
  return reObjectIdSeed
end

-- Original source @ReObject.lua, lines 44-64.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:NewIns]
ReObject.GoodsItemStruct_NewIns = function(self, ...)
  local ins, bReused = nil, false
  if self:IsPoolEnable() then
    ins, bReused = self:Obtain(...)
  else
    ins = self:Ins(...)
  end
  if bReused then
    ins:Activate(...)
  else
    ins:Initialize(...)
  end
  return ins
end

-- Original source @ReObject.lua, lines 68-108.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:Obtain]
ReObject.GoodsItemStruct_Obtain = function(self, ...)
  local meta = self._meta_
  local bReused = false
  if not self:IsPoolEnable() then
    logerror(" this class's _config_is_pool_enable must be [true], please check !!! ")
    return nil, false
  end
  declare_if_nil(ReObject.__pool_meta_map, self._cname, meta)
  declare_if_nil(meta, "__ins_pool_list", {})
  declare_if_nil(meta, "__map_gid_outpoolins", setmetatable({}, weakmeta_value))
  local obtainIns
  local length = #meta.__ins_pool_list
  if 0 < length then
    local reuseIns = meta.__ins_pool_list[length]
    table.remove(meta.__ins_pool_list, length)
    rawset(reuseIns, "_has_destroy_", false)
    bReused = true
    obtainIns = reuseIns
  else
    local newIns = self:Ins(...)
    obtainIns = newIns
  end
  local reGid = ReObject.GenReObjectId()
  rawset(obtainIns, "_re_gid_", reGid)
  ReObject.__map_gid_releaseable[reGid] = true
  meta.__map_gid_outpoolins[reGid] = obtainIns
  return obtainIns, bReused
end

-- Original source @ReObject.lua, lines 110-112.
-- First live path: PRIMARY._G[string:ReObject][string:Ctor]
ReObject.ReObject_Ctor = function(self)
  rawset(self, "_is_enable_", true)
end

-- Original source @ReObject.lua, lines 114-116.
-- First live path: PRIMARY._G[string:ReObject][string:Destroy]
ReObject.ReObject_Destroy = function(self)
  rawset(self, "_is_enable_", false)
end

-- Original source @ReObject.lua, lines 118-136.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:CheckRecycleable]
ReObject.GoodsItemStruct_CheckRecycleable = function(self)
  local meta = self._meta_
  if not self:IsPoolEnable() then
    logerror(" this class's _config_is_pool_enable must be [true], please check !!! ")
    return false
  else
    local reGid = rawget(self, "_re_gid_")
    if ReObject.__map_gid_releaseable[reGid] == nil then
      return false
    elseif #meta.__ins_pool_list < (meta._config_pool_max_length or defaultPoolMaxLength) then
      return true
    else
      return false
    end
  end
end

-- Original source @ReObject.lua, lines 140-176.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:Free]
ReObject.GoodsItemStruct_Free = function(self)
  local meta = self._meta_
  local bCached = false
  if not self:IsPoolEnable() then
    logerror(" this class's _config_is_pool_enable must be [true], please check !!! ")
    return false
  end
  declare_if_nil(ReObject.__pool_meta_map, self._cname, meta)
  declare_if_nil(meta, "__ins_pool_list", {})
  declare_if_nil(meta, "__map_gid_outpoolins", setmetatable({}, weakmeta_value))
  local reGid = rawget(self, "_re_gid_")
  if ReObject.__map_gid_releaseable[reGid] == nil then
    log("======================Free() 当前Gid对应的reObject已经释放过，请检查", self._cname)
    return
  end
  ReObject.__map_gid_releaseable[reGid] = nil
  if meta.__map_gid_outpoolins[reGid] then
    meta.__map_gid_outpoolins[reGid] = nil
  end
  if #meta.__ins_pool_list < (meta._config_pool_max_length or defaultPoolMaxLength) then
    table.insert(meta.__ins_pool_list, self)
    bCached = true
    return bCached
  else
    return bCached
  end
end

-- Original source @ReObject.lua, lines 183-207.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:Release]
ReObject.GoodsItemStruct_Release = function(self)
  if self:IsRelease() then
    return
  end
  local meta = self._meta_
  local bCached = false
  if self:IsPoolEnable() then
    bCached = self:Free()
  end
  if bCached then
    self:Deactivate()
  else
    local destroyList = get_destroy_list(self._meta_)
    for _, destroy in ipairs(destroyList) do
      destroy(self)
    end
  end
  rawset(self, "_has_destroy_", true)
  return bCached
end

-- Original source @ReObject.lua, lines 209-222.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:IsRelease]
ReObject.GoodsItemStruct_IsRelease = function(self)
  local reGid = rawget(self, "_re_gid_") or 0
  if not self:ForwardClassRawget("_config_is_pool_enable") or ReObject.__is_not_released and ReObject.__map_gid_releaseable[reGid] then
    if hasdestroy(self) or getmetatable(self) == nil then
      return true
    end
    return false
  else
    return true
  end
end

-- Original source @ReObject.lua, lines 228-251.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:ReleasePool]
ReObject.GoodsItemStruct_ReleasePool = function(self)
  local meta = self._meta_
  local recover_is_pool_enable = self:ForwardClassRawget("_config_is_pool_enable")
  if recover_is_pool_enable then
    self:ForwardClassRawset("_config_is_pool_enable", false)
    if next(meta.__ins_pool_list) then
      for k, v in ipairs(meta.__ins_pool_list) do
        v:Release()
      end
    end
    if next(meta.__map_gid_outpoolins) then
      for k, v in pairs(meta.__map_gid_outpoolins) do
        v:Release()
      end
    end
    rawset(meta, "__ins_pool_list", {})
    rawset(meta, "__map_gid_outpoolins", setmetatable({}, weakmeta_value))
    self:ForwardClassRawset("_config_is_pool_enable", recover_is_pool_enable)
  end
end

-- Original source @ReObject.lua, lines 255-260.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:ReleasePoolTree]
ReObject.GoodsItemStruct_ReleasePoolTree = function(self)
  local releasepoolList = get_releasepool_list(self._meta_)
  for _, releasepool in ipairs(releasepoolList) do
    releasepool(self)
  end
end

-- Original source @ReObject.lua, lines 263-275.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:ReleaseAllPool]
ReObject.GoodsItemStruct_ReleaseAllPool__L263_275 = function()
  for cname, metaCls in pairs(ReObject.__pool_meta_map) do
    if metaCls then
      rawset(metaCls, "__ins_pool_list", {})
      rawset(metaCls, "__map_gid_outpoolins", setmetatable({}, weakmeta_value))
      log("======================ReleaseAllPool======================", cname)
    end
  end
  ReObject.__is_not_released = false
end

-- Original source @ReObject.lua, lines 281-283.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:SetEnable]
ReObject.GoodsItemStruct_SetEnable = function(self, bEnable)
  rawset(self, "_is_enable_", bEnable)
end

-- Original source @ReObject.lua, lines 290-292.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:CanReceiveEvent]
ReObject.GoodsItemStruct_CanReceiveEvent = function(self)
  return self._is_enable_
end

-- Original source @ReObject.lua, lines 298-302.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:Activate]
ReObject.GoodsItemStruct_Activate = function(self, ...)
  rawset(self, "_is_enable_", true)
  trycall(self.OnActivate, self, ...)
end

-- Original source @ReObject.lua, lines 304-308.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:Deactivate]
ReObject.GoodsItemStruct_Deactivate = function(self)
  rawset(self, "_is_enable_", false)
  trycall(self.OnDeactivate, self)
end

-- Original source @ReObject.lua, lines 319-324.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:OnActivate]
ReObject.GoodsItemStruct_OnActivate = function(self, ...)
  local Ctor = self:ForwardClassRawget("Ctor")
  if Ctor then
    Ctor(self, ...)
  end
end

-- Original source @ReObject.lua, lines 326-331.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:OnDeactivate]
ReObject.GoodsItemStruct_OnDeactivate = function(self)
  local Destroy = self:ForwardClassRawget("Destroy")
  if Destroy then
    Destroy(self)
  end
end

-- Original source @ReObject.lua, lines 333-339.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:IsPoolEnable]
ReObject.GoodsItemStruct_IsPoolEnable = function(self)
  if not ReObject.__is_not_released then
    return false
  end
  local bResult = self:ForwardClassRawget("_config_is_pool_enable")
  return bResult
end

return ReObject
