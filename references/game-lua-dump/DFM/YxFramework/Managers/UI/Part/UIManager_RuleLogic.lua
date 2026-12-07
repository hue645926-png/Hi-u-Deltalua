-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic
-- Debug sources: @UIManager_RuleLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_RuleLogic = {}

-- Original source @UIManager_RuleLogic.lua, lines 23-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:Ctor]
UIManager_RuleLogic.Ctor = function(self)
  self._curLayerRuleChangeReason = ELayerRuleChangeReason.BusinessPending
  self:InitBinaryKey4Layer()
  self:AddLuaEvent(LuaGlobalEvents.evtShowLoading, self.OnLuaHandleProtoShowLoading, self)
  self:AddLuaEvent(LuaGlobalEvents.evtShowProtoWaitLoading, self.OnLuaHandleProtoShowLoading, self)
  self:AddLuaEvent(LuaGlobalEvents.evtDFIsConnectBHDChanged, self.OnLuaIsConnectBHDChanged, self)
  self:AddLuaEvent(LuaGlobalEvents.evtDFConnectBHDStageChanged, self.OnLuaConnectBHDStageChanged, self)
  self:AddLuaEvent(LuaGlobalEvents.evtDFHeartBeatStateChanged, self.OnLuaHeartBeatStateChanged, self)
  self._bInNetLoading = false
  self._recoveryLayerRuleChangeReason = nil
  self._recoveryBinaryKeyValue = nil
end

-- Original source @UIManager_RuleLogic.lua, lines 40-56.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:OnLuaIsConnectBHDChanged]
UIManager_RuleLogic.OnLuaIsConnectBHDChanged = function(self, bConnectBHD)
  if not bConnectBHD then
    if not self:IsAllLayerVisible() then
      self:ResetLayersToVisible(ELayerRuleChangeReason.ProcessSleeping)
      logwarning("[LayerVisible - BHD断线重连] OnLuaIsConnectBHDChanged, ResetLayersToVisible bConnectBHD", bConnectBHD)
    end
  else
    local sleepOnlyLayers = {
      EUILayer.BackRoot,
      EUILayer.Mask,
      EUILayer.Admin,
      EUILayer.Watermark
    }
    self:LayersOnly(sleepOnlyLayers, ELayerRuleChangeReason.ProcessSleeping)
    logwarning("[LayerVisible - BHD断线重连] OnLuaHeartBeatStateChanged, bDFHeartBeat", bConnectBHD)
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:OnLuaConnectBHDStageChanged]
UIManager_RuleLogic.OnLuaConnectBHDStageChanged = function(self, eDFConnectBHDState)
  loginfo("[LayerVisible - BHD断线重连] OnLuaConnectBHDStageChanged, 当前 eDFConnectBHDState", __DebugOnly_ConnectBHDStateName(eDFConnectBHDState))
end

-- Original source @UIManager_RuleLogic.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:OnLuaHeartBeatStateChanged]
UIManager_RuleLogic.OnLuaHeartBeatStateChanged = function(self, bDFHeartBeat)
  loginfo("[LayerVisible - BHD断线重连] OnLuaHeartBeatStateChanged, bDFHeartBeat", bDFHeartBeat)
end

-- Original source @UIManager_RuleLogic.lua, lines 66-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:InitBinaryKey4Layer]
UIManager_RuleLogic.InitBinaryKey4Layer = function(self)
  self.idx2LayerTypeInOrder = {}
  for _, layerType in pairs(EUILayer) do
    table.insert(self.idx2LayerTypeInOrder, layerType)
  end
  table.sort(self.idx2LayerTypeInOrder, function(a, b)
    return a < b
  end)
  local visibleBooleanList = {}
  local ownerDes = "[LayerVisible] "
  for _, layerType in ipairs(self.idx2LayerTypeInOrder) do
    table.insert(visibleBooleanList, true)
    ownerDes = ownerDes .. MapUILayer2Name[layerType] .. "|"
  end
  local digits = #self.idx2LayerTypeInOrder
  self.visibleBinaryKey = CreateBinaryKey(digits, visibleBooleanList, ownerDes)
  self.visibleBinaryKey:AddListener(self._OnBinaryKeyChanged, self)
end

-- Original source @UIManager_RuleLogic.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:Destroy]
UIManager_RuleLogic.Destroy = function(self)
  self:ReleaseBinaryKey4Layer()
  self._bInNetLoading = false
  self._recoveryLayerRuleChangeReason = nil
  self._recoveryBinaryKeyValue = nil
end

-- Original source @UIManager_RuleLogic.lua, lines 94-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:ReleaseBinaryKey4Layer]
UIManager_RuleLogic.ReleaseBinaryKey4Layer = function(self)
  if self.visibleBinaryKey then
    self.visibleBinaryKey:RemoveListener(self._OnBinaryKeyChanged, self)
    self.visibleBinaryKey:Destroy()
    self.visibleBinaryKey = nil
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:DumpLayerLogs]
UIManager_RuleLogic.DumpLayerLogs = function(self)
  if self.visibleBinaryKey then
    self.visibleBinaryKey:DumpBinaryInfo()
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 109-128.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:_ResetRuleOfLayers]
UIManager_RuleLogic.ResetRuleOfLayers = function(self, eLayerRuleChangeReason)
  logwarning("[LayerVisible] UIManager:_ResetRuleOfLayers()", __DebugOnly_LayerRuleChangeReasonName(eLayerRuleChangeReason))
  local preLayerRuleChangeReason = self._curLayerRuleChangeReason
  self:ResetLayersToVisible(eLayerRuleChangeReason)
  if preLayerRuleChangeReason == ELayerRuleChangeReason.ProtoWaiting and eLayerRuleChangeReason <= ELayerRuleChangeReason.ProtoWaiting and self._bInNetLoading then
    if UI_MANAGER_LAYER_PRIORITY_ENABLE == 1 then
      self._recoveryLayerRuleChangeReason = nil
      self._recoveryBinaryKeyValue = nil
      self._bInNetLoading = false
    elseif not VersionUtil.IsShipping() then
      logwarning("[LayerVisible *优先级体系* 恢复机制(未开启)]---------- _ResetRuleOfLayers, self._bInNetLoading 被高优先级操作打断, 【不恢复】", __DebugOnly_LayerRuleChangeReasonName(self._curLayerRuleChangeReason), self._bInNetLoading, self._recoveryBinaryKeyValue)
    end
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 133-152.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:IsAllLayerVisible]
UIManager_RuleLogic.IsAllLayerVisible = function(self)
  if self.visibleBinaryKey then
    local bAllVisible = self.visibleBinaryKey:CheckAllTrue()
    if bAllVisible then
      if self._curLayerRuleChangeReason ~= ELayerRuleChangeReason.None then
        if not VersionUtil.IsShipping() then
          logwarning("[LayerVisible] UIManager:IsAllLayerVisible() 层级已经全部显示 清理残留原因:", __DebugOnly_LayerRuleChangeReasonName(self._curLayerRuleChangeReason))
        end
        self:SetLayerRuleReason(ELayerRuleChangeReason.None)
      end
    elseif not VersionUtil.IsShipping() then
      logwarning("[LayerVisible] UIManager:IsAllLayerVisible() 发现层级未全部显示 残留原因, 检查合理性:", __DebugOnly_LayerRuleChangeReasonName(self._curLayerRuleChangeReason))
    end
    return bAllVisible
  else
    return false
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 157-168.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:SetLayerVisible]
UIManager_RuleLogic.SetLayerVisible = function(self, operaLayerType, bVisible, eLayerRuleChangeReason)
  eLayerRuleChangeReason = setdefault(eLayerRuleChangeReason, ELayerRuleChangeReason.BusinessPending)
  for idx, layerType in ipairs(self.idx2LayerTypeInOrder) do
    if operaLayerType == layerType then
      local bLoadDefault = false
      if self.visibleBinaryKey then
        self.visibleBinaryKey:UpdateBinaryKeyByIdx(idx, bVisible, eLayerRuleChangeReason, bLoadDefault)
      end
    end
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 172-199.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:LayersOnly]
UIManager_RuleLogic.LayersOnly = function(self, layerTypeList4Show, eLayerRuleChangeReason)
  eLayerRuleChangeReason = setdefault(eLayerRuleChangeReason, ELayerRuleChangeReason.BusinessPending)
  local mapLayer2bVisible = {}
  local logStr = ""
  for idx, layerType4Show in ipairs(layerTypeList4Show) do
    mapLayer2bVisible[layerType4Show] = true
    if MapUILayer2Name[layerType4Show] then
      logStr = logStr .. MapUILayer2Name[layerType4Show] .. "|"
    end
  end
  if not VersionUtil.IsShipping() then
    logwarning("[Low Memory Log]  UIManager:LayersOnly", eLayerRuleChangeReason, debug.traceback())
  end
  local visibleBooleanList = {}
  for idx, layerType in ipairs(self.idx2LayerTypeInOrder) do
    if mapLayer2bVisible[layerType] then
      visibleBooleanList[idx] = true
    else
      visibleBooleanList[idx] = false
    end
  end
  local bLoadDefault = false
  if self.visibleBinaryKey then
    self.visibleBinaryKey:UpdateBinaryKey(visibleBooleanList, eLayerRuleChangeReason, bLoadDefault)
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 201-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:ResetLayersToVisible]
UIManager_RuleLogic.ResetLayersToVisible = function(self, eLayerRuleChangeReason)
  eLayerRuleChangeReason = setdefault(eLayerRuleChangeReason, ELayerRuleChangeReason.BusinessPending)
  if self.visibleBinaryKey and not self:IsAllLayerVisible() then
    if not VersionUtil.IsShipping() then
      logwarning("[Low Memory Log]  UIManager:ResetLayersToVisible Try Reset", eLayerRuleChangeReason, debug.traceback())
    end
    local visibleBooleanList = {}
    for idx, layerType in ipairs(self.idx2LayerTypeInOrder) do
      visibleBooleanList[idx] = true
    end
    local bLoadDefault = true
    if self.visibleBinaryKey then
      self.visibleBinaryKey:UpdateBinaryKey(visibleBooleanList, eLayerRuleChangeReason, bLoadDefault)
    end
    self.Events.evtLayerBinaryKeyReset:Invoke()
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 220-226.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:GetLayerContainer]
UIManager_RuleLogic.GetLayerContainer = function(self, layerType)
  local viewportRootUI = self:_InternalGetFrameRoot()
  if self:IsFrameRootAvailable() then
    return viewportRootUI:GetFrameLayerContiner(layerType)
  end
  return nil
end

-- Original source @UIManager_RuleLogic.lua, lines 228-235.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:GetRootSafeZoneUIInst]
UIManager_RuleLogic.GetRootSafeZoneUIInst = function(self)
  local viewportRootUI = self:_InternalGetFrameRoot()
  if self:IsFrameRootAvailable() then
    return viewportRootUI:GetRootSafeZone()
  end
  return nil
end

-- Original source @UIManager_RuleLogic.lua, lines 240-248.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:_OnBinaryKeyChanged]
UIManager_RuleLogic.OnBinaryKeyChanged = function(self, binaryKey, eLayerRuleChangeReason, bLoadDefault)
  eLayerRuleChangeReason = setdefault(eLayerRuleChangeReason, ELayerRuleChangeReason.BusinessPending)
  if self:ShouldLayerRuleReasonCover(bLoadDefault, eLayerRuleChangeReason) then
    for idx, layerType in ipairs(self.idx2LayerTypeInOrder) do
      local bVisible = self.visibleBinaryKey and self.visibleBinaryKey:GetBool(idx) or false
      self:_DoSetLayerVisible(layerType, bVisible, eLayerRuleChangeReason)
    end
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 253-278.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:_DoSetLayerVisible]
UIManager_RuleLogic.DoSetLayerVisible = function(self, operaLayerType, bVisible, eLayerRuleChangeReason)
  local operaLayerRoot
  if operaLayerType == EUILayer.HUD then
    if isvalid(UE.BaseHUD) and isvalid(GetWorld()) then
      local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
      if isvalid(baseHud) and isvalid(baseHud.RootUI) then
        operaLayerRoot = baseHud.RootUI
      end
    end
  elseif operaLayerType == EUILayer.Sub then
    logwarning("[LayerVisible] EUILayer.Sub 子UI不可以批量设置显隐")
  else
    operaLayerRoot = self:GetLayerContainer(operaLayerType)
  end
  if operaLayerRoot and isvalid(operaLayerRoot) then
    if bVisible then
      operaLayerRoot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      operaLayerRoot:SetVisibility(ESlateVisibility.Hidden)
      logwarning("[LayerVisible] operaLayerRoot设置显隐", MapUILayer2Name[operaLayerType], bVisible)
    end
  else
    logwarning("[LayerVisible] operaLayerRoot 不存在，无法设置显隐", MapUILayer2Name[operaLayerType], bVisible)
  end
end

-- Original source @UIManager_RuleLogic.lua, lines 295-312.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:ShouldLayerRuleReasonCover]
UIManager_RuleLogic.ShouldLayerRuleReasonCover = function(self, bLoadDefault, eLayerRuleChangeReason)
  if eLayerRuleChangeReason <= self._curLayerRuleChangeReason then
    loginfo("[LayerVisible]---------- ShouldLayerRuleReasonCover, eLayerRuleChangeReason", __DebugOnly_LayerRuleChangeReasonName(eLayerRuleChangeReason), "bLoadDefault", bLoadDefault)
    if bLoadDefault then
      self:SetLayerRuleReason(ELayerRuleChangeReason.None)
    else
      self:SetLayerRuleReason(eLayerRuleChangeReason)
    end
    return true
  end
  if UI_MANAGER_LAYER_PRIORITY_ENABLE == 1 then
    logerror("[LayerVisible]---------- 当前层级操作无法被低优先级原因打断 ShouldLayerRuleReasonCover, eLayerRuleChangeReason", __DebugOnly_LayerRuleChangeReasonName(eLayerRuleChangeReason), "bLoadDefault", bLoadDefault)
    return false
  end
  logwarning("[LayerVisible *优先级体系* 恢复机制(未开启)]---------- 当前层级操作不应该被低优先级原因打断 ShouldLayerRuleReasonCover, eLayerRuleChangeReason", __DebugOnly_LayerRuleChangeReasonName(eLayerRuleChangeReason), "bVisible", bVisible)
  return true
end

-- Original source @UIManager_RuleLogic.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:SetLayerRuleReason]
UIManager_RuleLogic.SetLayerRuleReason = function(self, eLayerRuleChangeReason)
  self._curLayerRuleChangeReason = setdefault(eLayerRuleChangeReason, ELayerRuleChangeReason.None)
end

-- Original source @UIManager_RuleLogic.lua, lines 318-324.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:InitRuleCheckTimer]
UIManager_RuleLogic.InitRuleCheckTimer = function(self)
end

-- Original source @UIManager_RuleLogic.lua, lines 335-383.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_RuleLogic][string:OnLuaHandleProtoShowLoading]
UIManager_RuleLogic.OnLuaHandleProtoShowLoading = function(self, bNetLoading)
  if self._bInNetLoading == bNetLoading then
    if not VersionUtil.IsShipping() then
      logwarning("[LayerVisible *优先级体系* 恢复机制(未开启)]---------- OnLuaHandleProtoShowLoading, self._bInNetLoading 重复操作忽略当前", bNetLoading)
    end
    return
  end
  if bNetLoading then
    if self._curLayerRuleChangeReason ~= ELayerRuleChangeReason.None then
      self._recoveryLayerRuleChangeReason = self._curLayerRuleChangeReason
      self._recoveryBinaryKeyValue = self.visibleBinaryKey:GetBinaryKey()
      if UI_MANAGER_LAYER_PRIORITY_ENABLE == 1 then
        self:_ResetRuleOfLayers(ELayerRuleChangeReason.ProtoWaiting)
      elseif not VersionUtil.IsShipping() then
        logwarning("[LayerVisible *优先级体系* 恢复机制(未开启)]---------- OnLuaHandleProtoShowLoading, 需要缓存【待恢复】 eLayerRuleChangeReason bNetLoading", __DebugOnly_LayerRuleChangeReasonName(self._curLayerRuleChangeReason), bNetLoading, self._recoveryBinaryKeyValue)
      end
    end
  elseif self._recoveryLayerRuleChangeReason ~= nil and self._curLayerRuleChangeReason ~= self._recoveryLayerRuleChangeReason then
    if self._recoveryBinaryKeyValue and self.visibleBinaryKey then
      if UI_MANAGER_LAYER_PRIORITY_ENABLE == 1 then
        if self._curLayerRuleChangeReason == ELayerRuleChangeReason.ProtoWaiting or self._curLayerRuleChangeReason == ELayerRuleChangeReason.None then
          self._curLayerRuleChangeReason = ELayerRuleChangeReason.None
          local booleanList = self.visibleBinaryKey:BinaryKeyToBooleanList(self._recoveryBinaryKeyValue)
          self.visibleBinaryKey:UpdateBinaryKey(booleanList, self._recoveryLayerRuleChangeReason)
        end
      elseif not VersionUtil.IsShipping() then
        logwarning("[LayerVisible *优先级体系* 恢复机制(未开启)]---------- OnLuaHandleProtoShowLoading, 重连后缓存【已恢复】 eLayerRuleChangeReason bNetLoading", __DebugOnly_LayerRuleChangeReasonName(self._curLayerRuleChangeReason), bNetLoading, self._recoveryBinaryKeyValue)
      end
    end
    self._recoveryLayerRuleChangeReason = nil
    self._recoveryBinaryKeyValue = nil
  end
  self._bInNetLoading = bNetLoading
end

return UIManager_RuleLogic
