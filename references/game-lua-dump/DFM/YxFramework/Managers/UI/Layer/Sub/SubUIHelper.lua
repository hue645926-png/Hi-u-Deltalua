-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper
-- Debug sources: @SubUIHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubUIHelper = {}

-- Original source @SubUIHelper.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:GetWeakObjTableByUIIns].<upvalue:logw>
SubUIHelper.GetWeakObjTableByUIIns = function(...)
  logwarning("[ SubUIOwnerPack 父子UI树分析 ] ", ...)
end

-- Original source @SubUIHelper.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:GenInsGid].<upvalue:log>
SubUIHelper.GenInsGid = function(...)
end

-- Original source @SubUIHelper.lua, lines 24-31.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:Encode2TokenId]
SubUIHelper.Encode2TokenId = function(uiNavID, instanceID)
  uiNavID = setdefault(uiNavID, 0)
  instanceID = setdefault(instanceID, 1)
  local tokenId = uiNavID << 32
  tokenId = tokenId + instanceID
  return tokenId
end

-- Original source @SubUIHelper.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:DecodeByTokenId]
SubUIHelper.DecodeByTokenId = function(tokenId, instanceID)
  instanceID = setdefault(instanceID, 1)
  tokenId = tokenId - instanceID
  local uiNavID = tokenId >> 32
  return uiNavID
end

-- Original source @SubUIHelper.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:DecodeTokenID2UINavID]
SubUIHelper.DecodeTokenID2UINavID = function(tokenId)
  local mask = -4294967296
  local uiNavID = tokenId & mask
  uiNavID = uiNavID >> 32
  return uiNavID
end

-- Original source @SubUIHelper.lua, lines 48-56.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:DecodeTokenIDInstanceID]
SubUIHelper.DecodeTokenIDInstanceID = function(tokenId)
  if tokenId and type(tokenId) == "number" then
    local mask = 4294967295
    local instanceID = tokenId & mask
    return instanceID
  else
    return 0
  end
end

-- Original source @SubUIHelper.lua, lines 58-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:GenInsGid]
SubUIHelper.GenInsGid__L58_79 = function(packIns, uiNavID, bForceNew)
  bForceNew = setdefault(bForceNew, false)
  declare_if_nil(packIns, "mapUINavID2GidBase", {})
  local insGidBase = packIns.mapUINavID2GidBase[uiNavID]
  if insGidBase == nil then
    packIns.mapUINavID2GidBase[uiNavID] = 1
  else
    local poolInstanceIdList = packIns.mapUIId2PoolInstanceIdList and packIns.mapUIId2PoolInstanceIdList[uiNavID] or {}
    if poolInstanceIdList and next(poolInstanceIdList) and not bForceNew then
      local instanceId = poolInstanceIdList[1]
      table.remove(poolInstanceIdList, 1)
      local curGid = instanceId
      log("子UI UINavID为 ", uiNavID, " [复用] [ InstanceId Calc ] owner: ", packIns, "当前Gid从池子中取出为: ", curGid, UIName2ID.GetBPPathByID(uiNavID))
      return curGid
    else
      packIns.mapUINavID2GidBase[uiNavID] = insGidBase + 1
    end
  end
  local curGid = packIns.mapUINavID2GidBase[uiNavID]
  log("子UI UINavID为 ", uiNavID, " [新建] [ InstanceId Calc ] owner: ", packIns, "当前Gid递增Base为: ", curGid, UIName2ID.GetBPPathByID(uiNavID))
  return curGid
end

-- Original source @SubUIHelper.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:ClearGid]
SubUIHelper.ClearGid = function(packIns)
  packIns.mapUINavID2GidBase = {}
end

-- Original source @SubUIHelper.lua, lines 90-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:IsNoArrangeContainer]
SubUIHelper.IsNoArrangeContainer = function(parent)
  if isvalid(parent) then
    for i, cls in pairs(SubUIHelper.NoArrangeContainerList) do
      if ULAI.IsSubClassOf(parent, cls) then
        return true
      end
    end
  end
  return false
end

-- Original source @SubUIHelper.lua, lines 102-122.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIHelper][string:GetWeakObjTableByUIIns]
SubUIHelper.GetWeakObjTableByUIIns__L102_122 = function(packIns, subUIIns)
  if DEFAULT_SUBPACK_WEAK_REUSED then
    declare_if_nil(packIns, "mapWeakUIIns2WeakObjTable", setmetatable({}, weakmeta_key))
    if subUIIns then
      local weakTableIns = packIns.mapWeakUIIns2WeakObjTable[subUIIns]
      if weakTableIns then
        logw("子UI 的 weakTableIns 依然有效正常复用 ", weakTableIns)
        return weakTableIns
      else
        local newWeakTableIns = makeweak(subUIIns)
        return newWeakTableIns
      end
    end
  else
    local newWeakTableIns = makeweak(subUIIns)
    return newWeakTableIns
  end
end

return SubUIHelper
