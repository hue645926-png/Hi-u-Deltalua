-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController
-- Debug sources: @HUDLayerController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HUDLayerController = {}

-- Original source @HUDLayerController.lua, lines 15-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:Ctor]
HUDLayerController.Ctor = function(self)
  self.evtOnHUDStateChanged = LuaEvent:NewIns("evtOnHUDStateChanged")
  self.evtOnBeforeHUDStateChanged = LuaEvent:NewIns("evtOnBeforeHUDStateChanged")
  LuaGlobalEvents.evtGameFlowChangeEnter:AddListener(self._GameFlowChangeEnter, self)
  LuaGlobalEvents.evtGameFlowChangeLeave:AddListener(self._GameFlowChangeLeave, self)
  logwarning("HUDLayerController:Ctor")
  self._fOnBeforeGameHUDStateChanged = CreateCallBack(self._OnBeforeGameHUDStateChanged, self)
  self._gameHudOnGameHudStateChangedHandler = UGPGameHudDelegates.Get(GetGameInstance()).OnBeforeHUDStateChanged:Add(self._fOnBeforeGameHUDStateChanged)
  self._fOnPostGameHUDStateChanged = CreateCallBack(self._OnPostGameHUDStateChanged, self)
  self._gameHudOnGameHudStateChangedHandler = UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Add(self._fOnPostGameHUDStateChanged)
  self._targetActor = nil
  self._uis = setmetatable({}, weakmeta_value)
  self.state = ExtendHUDState:NewIns()
  self.beforeState = ExtendHUDState:NewIns()
end

-- Original source @HUDLayerController.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:AddState]
HUDLayerController.AddState = function(self, state, bForceRefresh)
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if hudStateManager then
    hudStateManager:AddState(state, bForceRefresh)
  end
end

-- Original source @HUDLayerController.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:RemoveState]
HUDLayerController.RemoveState = function(self, state, bForceRefresh)
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if hudStateManager then
    hudStateManager:RemoveState(state, bForceRefresh)
  end
end

-- Original source @HUDLayerController.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:Reset]
HUDLayerController.Reset = function(self)
  FeatureLayerControllerBase.Reset(self)
  self._targetActor = nil
  self._uis = setmetatable({}, weakmeta_value)
  self._layerUIList = {}
end

-- Original source @HUDLayerController.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:Clear]
HUDLayerController.Clear = function(self)
  self:Reset()
end

-- Original source @HUDLayerController.lua, lines 60-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:Destroy]
HUDLayerController.Destroy = function(self)
  self.state:Release()
  self.beforeState:Release()
  logwarning("HUDLayerController:Destroy")
  if isvalid(self._gameHudOnGameHudStateChangedHandler) then
    UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Remove(self._gameHudOnGameHudStateChangedHandler)
  end
  LuaGlobalEvents.evtGameFlowChangeEnter:RemoveListener(self._GameFlowChangeEnter, self)
end

-- Original source @HUDLayerController.lua, lines 71-77.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:_GameFlowChangeEnter]
HUDLayerController.GameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Game then
    self:_OnPostGameHUDStateChanged()
  end
end

-- Original source @HUDLayerController.lua, lines 79-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:_GameFlowChangeLeave]
HUDLayerController.GameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @HUDLayerController.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:RefreshHudVisibility]
HUDLayerController.RefreshHudVisibility = function(self)
  self:_OnPostGameHUDStateChanged()
end

-- Original source @HUDLayerController.lua, lines 86-97.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:_OnBeforeGameHUDStateChanged]
HUDLayerController.OnBeforeGameHUDStateChanged = function(self)
  if GetWorld() == nil then
    return
  end
  local stateArray = UHUDStateManager.Get(GetWorld()):GetStateArray()
  self.beforeState:Reset()
  for _, state in pairs(stateArray) do
    self.beforeState:AddState(state)
  end
  self.evtOnBeforeHUDStateChanged:Invoke(self.beforeState)
end

-- Original source @HUDLayerController.lua, lines 99-113.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:_OnPostGameHUDStateChanged]
HUDLayerController.OnPostGameHUDStateChanged = function(self)
  if GetWorld() == nil then
    return
  end
  local stateArray = UHUDStateManager.Get(GetWorld()):GetStateArray()
  self.state:Reset()
  for _, state in pairs(stateArray) do
    self.state:AddState(state)
  end
  self.evtOnHUDStateChanged:Invoke(self.state)
end

-- Original source @HUDLayerController.lua, lines 115-126.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:GetHUDVisibleState]
HUDLayerController.GetHUDVisibleState = function(self, uiIns)
  if not uiIns.bIsHud then
    logwarning(string.format("This ui [%s] should inherit from hud.", uiIns._cname))
  elseif uiIns:GetUISettings().IsControlByUIState ~= false then
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if isvalid(hudStateManager) then
      local bIsVisible = hudStateManager:IsVisible_Lua(uiIns)
      return bIsVisible
    end
  end
  return false
end

-- Original source @HUDLayerController.lua, lines 139-163.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:AddUI]
HUDLayerController.AddUI = function(self, uiIns, ...)
  local uiSettings = uiIns:GetUISettings()
  local bInSafeZone = uiSettings.bInSafeZone == nil or uiSettings.bInSafeZone
  local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if isvalid(baseHud) then
    if uiIns.InitExtraData then
      trycall(uiIns.InitExtraData, uiIns, ...)
    end
    self._uis[uiIns.UINavID] = uiIns
    table.insert(self._layerUIList, uiIns)
    baseHud:AddUI(uiIns, bInSafeZone, 0)
    Facade.UIManager:AddToFrameRoot(uiIns, uiSettings.ZOrderOffset, baseOrderToHudLayer[uiSettings.ZOrderBase])
    Facade.UIManager.Events.evtHUDUICreated:Invoke(uiSettings.HUDName, uiIns)
    return uiIns
  else
    logwarning("HUDLayerController:AddUI GetHUD invalid")
    return nil
  end
end

-- Original source @HUDLayerController.lua, lines 165-171.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:RemoveUI]
HUDLayerController.RemoveUI = function(self, uiIns)
  self._uis[uiIns.UINavID] = nil
  table.removebyvalue(self._layerUIList, uiIns)
  if uiIns and uiIns.IsValid and uiIns:IsValid() and uiIns.TryClose then
    Facade.UIManager:FinalCloseUI(uiIns)
  end
end

-- Original source @HUDLayerController.lua, lines 173-178.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:InternalRemoveUI]
HUDLayerController.InternalRemoveUI = function(self, uiIns)
  if uiIns.UINavID then
    self._uis[uiIns.UINavID] = nil
  end
  table.removebyvalue(self._layerUIList, uiIns)
end

-- Original source @HUDLayerController.lua, lines 180-184.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:RemoveUIByID]
HUDLayerController.RemoveUIByID = function(self, uiID)
  local uiSetting = UITable[uiID]
  local uiIns = self._uis[uiID]
  self:RemoveUI(uiIns)
end

-- Original source @HUDLayerController.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:GetUIByID]
HUDLayerController.GetUIByID = function(self, uiID)
  return self._uis[uiID]
end

-- Original source @HUDLayerController.lua, lines 193-207.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:ShowHudByName]
HUDLayerController.ShowHudByName = function(self, hudName, panelOwner, subUIList)
  local uiID = self.GetUIIDByName(self._hudConfigs, hudName)
  uiID = uiID or self.GetUIIDByName(self._baseConfigs, hudName)
  if not uiID then
    return
  end
  local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if baseHud:IsUseNewHudFramework() then
    return
  end
  self:ShowHudByID(uiID, panelOwner, subUIList)
end

-- Original source @HUDLayerController.lua, lines 212-238.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:ShowHudByID]
HUDLayerController.ShowHudByID = function(self, uiID, panelOwner, subUIList)
  local uiIns = self._uis[uiID]
  local uiHandle
  local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if baseHud:IsUseNewHudFramework() then
    return
  end
  if uiIns then
    if not hasdestroy(uiIns) and not uiIns:IsInShowState() then
      local curState = uiIns._curUIState
      uiIns:Show(false, true)
      return
    end
  elseif subUIList then
    uiHandle = Facade.UIManager:AsyncShowUICustomlized(uiID, subUIList)
  else
    uiHandle = Facade.UIManager:AsyncShowUI(uiID)
  end
  if uiHandle then
    uiHandle:AddPendingDo("SetPanelOwner", panelOwner)
  end
end

-- Original source @HUDLayerController.lua, lines 243-268.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:CreateHudByName]
HUDLayerController.CreateHudByName = function(self, hudName, panelOwner, subUIList)
  local uiID = self.GetUIIDByName(self._hudConfigs, hudName)
  uiID = uiID or self.GetUIIDByName(self._baseConfigs, hudName)
  if not uiID then
    return
  end
  local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if baseHud:IsUseNewHudFramework() then
    return
  end
  local uiIns = self._uis[uiID]
  local uiHandle
  if not uiIns then
    if subUIList then
      uiHandle = Facade.UIManager:AsyncShowUICustomlized(uiID, subUIList)
    else
      uiHandle = Facade.UIManager:AsyncShowUI(uiID)
    end
  end
  if uiHandle then
    uiHandle:AddPendingDo("SetPanelOwner", panelOwner)
  end
end

-- Original source @HUDLayerController.lua, lines 270-279.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:HideHudByName]
HUDLayerController.HideHudByName = function(self, hudName)
  for uiID, uiIns in pairs(self._uis) do
    if UITable[uiID].HUDName and UITable[uiID].HUDName == hudName then
      if not hasdestroy(uiIns) and not uiIns:IsInHideState() then
        uiIns:Hide(false, true)
      end
      break
    end
  end
end

-- Original source @HUDLayerController.lua, lines 281-288.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:DestroyHudByName]
HUDLayerController.DestroyHudByName = function(self, hudName)
  for uiID, uiIns in pairs(self._uis) do
    if UITable[uiID].HUDName and UITable[uiID].HUDName == hudName then
      self:RemoveUI(uiIns)
      break
    end
  end
end

-- Original source @HUDLayerController.lua, lines 290-297.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:GetHudByName]
HUDLayerController.GetHudByName = function(self, hudName)
  for uiID, uiIns in pairs(self._uis) do
    if UITable[uiID].HUDName and UITable[uiID].HUDName == hudName then
      return uiIns
    end
  end
  return nil
end

-- Original source @HUDLayerController.lua, lines 299-311.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:OnMovePanelToLayer]
HUDLayerController.OnMovePanelToLayer = function(self, hudName, targetLayer)
  local uiIns = self:GetHudByName(hudName)
  if uiIns then
    local uiSettings = uiIns:GetUISettings()
    if isvalid(uiIns) then
      Facade.UIManager:AddToFrameRoot(uiIns, uiSettings.ZOrderOffset, baseOrderToHudLayer[targetLayer])
    end
  end
end

-- Original source @HUDLayerController.lua, lines 313-316.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:PreSetHudSetting]
HUDLayerController.PreSetHudSetting = function(self, hudConfigs, baseConfigs)
  self._hudConfigs = hudConfigs
  self._baseConfigs = baseConfigs
end

-- Original source @HUDLayerController.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:ClearHUDBySettings]
HUDLayerController.ClearHUDBySettings = function(self, hudConfigs, baseConfigs)
  loginfo("ClearHUDBySettings")
end

-- Original source @HUDLayerController.lua, lines 322-354.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:GetAddRemoveDicts]
HUDLayerController.GetAddRemoveDicts = function(self, hudConfigs, baseConfigs)
  local needShowDict = {}
  if baseConfigs then
    for _, uiID in pairs(baseConfigs.HUDConfigIDs) do
      local hudName = UITable[uiID] and UITable[uiID].HUDName or nil
      if hudName then
        needShowDict[hudName] = uiID
      end
    end
  end
  if hudConfigs then
    for _, uiID in pairs(hudConfigs.HUDConfigIDs) do
      local hudName = UITable[uiID] and UITable[uiID].HUDName or nil
      if hudName then
        needShowDict[hudName] = uiID
      end
    end
  end
  local needRemoveDict = {}
  local needAddDict = {}
  for uiID, uiIns in pairs(self._uis) do
    if not needShowDict[UITable[uiID].HUDName] then
      table.insert(needRemoveDict, uiID)
    end
  end
  for uiName, uiID in pairs(needShowDict) do
    if not self._uis[uiID] then
      table.insert(needAddDict, uiID)
    end
  end
  return {needAddDict = needAddDict, needRemoveDict = needRemoveDict}
end

-- Original source @HUDLayerController.lua, lines 356-364.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:PreloadBySettings]
HUDLayerController.PreloadBySettings = function(self, hudConfigs, baseConfigs)
  local Dicts = self:GetAddRemoveDicts(hudConfigs, baseConfigs)
  for _, uiID in pairs(Dicts.needAddDict) do
    if not UITable[uiID].bCreateOnDemand then
      Facade.UIManager:AsyncLoadUIAsset(uiID)
    end
  end
end

-- Original source @HUDLayerController.lua, lines 366-384.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:RefreshBySettings]
HUDLayerController.RefreshBySettings = function(self, hudConfigs, baseConfigs)
  local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if baseHud:IsUseNewHudFramework() then
    return
  end
  self:PreSetHudSetting(hudConfigs, baseConfigs)
  local Dicts = self:GetAddRemoveDicts(hudConfigs, baseConfigs)
  for _, uiID in pairs(Dicts.needRemoveDict) do
    self:RemoveUIByID(uiID)
  end
  for _, uiID in pairs(Dicts.needAddDict) do
    if not UITable[uiID].bCreateOnDemand then
      Facade.UIManager:AsyncShowUI(uiID)
    end
  end
end

-- Original source @HUDLayerController.lua, lines 386-396.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.HUDLayerController][string:GetUIIDByName]
HUDLayerController.GetUIIDByName = function(hudConfigs, hudName)
  if not hudConfigs then
    return nil
  end
  for _, uiID in pairs(hudConfigs.HUDConfigIDs) do
    if UITable[uiID] and UITable[uiID].HUDName and UITable[uiID].HUDName == hudName then
      return uiID
    end
  end
  return nil
end

return HUDLayerController
