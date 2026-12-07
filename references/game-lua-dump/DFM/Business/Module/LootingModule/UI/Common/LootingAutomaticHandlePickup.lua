-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup
-- Debug sources: @LootingAutomaticHandlePickup.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingAutomaticHandlePickup = {}

-- Original source @LootingAutomaticHandlePickup.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:Ctor]
LootingAutomaticHandlePickup.Ctor = function(self)
  self._btn = self:Wnd("WBP_CommonButtonV2S2_37", DFCommonButtonOnly)
  self._btn:Event("OnClicked", self.FlipAutoLootingState, self)
  self._bBindAutoLootOrStop = nil
  self._refreshTimerHandle = nil
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 21-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:RefreshView]
LootingAutomaticHandlePickup.RefreshView = function(self, bForceCollapsed)
  bForceCollapsed = setdefault(bForceCollapsed, false)
  if self._refreshTimerHandle then
    Timer.CancelDelay(self._refreshTimerHandle)
    self._refreshTimerHandle = nil
  end
  local lootObjType = Server.LootingServer:GetCurrentInteractorType()
  local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
  if not bForceCollapsed and lootObjType and not Facade.GameFlowManager:IsInOBMode() and (IsConsole() or curInputType == EGPInputType.Gamepad and ItemOperaTool.IsAutoLootEnabled()) then
    self:SelfHitTestInvisible()
    if Module.Looting:IsInAutoLootState() then
      self:SwitchBindType(false)
    else
      self:SwitchBindType(true)
    end
  else
    self:Collapsed()
    self:SwitchBindType(nil)
  end
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 43-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:SwitchBindType]
LootingAutomaticHandlePickup.SwitchBindType = function(self, bBindAutoLootOrStop)
  if self._bBindAutoLootOrStop == bBindAutoLootOrStop then
    return
  end
  self._bBindAutoLootOrStop = bBindAutoLootOrStop
  self:RemoveDisplayInputActionBinding()
  self:RemoveLuaEvent(LuaGlobalEvents.evtServerShowTip)
  if self._bBindAutoLootOrStop == true then
    self._actionHandle = self:AddInputActionBinding("AutoLoot", EInputEvent.IE_Pressed, self.OnAutoLootBtnClicked, self, EDisplayInputActionPriority.UI_HUD)
    self._btn:SetDisplayInputActionWithLongPress(self._actionHandle, self, "AutoLoot", false, nil, true)
    self._btn:SetMainTitle(LootingConfig.Loc.AutoLoot)
  elseif self._bBindAutoLootOrStop == false then
    self._actionHandle = self:AddInputActionBinding("StopAutoLoot", EInputEvent.IE_Pressed, self.OnStopAutoLootBtnClicked, self, EDisplayInputActionPriority.UI_HUD)
    self._btn:SetDisplayInputActionWithLongPress(self._actionHandle, self, "StopAutoLoot", false, nil, true)
    self._btn:SetMainTitle(LootingConfig.Loc.StopAutoLoot)
    self:AddLuaEvent(LuaGlobalEvents.evtServerShowTip, self._OnServerShowTip, self)
  end
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:RemoveDisplayInputActionBinding]
LootingAutomaticHandlePickup.RemoveDisplayInputActionBinding = function(self)
  if self._actionHandle then
    self:RemoveInputActionBinding(self._actionHandle)
    self._actionHandle = nil
  end
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:OnAutoLootBtnClicked]
LootingAutomaticHandlePickup.OnAutoLootBtnClicked = function(self)
  self:PlayWidgetAnim(self.WBP_LootingAutomaticHandlePickup_in)
  Module.Looting:StartAutoLoot()
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:OnStopAutoLootBtnClicked]
LootingAutomaticHandlePickup.OnStopAutoLootBtnClicked = function(self)
  Module.Looting:StopAutoLoot()
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 84-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:FlipAutoLootingState]
LootingAutomaticHandlePickup.FlipAutoLootingState = function(self)
  if Module.Looting:IsInAutoLootState() then
    Module.Looting:StopAutoLoot()
  else
    Module.Looting:StartAutoLoot()
  end
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 93-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:_OnItemMove]
LootingAutomaticHandlePickup.OnItemMove = function(self, itemMoveInfo)
  if self._refreshTimerHandle == nil and itemMoveInfo then
    local lootObjType = Server.LootingServer:GetCurrentInteractorType()
    if lootObjType then
      self._refreshTimerHandle = Timer.DelayCall(0.5, self.RefreshView, self)
      return
    end
  end
end

-- Original source @LootingAutomaticHandlePickup.lua, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingAutomaticHandlePickup][string:_OnServerShowTip]
LootingAutomaticHandlePickup.OnServerShowTip = function(self, tip)
  if tip == LootingConfig.Loc.NotAllowedOperateInAutoLoot and not self:IsAnimationPlayingExactly(self.WBP_LootingAutomaticHandlePickup_in) then
    self:PlayWidgetAnim(self.WBP_LootingAutomaticHandlePickup_in)
  end
end

return LootingAutomaticHandlePickup
