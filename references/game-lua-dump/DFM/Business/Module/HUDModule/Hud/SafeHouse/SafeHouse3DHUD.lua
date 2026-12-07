-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD
-- Debug sources: @SafeHouse3DHUD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeHouse3DHUD = {}

-- Original source @SafeHouse3DHUD.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnShowBegin].<upvalue:log>
SafeHouse3DHUD.OnShowBegin = function(...)
  loginfo("[SafeHouse3DHUD]", ...)
end

-- Original source @SafeHouse3DHUD.lua, lines 23-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:Ctor]
SafeHouse3DHUD.Ctor = function(self)
  self._wtHallBtn = self:Wnd("wtHallBtn", UIWidgetBase)
  self._wtBackBtn = self:Wnd("wtBackBtn", DFCommonButtonOnly)
  self._wtMossPanel = self:Wnd("WBP_Moss_Main_62", MossMainPanel)
  self._keyIconBoxText = self:Wnd("WBP_CommonKeyIconBoxText", HDKeyIconBoxText)
  self._keyIconBoxText_1 = self:Wnd("WBP_CommonKeyIconBoxText_1", HDKeyIconBoxText)
  if self._keyIconBoxText_1 then
    self._keyIconBoxText_1:Collapsed()
  end
  self._wtLogoImage = self:Wnd("DFImage_82", UIWidgetBase)
  if IsHD() then
    self._wtKeyItem_Back = self:Wnd("wtKeyItem_Back", UIWidgetBase)
    if self._wtKeyItem_Back then
      self._wtStartGameKeyIcon = self._wtKeyItem_Back:Wnd("WBP_CommonKeyIconBoxText", HDKeyIconBoxText)
    end
    self._wtKeyItem_Commercial = self:Wnd("wtKeyItem_Commercial", UIWidgetBase)
    if self._wtKeyItem_Commercial then
      self._wtKeyIconBox_Commercial = self._wtKeyItem_Commercial:Wnd("WBP_CommonKeyIconBoxText", HDKeyIconBoxText)
    end
    if self._keyIconBoxText then
      self._keyIconBoxText:SelfHitTestInvisible()
    end
    self:InitByHD()
  else
    self:InitByMobile()
    if self._keyIconBoxText then
      self._keyIconBoxText:Collapsed()
    end
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 60-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnOpen]
SafeHouse3DHUD.OnOpen = function(self)
  log("OnOpen")
  if not isvalid(self) or not iscppvalid(self) then
    logwarning("SafeHouse3DHUD:OnOpen():self invalid")
    return
  end
  if IsHD() then
    Module.IrisSafeHouse.Config.evtOnLeave3DSafeHouseActionBound:AddListener(self._OnLeave3DHouseActionBound, self)
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
    self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 76-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnClose]
SafeHouse3DHUD.OnClose = function(self)
  log("OnClose")
  if IsHD() then
    Module.IrisSafeHouse.Config.evtOnLeave3DSafeHouseActionBound:RemoveListener(self._OnLeave3DHouseActionBound, self)
    if self._OnNotifyInputTypeChangedHandle then
      UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
      self._OnNotifyInputTypeChangedHandle = nil
    end
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 90-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnShow]
SafeHouse3DHUD.OnShow = function(self)
  log("OnShow")
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnShow, self._OnMossPanelOnShow, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnHide, self._OnMossPanelOnHide, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossSwitchPanelOnShow, self._OnMossSwitchPanelOnShow, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossSwitchPanelOnHide, self._OnMossSwitchPanelOnHide, self)
  if IsHD() then
    if self._wtStartGameKeyIcon and iscppvalid(self._wtStartGameKeyIcon) then
      self._wtStartGameKeyIcon:SetGamepadDisplayActionData("Exit3DSafeHouse")
    end
    if Facade.ConfigManager:GetBoolean("MossCheckTransition", false) then
      Facade.ConfigManager:SetBoolean("MossCheckTransition", false)
      self:AddLuaEvent(LuaGlobalEvents.evtOnTransitionChanged, self._OnTransitionChanged, self)
    else
      Server.MossServer.Events.evtShowMoss:Invoke(true, true)
    end
  end
  if IsConsole() or IsHD() then
    self:AddLuaEvent(Module.Chat.Config.evtOnFrontChatMainPanelEnterPre, self._OnFrontChatMainPanelEnter, self)
    self:AddLuaEvent(Module.Chat.Config.evtOnFrontChatMainPanelExiting, self._OnFrontChatMainPanelExiting, self)
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 115-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnHide]
SafeHouse3DHUD.OnHide = function(self)
  log("OnHide")
  self:RemoveLuaEvent(Module.Moss.Config.evtMossPanelOnShow)
  self:RemoveLuaEvent(Module.Moss.Config.evtMossPanelOnHide)
  self:RemoveLuaEvent(Module.Moss.Config.evtMossSwitchPanelOnShow)
  self:RemoveLuaEvent(Module.Moss.Config.evtMossSwitchPanelOnHide)
  if IsConsole() or IsHD() then
    self:RemoveLuaEvent(LuaGlobalEvents.evtOnTransitionChanged)
    self:RemoveLuaEvent(Module.Chat.Config.evtOnFrontChatMainPanelEnterPre)
    self:RemoveLuaEvent(Module.Chat.Config.evtOnFrontChatMainPanelExiting)
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 128-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnShowBegin]
SafeHouse3DHUD.OnShowBegin__L128_142 = function(self)
  log("OnShowBegin")
  Module.Moss:SetInSafeHouse(true)
  if IsHD() then
    if not self._SafeHouse3DHUDLongPress then
      self:_OnLeave3DHouseActionBound(Module.IrisSafeHouse.Field:GetLeave3DSafeHouseHandler())
    end
    self:_InitLongPressKeyIcon()
  else
    Module.Moss:SetMossMainPanel(self._wtMossPanel)
    self._wtMossPanel:Show()
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 144-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnHideBegin]
SafeHouse3DHUD.OnHideBegin = function(self)
  log("OnHideBegin")
  Module.Moss:SetInSafeHouse(false)
  if IsHD() then
    Server.MossServer.Events.evtHideMoss:Invoke()
  end
  Module.Moss:SetMossMainPanel(nil)
end

-- Original source @SafeHouse3DHUD.lua, lines 153-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:InitByHD]
SafeHouse3DHUD.InitByHD = function(self)
  self._wtHallBtn:Collapsed()
  self._wtBackBtn:Collapsed()
  self._wtKeyItem_Back:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtKeyItem_Commercial:SetVisibility(ESlateVisibility.HitTestInvisible)
  if self._wtMossPanel then
    self._wtMossPanel:Collapsed()
    self._wtMossPanel:SetNotNeedInit(true)
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 164-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:InitByMobile]
SafeHouse3DHUD.InitByMobile = function(self)
  self._wtHallBtn:Visible()
  self._wtBackBtn:Visible()
  self._wtBackBtn:Event("OnClicked", self._OnBackBtnClicked, self)
end

-- Original source @SafeHouse3DHUD.lua, lines 171-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_HandleInputTypeChanged]
SafeHouse3DHUD.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if not isvalid(self) or not iscppvalid(self) then
    logwarning("SafeHouse3DHUD:_HandleInputTypeChanged():self invalid")
    return
  end
  if not isvalid(self._wtKeyIconBox_Commercial) or not iscppvalid(self._wtKeyIconBox_Commercial) then
    logwarning("SafeHouse3DHUD:_HandleInputTypeChanged():self._wtKeyIconBox_Commercial invalid")
    return
  end
  if not self._wtKeyIconBox_Commercial or not isvalid(self._wtKeyIconBox_Commercial) then
    logwarning("[SafeHouse3DHUD] _HandleInputTypeChanged: _wtKeyIconBox_Commercial is invalid, skip")
    return
  end
  if WidgetUtil.IsGamepad() then
    self._wtKeyIconBox_Commercial:SetKeyByActionAxisName("Mark", 0.0, true, -1, false)
  else
    self._wtKeyIconBox_Commercial:SetKeyByActionAxisName("Commercialization", 0.0, true, -1, false)
  end
  if Module.Moss:GetMossIsShowed() then
    if Module.Moss:GetMossSwitchIsShowed() then
      self:_BindMossKeyShort(true)
    else
      self:_BindMossKeyShort(false)
    end
    return
  end
  self:_BindChatKeyShort()
end

-- Original source @SafeHouse3DHUD.lua, lines 210-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_BindChatKeyShort]
SafeHouse3DHUD.BindChatKeyShort = function(self)
  log("_BindChatKeyShort")
  if WidgetUtil.IsGamepad() then
    if self._keyIconBoxText then
      self._keyIconBoxText:SelfHitTestInvisible()
      self._keyIconBoxText:SetGamepadDisplayActionData("HallChatEnter")
    end
  elseif self._keyIconBoxText then
    self._keyIconBoxText:Collapsed()
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 225-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnBackBtnClicked]
SafeHouse3DHUD.OnBackBtnClicked = function(self)
  log("_OnBackBtnClicked")
  Module.IrisSafeHouse:Leave3DSafeHouse(true)
end

-- Original source @SafeHouse3DHUD.lua, lines 231-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnMossPanelOnShow]
SafeHouse3DHUD.OnMossPanelOnShow = function(self)
  if DFHD_LUA == 0 then
    self._wtHallBtn:Collapsed()
  else
    Module.Chat:OnStackUIChatStateSwitch(UIName2ID.MossMainPanel, EStackAction.Push)
    UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "SafeHouse3DHUD", true, false)
    self:_BindMossKeyShort(false)
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 245-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnMossPanelOnHide]
SafeHouse3DHUD.OnMossPanelOnHide = function(self)
  if DFHD_LUA == 0 then
    self._wtHallBtn:Visible()
    local hudManager = UE.HUDStateManager.Get(GetWorld())
  else
    Module.Chat:OnStackUIChatStateSwitch(UIName2ID.MossMainPanel, EStackAction.Pop)
    UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "SafeHouse3DHUD", false, false)
    self:_BindChatKeyShort()
    if self._keyIconBoxText_1 then
      self._keyIconBoxText_1:Collapsed()
    end
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnMossSwitchPanelOnShow]
SafeHouse3DHUD.OnMossSwitchPanelOnShow = function(self)
  self:_BindMossKeyShort(true)
end

-- Original source @SafeHouse3DHUD.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnMossSwitchPanelOnHide]
SafeHouse3DHUD.OnMossSwitchPanelOnHide = function(self)
  self:_BindMossKeyShort(false)
end

-- Original source @SafeHouse3DHUD.lua, lines 270-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnFrontChatMainPanelEnter]
SafeHouse3DHUD.OnFrontChatMainPanelEnter = function(self)
  self._wtKeyItem_Commercial:SetVisibility(ESlateVisibility.Collapsed)
  self._keyIconBoxText:Collapsed()
  self._wtKeyItem_Back:SetVisibility(ESlateVisibility.Collapsed)
  self._wtLogoImage:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @SafeHouse3DHUD.lua, lines 277-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnFrontChatMainPanelExiting]
SafeHouse3DHUD.OnFrontChatMainPanelExiting = function(self)
  self._wtKeyItem_Commercial:SetVisibility(ESlateVisibility.HitTestInvisible)
  if IsHD() and WidgetUtil.IsGamepad() then
    self._keyIconBoxText:SelfHitTestInvisible()
  end
  self._wtKeyItem_Back:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtLogoImage:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @SafeHouse3DHUD.lua, lines 286-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_BindMossKeyShort]
SafeHouse3DHUD.BindMossKeyShort = function(self, bSwitchIsShow)
  if not IsHD() or not Module.Moss:GetMossIsShowed() then
    return
  end
  if not WidgetUtil.IsGamepad() then
    if self._keyIconBoxText then
      self._keyIconBoxText:Collapsed()
    end
    if self._keyIconBoxText_1 then
      self._keyIconBoxText_1:Collapsed()
    end
    return
  end
  if bSwitchIsShow then
    if self._keyIconBoxText then
      self._keyIconBoxText:SelfHitTestInvisible()
      self._keyIconBoxText:SetGamepadDisplayActionData("Back")
    end
    if self._keyIconBoxText_1 then
      self._keyIconBoxText_1:SelfHitTestInvisible()
      self._keyIconBoxText_1:SetGamepadDisplayActionData("SelectMossAI")
    end
  else
    if self._keyIconBoxText then
      self._keyIconBoxText:SelfHitTestInvisible()
      self._keyIconBoxText:SetGamepadDisplayActionData("CloseMoss")
    end
    if self._keyIconBoxText_1 then
      self._keyIconBoxText_1:SelfHitTestInvisible()
      self._keyIconBoxText_1:SetGamepadDisplayActionData("SwitchMossAI")
    end
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 321-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnLeave3DHouseActionBound]
SafeHouse3DHUD.OnLeave3DHouseActionBound = function(self, leave3DSafeHouseHandle)
  if not IsHD() then
    return
  end
  if leave3DSafeHouseHandle then
    self._SafeHouse3DHUDLongPress = leave3DSafeHouseHandle
    self:_InitLongPressKeyIcon()
  else
    self._bIsBoundLongPressKeyIcon = false
    self._SafeHouse3DHUDLongPress = nil
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 335-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_InitLongPressKeyIcon]
SafeHouse3DHUD.InitLongPressKeyIcon = function(self)
  if not IsHD() then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local mapping = inputMonitor:GetBestKeyMappingForDisplayAction("Exit3DSafeHouse")
  if mapping.bHold and not self._bIsBoundLongPressKeyIcon and self._SafeHouse3DHUDLongPress and self._wtStartGameKeyIcon and inputMonitor then
    self._wtStartGameKeyIcon:BP_ShowHoldProgressBarTipsOnGamepad(false, true, true)
    inputMonitor:AddHoldDisplayActionProgressedBinding(self._SafeHouse3DHUDLongPress, self._OnSafeHouse3DHUDLongPressing, self)
    inputMonitor:AddHoldDisplayActionReleaseBinding(self._SafeHouse3DHUDLongPress, self._OnSafeHouse3DHUDLongPressFinished, self)
    self._bIsBoundLongPressKeyIcon = true
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 351-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnSafeHouse3DHUDLongPressing]
SafeHouse3DHUD.OnSafeHouse3DHUDLongPressing = function(self, Percent)
  if not IsHD() then
    return
  end
  if self._wtStartGameKeyIcon then
    self._wtStartGameKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 361-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnSafeHouse3DHUDLongPressFinished]
SafeHouse3DHUD.OnSafeHouse3DHUDLongPressFinished = function(self)
  if not IsHD() then
    return
  end
  if self._wtStartGameKeyIcon then
    self._wtStartGameKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @SafeHouse3DHUD.lua, lines 372-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_OnTransitionChanged]
SafeHouse3DHUD.OnTransitionChanged = function(self, bEnter, reason)
  log("_OnTransitionChanged", bEnter, reason)
  if IsHD() and not bEnter then
    self:RemoveLuaEvent(LuaGlobalEvents.evtOnTransitionChanged)
    Server.MossServer.Events.evtShowMoss:Invoke(true, true)
  end
end

return SafeHouse3DHUD
