-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS
-- Debug sources: @HallSwitchMode_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallSwitchMode_OS = {}

-- Original source @HallSwitchMode_OS.lua, lines 43-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:_OnSwitchModeBtnClicked].<upvalue:_Logic>
HallSwitchMode_OS.OnSwitchModeBtnClicked = function()
  if not _LogicCache then
    _LogicCache = require("DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
  end
  return _LogicCache
end

-- Original source @HallSwitchMode_OS.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:_OnSwitchModeBtnClicked].<upvalue:_Tracker>
HallSwitchMode_OS.OnSwitchModeBtnClicked__L49_54 = function()
  if not _TrackerCache then
    _TrackerCache = require("DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS")
  end
  return _TrackerCache
end

-- Original source @HallSwitchMode_OS.lua, lines 57-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:CheckAndShowHintReddot].<upvalue:_IsV2FlowEnabled>
HallSwitchMode_OS.CheckAndShowHintReddot = function()
  if not REGION_OVERSEAS then
    return false
  end
  return _Logic().IsV2()
end

-- Original source @HallSwitchMode_OS.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:IsEntryEnabled]
HallSwitchMode_OS.IsEntryEnabled = function()
  return _IsV2FlowEnabled()
end

-- Original source @HallSwitchMode_OS.lua, lines 69-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:Ctor]
HallSwitchMode_OS.Ctor = function(self)
  loginfo("[HallSwitchMode_OS] Ctor")
  if IsBuildRegionCN() then
    self:Collapsed()
    self._bDisabledByRegion = true
    return
  end
  self._wtBtn = self:Wnd("DFButton", UIButton)
  if self._wtBtn then
    self._wtBtn:Event("OnClicked", self._OnSwitchModeBtnClicked, self)
  else
    logerror("[HallSwitchMode_OS] DFButton not found in WBP_Hall_SwitchMode_OS")
  end
  self._wtKeyIcon = self:Wnd("WBP_CommonKeyIconBox_C_0", UIWidgetBase)
  self._wtModeIcon = self:Wnd("DFImage_Icon_01", UIImage) or self:Wnd("DFImage_Icon", UIImage) or self:Wnd("DFImage_ModeIcon", UIImage)
  local wtModeText = self:Wnd("DFTextBlock_229", UITextBlock)
  if wtModeText then
    wtModeText:SetText(Module.IrisSafeHouse.Config.Loc.MobileModeHallBtn)
  end
  self._hInputAction = nil
  self._hHoldInputAction = nil
  self._inputActionName = nil
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self._RefreshVisibility, self)
  self:_RefreshVisibility()
end

-- Original source @HallSwitchMode_OS.lua, lines 126-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:_RefreshVisibility]
HallSwitchMode_OS.RefreshVisibility = function(self)
  if self._bDisabledByRegion then
    return
  end
  if not isvalid(self) then
    return
  end
  if not _IsV2FlowEnabled() then
    self:Collapsed()
    return
  end
  local curUIId = Facade.UIManager:GetCurrentStackUIId() or 0
  if _ALLOWED_STACK_UI_IDS[curUIId] then
    self:Visible()
    self:_RefreshSwitchModeIcon(curUIId)
    self:CheckAndShowHintReddot()
    local SideBarGamepad_OS = require("DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS")
    if SideBarGamepad_OS.TryRefreshActiveSwitchModeNav then
      SideBarGamepad_OS.TryRefreshActiveSwitchModeNav()
    end
  else
    self:Collapsed()
  end
end

-- Original source @HallSwitchMode_OS.lua, lines 154-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:_RefreshSwitchModeIcon]
HallSwitchMode_OS.RefreshSwitchModeIcon = function(self, curUIId)
  local idx = ModeLobbyLogic_OS.GetHallSwitchModeIconIndex(curUIId)
  if idx == nil then
    return
  end
  if not self._wtModeIcon then
    logwarning("[HallSwitchMode_OS] mode icon widget not found")
    return
  end
  local setMode = self.SetMode
  if not setMode or idx < 0 or idx >= setMode:Num() then
    logwarning("[HallSwitchMode_OS] SetMode array invalid, idx=", idx, "num=", setMode and setMode:Num() or "nil")
    return
  end
  local sprite = setMode:Get(idx)
  if not sprite then
    logwarning("[HallSwitchMode_OS] SetMode:Get(", idx, ") nil")
    return
  end
  local spritePath = FLuaHelper.SoftObjectPtrToString(sprite)
  if not spritePath or spritePath == "" then
    logwarning("[HallSwitchMode_OS] SetMode soft ptr empty, idx=", idx)
    return
  end
  self._wtModeIcon:AsyncSetImagePath(spritePath, false)
  self._wtModeIcon:Visible()
  ModeLobbyLogic_OS.LogModeIconDiag("HallSwitchModeIcon", "stackUIId=", curUIId, "setModeIdx=", idx, "spritePath=", spritePath)
end

-- Original source @HallSwitchMode_OS.lua, lines 190-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:GetGamepadNavWidget]
HallSwitchMode_OS.GetGamepadNavWidget = function(self)
  if self._bDisabledByRegion then
    return nil
  end
  if not self._wtBtn or hasdestroy(self._wtBtn) then
    return nil
  end
  if not self.IsVisible or not self:IsVisible() then
    return nil
  end
  if self.GetVisibility and self:GetVisibility() == ESlateVisibility.Collapsed then
    return nil
  end
  return self._wtBtn
end

-- Original source @HallSwitchMode_OS.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:RefreshFromHallVisible]
HallSwitchMode_OS.RefreshFromHallVisible = function(self)
  self:_RefreshVisibility()
end

-- Original source @HallSwitchMode_OS.lua, lines 214-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:_OnSwitchModeBtnClicked]
HallSwitchMode_OS.OnSwitchModeBtnClicked__L214_242 = function(self)
  if self._bDisabledByRegion then
    return
  end
  if not _IsV2FlowEnabled() then
    return
  end
  local curUIId = Facade.UIManager:GetCurrentStackUIId() or 0
  if not _ALLOWED_STACK_UI_IDS[curUIId] then
    loginfo("[HallSwitchMode_OS] switch mode trigger ignored, stack top not allowed:", curUIId)
    return
  end
  loginfo("[HallSwitchMode_OS] mode switch entry clicked")
  self:MarkHintConsumed()
  _Logic().SetModeSelectArrival("active")
  _Tracker().ReportMoreGameplayClicked()
  Module.IrisSafeHouse:ShowModeHallView()
end

-- Original source @HallSwitchMode_OS.lua, lines 251-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:BindInputAction]
HallSwitchMode_OS.BindInputAction = function(self, parentView, actionName)
  if self._bDisabledByRegion then
    return
  end
  if not _IsV2FlowEnabled() then
    return
  end
  if not parentView or not parentView.AddInputActionBinding then
    logerror("[HallSwitchMode_OS] BindInputAction: parentView invalid")
    return
  end
  if not actionName or actionName == "" then
    actionName = INPUT_ACTION_SWITCH_MODE
  end
  if not self._hInputAction then
    self._inputActionName = actionName
    self._hInputAction = parentView:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._OnSwitchModeBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
    loginfo("[HallSwitchMode_OS] BindInputAction:", actionName)
  end
  if not self._hHoldInputAction and parentView.AddHoldInputActionBinding then
    self._hHoldInputAction = parentView:AddHoldInputActionBinding(INPUT_ACTION_OS_SWITCH_MODE_GAMEPAD, self._OnSwitchModeBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
    loginfo("[HallSwitchMode_OS] BindHoldInputAction:", INPUT_ACTION_OS_SWITCH_MODE_GAMEPAD)
  end
  if self._wtKeyIcon and self._wtKeyIcon.InitByDisplayInputActionName then
    self._wtKeyIcon:InitByDisplayInputActionName(actionName, true, 0, true)
  end
end

-- Original source @HallSwitchMode_OS.lua, lines 292-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:UnbindInputAction]
HallSwitchMode_OS.UnbindInputAction = function(self, parentView)
  if not self._hInputAction and not self._hHoldInputAction then
    return
  end
  if parentView then
    if self._hInputAction and parentView.RemoveInputActionBinding then
      parentView:RemoveInputActionBinding(self._hInputAction)
    end
    if self._hHoldInputAction and parentView.RemoveHoldInputActionBinding then
      parentView:RemoveHoldInputActionBinding(self._hHoldInputAction)
    end
  end
  self._hInputAction = nil
  self._hHoldInputAction = nil
  self._inputActionName = nil
  loginfo("[HallSwitchMode_OS] UnbindInputAction")
end

-- Original source @HallSwitchMode_OS.lua, lines 334-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:_ShouldShowHintReddot]
HallSwitchMode_OS.ShouldShowHintReddot = function(self)
  if not Server.TipsRecordServer or not Server.TipsRecordServer.bIsInitFinished then
    return false
  end
  local keys = Server.TipsRecordServer.keys
  if Server.TipsRecordServer:GetBoolean(keys.Ma3SwitchModeHintConsumed) then
    return false
  end
  if not Module.Guide:IsNewPlayerGuideFinished() then
    return false
  end
  local count = Server.TipsRecordServer:GetNumber(keys.Ma3LoginCountAfterGuide) or 0
  return 2 <= count
end

-- Original source @HallSwitchMode_OS.lua, lines 353-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:CheckAndShowHintReddot]
HallSwitchMode_OS.CheckAndShowHintReddot__L353_361 = function(self)
  if self._bDisabledByRegion then
    return
  end
  if not _IsV2FlowEnabled() then
    return
  end
  if not self._wtBtn then
    return
  end
  if self:_ShouldShowHintReddot() then
    self:ShowHintReddot(true)
  end
end

-- Original source @HallSwitchMode_OS.lua, lines 363-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:ShowHintReddot]
HallSwitchMode_OS.ShowHintReddot = function(self, bShow)
  if not bShow then
    if self._reddotWidget and self._reddotWidget.SetReddotVisible then
      self._reddotWidget:SetReddotVisible(false)
    end
    return
  end
  if not self._reddotWidget and Module.ReddotTrie and Module.ReddotTrie.CreateReddotIns then
    self._reddotWidget = Module.ReddotTrie:CreateReddotIns(self._wtBtn, EReddotType.Strong, false, EReddotPlaceMode.RightTop)
  end
  if self._reddotWidget and self._reddotWidget.SetReddotVisible then
    self._reddotWidget:SetReddotVisible(true)
  end
end

-- Original source @HallSwitchMode_OS.lua, lines 385-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSwitchMode_OS][string:MarkHintConsumed]
HallSwitchMode_OS.MarkHintConsumed = function(self)
  if not Server.TipsRecordServer then
    return
  end
  local keys = Server.TipsRecordServer.keys
  if Server.TipsRecordServer:GetBoolean(keys.Ma3SwitchModeHintConsumed) then
    return
  end
  loginfo("[HallSwitchMode_OS] MarkHintConsumed")
  Server.TipsRecordServer:SetBoolean(keys.Ma3SwitchModeHintConsumed, true)
  self:ShowHintReddot(false)
end

return HallSwitchMode_OS
