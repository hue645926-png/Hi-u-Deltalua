-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.UIManager
-- Debug sources: @UIManager_SubPackLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager = {}

-- Original source @UIManager_SubPackLogic.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:RegSwitchSubUI]
UIManager.RegSwitchSubUI = function(self, ownerUIIns, uiNavIDList)
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns)
  if subUIPackIns then
    return subUIPackIns:RegSwitchSubUI(uiNavIDList)
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UnRegSwitchSubUI]
UIManager.UnRegSwitchSubUI = function(self, ownerUIIns)
  local bInstanceIfNotFound = true
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns, bInstanceIfNotFound)
  if subUIPackIns then
    return subUIPackIns:UnRegSwitchSubUI()
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 61-83.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:SwitchSubUIByIndex]
UIManager.SwitchSubUIByIndex = function(self, ownerUIIns, index, parentUIIns, ...)
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns)
  if subUIPackIns then
    local bShouldTraceUI = AnalysisUtil.ShouldTraceUI()
    local UINavID = subUIPackIns:GetSubUINavIDByIndex(index)
    if bShouldTraceUI then
      AnalysisUtil.StartAddSubUITime(UINavID)
    end
    local weakUIIns, instanceID = subUIPackIns:SwitchSubUIByIndex(index, parentUIIns, ...)
    if bShouldTraceUI then
      AnalysisUtil.StopAddSubUITime(UINavID)
    end
    return weakUIIns, instanceID
  end
  return nil, 0
end

-- Original source @UIManager_SubPackLogic.lua, lines 95-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AddSubUI]
UIManager.AddSubUI = function(self, ownerUIIns, UINavID, parentUIIns, instanceID, ...)
  local bShouldTraceUI = AnalysisUtil.ShouldTraceUI()
  if bShouldTraceUI then
    AnalysisUtil.StartAddSubUITime(UINavID)
  end
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns)
  if subUIPackIns then
    local weakUIIns, instanceID = subUIPackIns:AddSubUI(UINavID, parentUIIns, instanceID, ...)
    if bShouldTraceUI then
      AnalysisUtil.StopAddSubUITime(UINavID)
    end
    return weakUIIns, instanceID
  else
    if bShouldTraceUI then
      AnalysisUtil.StopAddSubUITime(UINavID)
    end
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 129-147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AddSubUIAtIndex]
UIManager.AddSubUIAtIndex = function(self, ownerUIIns, UINavID, index, parentUIIns, instanceID, ...)
  local bShouldTraceUI = AnalysisUtil.ShouldTraceUI()
  if bShouldTraceUI then
    AnalysisUtil.StartAddSubUITime(UINavID)
  end
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns)
  if subUIPackIns then
    local weakUIIns, instanceID = subUIPackIns:AddSubUIAtIndex(UINavID, index, parentUIIns, instanceID, ...)
    if bShouldTraceUI then
      AnalysisUtil.StopAddSubUITime(UINavID)
    end
    return weakUIIns, instanceID
  else
    if bShouldTraceUI then
      AnalysisUtil.StopAddSubUITime(UINavID)
    end
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 159-168.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:RemoveSubUI]
UIManager.RemoveSubUI = function(self, ownerUIIns, uiNavID, instanceID, bForceHideWhenRemove)
  local bInstanceIfNotFound = true
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns, bInstanceIfNotFound)
  if subUIPackIns then
    local weakUIIns, instanceID = subUIPackIns:RemoveSubUI(uiNavID, instanceID, bForceHideWhenRemove)
    return weakUIIns, instanceID
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:RemoveSubUIByParent]
UIManager.RemoveSubUIByParent = function(self, ownerUIIns, parentUIIns)
  local bInstanceIfNotFound = true
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns, bInstanceIfNotFound)
  if subUIPackIns then
    return subUIPackIns:RemoveSubUIByParent(parentUIIns)
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 192-200.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearSubUIByParent]
UIManager.ClearSubUIByParent = function(self, ownerUIIns, parentUIIns)
  local bInstanceIfNotFound = false
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns, bInstanceIfNotFound)
  if subUIPackIns then
    return subUIPackIns:ClearSubUIByParent(parentUIIns)
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 207-215.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:RemoveAllSubUI]
UIManager.RemoveAllSubUI = function(self, ownerUIIns)
  local bInstanceIfNotFound = true
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns, bInstanceIfNotFound)
  if subUIPackIns then
    return subUIPackIns:RemoveAllSubUI()
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 222-230.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearAllSubUI]
UIManager.ClearAllSubUI = function(self, ownerUIIns, bInstanceIfNotFound)
  bInstanceIfNotFound = setdefault(bInstanceIfNotFound, false)
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns, bInstanceIfNotFound)
  if subUIPackIns then
    return subUIPackIns:ClearAllSubUI()
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 240-247.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:GetSubUI]
UIManager.GetSubUI = function(self, ownerUIIns, uiNavID, instanceID)
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns)
  if subUIPackIns then
    return subUIPackIns:GetSubUI(uiNavID, instanceID)
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 249-256.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:PreReleaseSubUIPack]
UIManager.PreReleaseSubUIPack = function(self, ownerUIIns)
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns, false)
  if subUIPackIns then
    subUIPackIns:PreReleaseSubUIPack()
    self._mapWeakOwnerUI2Pack[ownerUIIns] = nil
    logwarning("#[ Lua GC Debug ] *******UIManager PreReleaseSubUIPack", ownerUIIns, subUIPackIns)
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 261-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearSubUIPack]
UIManager.ClearSubUIPack = function(self)
  for weakOwner, subUIPackIns in pairs(self._mapWeakOwnerUI2Pack) do
    subUIPackIns:Release()
  end
  self._mapWeakOwnerUI2Pack = setmetatable({}, weakmeta_key)
end

-- Original source @UIManager_SubPackLogic.lua, lines 268-275.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:DumpSubUIPack]
UIManager.DumpSubUIPack = function(self)
  for weakOwner, subUIPackIns in pairs(self._mapWeakOwnerUI2Pack) do
    local ownerIns = getfromweak(subUIPackIns.weakOwnerUIIns)
    if ownerIns then
      logerror("#[ Lua GC Debug ] *******UIManager DumpSubUIPack", ownerIns, ownerIns._cname, ownerIns.__cppinst)
    end
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 277-298.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryGetOwnerPack]
UIManager.TryGetOwnerPack = function(self, ownerUIIns, bInstanceIfNotFound)
  bInstanceIfNotFound = setdefault(bInstanceIfNotFound, true)
  local subUIPackInsResult
  if ownerUIIns.UINavID then
    local uiSettings = UITable[ownerUIIns.UINavID]
    local subUIPackIns = self._mapWeakOwnerUI2Pack[ownerUIIns]
    if subUIPackIns and subUIPackIns:IsOwnerValid() then
      subUIPackInsResult = subUIPackIns
    elseif bInstanceIfNotFound then
      subUIPackIns = SubUIOwnerPack:NewIns(ownerUIIns)
      self._mapWeakOwnerUI2Pack[ownerUIIns] = subUIPackIns
      subUIPackInsResult = subUIPackIns
    end
  end
  return subUIPackInsResult
end

-- Original source @UIManager_SubPackLogic.lua, lines 300-314.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryReplaceSubUIPack]
UIManager.TryReplaceSubUIPack = function(self, ownerUIInOld, ownerUIInsNew)
  local subUIPackInsOld = self:TryGetOwnerPack(ownerUIInOld)
  if subUIPackInsOld then
    local bValid = subUIPackInsOld:SetNewOwner(ownerUIInsNew)
    if bValid then
      self._mapWeakOwnerUI2Pack[ownerUIInOld] = nil
      self._mapWeakOwnerUI2Pack[ownerUIInsNew] = subUIPackInsOld
      logwarning("[ SubUIOwnerPack 父子UI树分析 ] TryReplaceSubUIPack success", ownerUIInOld, "subUIPackIns 归属于新Owner -> ", ownerUIInsNew)
    else
      logwarning("[ SubUIOwnerPack 父子UI树分析 ] TryReplaceSubUIPack failed", ownerUIInsNew, "ownerUIInsNew is invalid ")
    end
  else
    logwarning("[ SubUIOwnerPack 父子UI树分析 ] TryReplaceSubUIPack failed", subUIPackInsOld, "subUIPackInsOld is nil ")
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 316-326.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryFastReleaseChildren]
UIManager.TryFastReleaseChildren = function(self, ownerUIIns)
  if ownerUIIns == nil then
    return
  end
  local package = self:TryGetOwnerPack(ownerUIIns, false)
  if package == nil then
    return
  end
  package:TryFastReleaseChildren()
end

-- Original source @UIManager_SubPackLogic.lua, lines 336-343.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:DoPoolExpansion]
UIManager.DoPoolExpansion = function(self, ownerUIIns, uiNavId, maxLength, ...)
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns)
  if subUIPackIns then
    return subUIPackIns:DoPoolExpansion(uiNavId, maxLength, ...)
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 352-359.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:DoPoolReduction]
UIManager.DoPoolReduction = function(self, ownerUIIns, uiNavId, maxLength)
  local subUIPackIns = self:TryGetOwnerPack(ownerUIIns)
  if subUIPackIns then
    return subUIPackIns:DoPoolReduction(uiNavId, maxLength)
  else
    return nil, 0
  end
end

-- Original source @UIManager_SubPackLogic.lua, lines 362-364.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:GetWeakOwnerUI2Pack]
UIManager.GetWeakOwnerUI2Pack = function(self)
  return self._mapWeakOwnerUI2Pack
end

return UIManager
