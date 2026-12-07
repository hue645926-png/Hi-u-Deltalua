-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonCheckButtonOnly.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonCheckButtonOnly = {}

-- Original source @DFCommonCheckButtonOnly.lua, lines 4-8.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetIsShowHighlight].<upvalue:logerror>
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetIsShowHighlight = function(...)
  if not VersionUtil.IsShipping() then
    orilogerror(...)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 26-50.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:Ctor]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_Ctor = function(self)
  if DFHD_LUA == 1 then
    self.wtCommonCheckBtn = self:Wnd("DFCommonCheckButton_PCOnly", UIWidgetBase)
  end
  if self.wtCommonCheckBtn == nil then
    self.wtCommonCheckBtn = self:Wnd("DFCommonCheckButton", UIWidgetBase)
  end
  self._wtReddotParent = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  if self.wtCommonCheckBtn then
    self._wtForGuide = self.wtCommonCheckBtn:Wnd("wtForGuide", UIWidgetBase)
  end
  self:Event("OnGetCanBeChecked", self.IsCanBeChecked, self)
  self:Event("OnCheckFailed", self._OnCheckFailed, self)
  self:Event("OnCheckedHovered", self._OnBtnItemHover, self)
  self:Event("OnUncheckedHovered", self._OnBtnItemHover, self)
  UIThemeUtil.CheckIfAutoApplyTheme(self.wtCommonCheckBtn)
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 52-54.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnInitExtraData]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnInitExtraData = function(self, tabUIContentData)
  self.tabUIContentData = tabUIContentData
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 56-68.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnOpen]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnOpen = function(self)
  if self.tabUIContentData then
    self.tabUIContentData:UpdateTabByLuaTabUIContent(self)
  end
  if IsHD() then
    self.wtKeyIconBox = self.wtCommonCheckBtn:Wnd("KeyIcon", HDKeyIconBox)
    if self.wtKeyIconBox then
      self.wtKeyIconBox:Event("OnIconStateChanged", self._OnIconStateChanged, self)
      self._wantKeyIconVisible = true
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 70-77.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:Event]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_Event = function(self, delegateName, fCallback, caller, ...)
  if self.wtCommonCheckBtn then
    logframe("Start binding!!! DFCommonCheckButtonOnly:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller, " self:", self)
    self.wtCommonCheckBtn:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonOnly:Event(delegateName, fCallback, caller, ...)", " self:", self)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 79-86.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:RemoveEvent]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_RemoveEvent = function(self, delegateName)
  if self.wtCommonCheckBtn then
    logframe("Start Removing!!! DFCommonCheckButtonOnly:RemoveEvent(delegateName)", delegateName, " self:", self)
    self.wtCommonCheckBtn:RemoveEvent(delegateName)
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonOnly:RemoveEvent(delegateName)", " self:", self)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 88-102.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetMainTitle]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetMainTitle = function(self, text)
  if text then
    self.btnMainTitle = text
    if self.BP_SetMainTitle then
      self:BP_SetMainTitle(text)
    elseif self.wtCommonCheckBtn then
      logframe("self.wtCommonCheckBtn:SetMainTitleText4AllState(text)", text)
      self.wtCommonCheckBtn:SetMainTitleText4AllState(text)
    else
      logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonOnly:SetMainTitleText4AllState(text)")
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 104-115.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetIsChecked]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetIsChecked = function(self, bChecked)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.ManuelSetCheckButtonState then
    logframe("self.wtCommonCheckBtn:SetIsChecked(bChecked)", bChecked)
    if bChecked then
      self.wtCommonCheckBtn:ManuelSetCheckButtonState(ECheckButtonState.Checked)
    else
      self.wtCommonCheckBtn:ManuelSetCheckButtonState(ECheckButtonState.Unchecked)
    end
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonOnly:SetIsChecked(bChecked)", bChecked)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 117-125.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:IsChecked]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_IsChecked = function(self)
  if self.wtCommonCheckBtn then
    logframe("self.wtCommonCheckBtn:IsChecked()", self.wtCommonCheckBtn:IsChecked())
    return self.wtCommonCheckBtn:IsChecked()
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonOnly:IsChecked()")
    return false
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 127-139.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetIsEnabledStyle]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetIsEnabledStyle = function(self, bEnableStyle)
  if self.wtCommonCheckBtn then
    self.wtCommonCheckBtn:SetIsEnabledStyle(bEnableStyle)
  end
  if IsHD() and self.wtKeyIconBox then
    self.wtKeyIconBox:SetKeyStyleEnable(bEnableStyle)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 141-149.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetIsLocked]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetIsLocked = function(self, bLocked)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.SetIsLocked ~= nil then
    logframe("self.wtCommonCheckBtn:SetIsLocked(bLocked)", bLocked)
    self.wtCommonCheckBtn:SetIsLocked(bLocked)
    self.wtCommonCheckBtn:SetIsEnabledStyle(not bLocked)
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonOnly:SetIsLocked(bLocked)", bLocked)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 151-158.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetIsShowHighlight]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetIsShowHighlight__L151_158 = function(self, bShowHighlight)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.SetIsShowHighlight ~= nil then
    logframe("self.wtCommonCheckBtn:SetIsShowHighlight(bShowHighlight)", bShowHighlight)
    self.wtCommonCheckBtn:SetIsShowHighlight(bShowHighlight)
  else
    logerror("Cant find Btn named [DFCommonCheckButton], Failed to DFCommonCheckButtonOnly:SetIsShowHighlight(bShowHighlight)", bShowHighlight)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 160-176.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:ShowReddot]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_ShowReddot = function(self, bShow)
  if bShow then
    if self._wtReddot == nil then
      self._wtReddot = Module.ReddotTrie:CreateReddotIns(self._wtReddotParent)
      self._wtReddot:SetPlaceMode(EReddotPlaceMode.RightTop)
      self._wtReddot:SetReddotVisible(true, EReddotType.Normal)
    else
      self._wtReddot:SetReddotVisible(true, EReddotType.Normal)
    end
  elseif self._wtReddot then
    self._wtReddot:DestroyReddotWidget()
    self._wtReddot = nil
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 178-180.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:GetReddotParent]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_GetReddotParent = function(self)
  return self._wtReddotParent
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 182-184.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:AsyncSetImageIconPathAllState]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_AsyncSetImageIconPathAllState = function(self, imagePath, bAutoResize)
  return ResImageUtil.AsyncLoadImgObjByPath(imagePath, bAutoResize, self.SetImageIconAllState, self)
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 186-206.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetImageIconAllState]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetImageIconAllState = function(self, imageAsset, bAutoResize)
  bAutoResize = setdefault(bAutoResize, true)
  if self.wtCommonCheckBtn and imageAsset then
    local classname = LAI.GetObjectClassName(imageAsset)
    if classname == "PaperSprite" then
      self.wtCommonCheckBtn:SetImageIconFromAtlasInterface4AllState(imageAsset, bAutoResize)
    elseif classname == "Texture2D" then
      self.wtCommonCheckBtn:SetImageIcon4AllState(imageAsset, bAutoResize)
    else
      if isvalid(UIImage.IconWaitingObj) and LAI.GetObjectClassName(imageAsset) == "Texture2D" then
        self.wtCommonCheckBtn:SetImageIcon4AllState(imageAsset, bAutoResize)
      end
      logbox("DFCommonCheckButtonOnly:SetImageIconAllState 请检查资源格式是否正确———— classname:", classname, "imageAsset:", imageAsset, debug.traceback())
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 208-212.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetImageIconState]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetImageIconState = function(self, paperSpriteRes, state)
  if self.wtCommonCheckBtn then
    self.wtCommonCheckBtn:SetImageIconFromAtlasInterface4ButtonState(paperSpriteRes, state, true)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 218-224.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetCanBeChecked]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetCanBeChecked = function(self, fConditionFunc, caller)
  if fConditionFunc then
    self._canBeCheckHandler = SafeCallBack(fConditionFunc, caller)
  else
    self._canBeCheckHandler = nil
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 227-235.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:IsCanBeChecked]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_IsCanBeChecked = function(self)
  if self._canBeCheckHandler then
    return self._canBeCheckHandler()
  end
  if self.wtCommonCheckBtn.bBPLockState then
    return false
  end
  return true
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 237-243.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetCheckFailedHandler]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetCheckFailedHandler = function(self, fHandler, caller)
  if fHandler then
    self._CheckFailedHandler = SafeCallBack(fHandler, caller)
  else
    self._CheckFailedHandler = nil
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 246-250.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:_OnCheckFailed]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnCheckFailed = function(self)
  if self._CheckFailedHandler then
    self._CheckFailedHandler()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 252-254.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnClose]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnClose = function(self)
  self:DestroyReddot()
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 256-266.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnShowBegin]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnShowBegin = function(self)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.OnShowBegin then
    self.wtCommonCheckBtn:OnShowBegin()
  end
  if IsHD() and self.wtKeyIconBox then
    self:_RefreshKeyIconVisibility()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 268-272.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnShow]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnShow = function(self)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.OnShowBegin then
    self.wtCommonCheckBtn:OnShow()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 274-278.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnHideBegin]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnHideBegin = function(self)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.OnShowBegin then
    self.wtCommonCheckBtn:OnHideBegin()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 280-284.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnHide]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnHide = function(self)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.OnShowBegin then
    self.wtCommonCheckBtn:OnHide()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 288-292.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SelfClick]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SelfClick = function(self)
  if IsHD() and self.wtCommonCheckBtn and self.wtCommonCheckBtn:IsVisible() then
    self.wtCommonCheckBtn:NavigationClick()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 295-310.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetDisplayInputAction]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetDisplayInputAction = function(self, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  if IsHD() then
    if not self.wtKeyIconBox then
      self.wtKeyIconBox = self.wtCommonCheckBtn:Wnd("KeyIcon", HDKeyIconBox)
    end
    if self.wtKeyIconBox then
      self.wtKeyIconBox:SetOnlyDisplayOnGamepad(bOnlyDisplayOnGamepad)
      self.wtKeyIconBox:InitByDisplayInputActionName(displayInputAction, bShowNoneKey, keyIconHeight, true)
    else
      logerror("Cant find KeyIcon named [KeyIcon], Failed to DFCommonButtonOnly:SetDisplayInputAction(displayInputAction,bShowNoneKey, keyIconHeight)", " self:", self)
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 313-318.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetDisplayInputActionWithLongPress]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetDisplayInputActionWithLongPress = function(self, actionHandle, caller, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  if IsHD() then
    self:SetDisplayInputAction(displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
    self:SetLongPressBinding(actionHandle, caller, displayInputAction)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 321-348.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetLongPressBinding]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetLongPressBinding = function(self, ActionHandle, caller, actionName)
  if not actionName then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local mapping = inputMonitor:GetBestKeyMappingForDisplayAction(actionName)
  if not mapping.bHold then
    if self.wtKeyIconBox then
      self.wtKeyIconBox:BP_ShowHoldProgressBarTips(false)
    end
    if self._HoldInputHandle ~= -1 then
      self:RemoveHoldInputActionBinding(self._HoldInputHandle)
      self._HoldInputHandle = nil
    end
    return
  end
  if ActionHandle then
    self._HoldInputHandle = ActionHandle
    if self.wtKeyIconBox then
      self.wtKeyIconBox:BP_ShowHoldProgressBarTips(true)
      caller:AddHoldInputActionProgressedBinding(ActionHandle, self.OnConfirmBtnInLongPressing, self)
      caller:AddHoldInputActionReleaseBinding(ActionHandle, self.OnConfirmBtnLongPressFinished, self)
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 350-374.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetDisplayInputActionBySlot1]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetDisplayInputActionBySlot1 = function(self, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  bShowNoneKey = setdefault(bShowNoneKey, true)
  keyIconHeight = setdefault(keyIconHeight, 0)
  if DFHD_LUA == 1 then
    self._wtNameSlot1 = self:Wnd("KeyIconSlot_1", UIWidgetBase)
    if not self._wtNameSlot1 then
      logerror("[DFCommonCheckButtonOnly:SetDisplayInputActionBySlot] Cant find KeyIconSlot_1 ")
      return
    end
    if not self._wtKeyIconBoxBySlot1 then
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBox, self._wtNameSlot1)
      self._wtKeyIconBoxBySlot1 = getfromweak(weakUIIns)
    end
    if self._wtKeyIconBoxBySlot1 then
      self._wtKeyIconBoxBySlot1:SetOnlyDisplayOnGamepad(bOnlyDisplayOnGamepad)
      self._wtKeyIconBoxBySlot1:InitByDisplayInputActionName(displayInputAction, bShowNoneKey, keyIconHeight, true)
    else
      logerror("[DFCommonCheckButtonOnly:SetDisplayInputActionBySlot] Cant find _wtKeyIconBoxBySlot1")
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 376-380.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnConfirmBtnInLongPressing]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnConfirmBtnInLongPressing = function(self, Percent)
  if self.wtKeyIconBox then
    self.wtKeyIconBox:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 382-386.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:OnConfirmBtnLongPressFinished]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnConfirmBtnLongPressFinished = function(self)
  if self.wtKeyIconBox then
    self.wtKeyIconBox:BP_UpdateProgressBar(0)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 388-392.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:_OnBtnItemHover]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnBtnItemHover = function(self)
  if self._fHoverCallbackIns then
    self._fHoverCallbackIns()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 394-396.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:BindHoverCallback]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_BindHoverCallback = function(self, fHoverCallbackIns)
  self._fHoverCallbackIns = fHoverCallbackIns
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 400-404.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:_OnIconStateChanged]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_OnIconStateChanged = function(self)
  if not self._refreshingIcon then
    self:_RefreshKeyIconVisibility()
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 408-435.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:_RefreshKeyIconVisibility]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_RefreshKeyIconVisibility = function(self)
  if self.wtKeyIconBox then
    if self._wantKeyIconVisible and self.wtKeyIconBox:AnyKeyIconVisible() then
      self.wtKeyIconBox:SelfHitTestInvisible()
    else
      self.wtKeyIconBox:Collapsed()
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 437-443.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetIsExpired]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetIsExpired = function(self, bIsExpired)
  if bIsExpired then
    self:SetPreIconStyle(true, "/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Time.Common_De_Time", FLinearColor(0.723055, 0.029557, 0.028426, 1))
  else
    self:SetPreIconStyle(false)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 445-469.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:AddReddot]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_AddReddot = function(self, reddotTrieRegItem)
  if reddotTrieRegItem then
    self._reddotInfo = {}
    if reddotTrieRegItem.bDynamicReddot then
      self._reddotInfo.reddot = Module.ReddotTrie:RegisterDynamicReddot(reddotTrieRegItem.observerType, reddotTrieRegItem.dynamicType, reddotTrieRegItem.fCheckFunc, reddotTrieRegItem.param, self._wtReddotParent, reddotTrieRegItem.styleParam)
      self._reddotInfo.isDynamic = true
      self._reddotInfo.observerType = reddotTrieRegItem.observerType
      self._reddotInfo.dynamicType = reddotTrieRegItem.dynamicType
    else
      self._reddotInfo.reddot = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(self._wtReddotParent, reddotTrieRegItem.reddotDataConfigWithStyleList)
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 471-479.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:DestroyReddot]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_DestroyReddot = function(self)
  if self._reddotInfo and self._reddotInfo.reddot then
    if self._reddotInfo.isDynamic then
      Module.ReddotTrie:UnRegisterDynamicReddot(self._reddotInfo.observerType, self._reddotInfo.dynamicType, self._reddotInfo.reddot)
    else
      Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddotInfo.reddot)
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 481-486.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:PlaySelectAnim]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_PlaySelectAnim = function(self, speed)
  speed = setdefault(speed, 1)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.UncheckedUpAni then
    self.wtCommonCheckBtn:GetCppInst():PlayAnimation(self.wtCommonCheckBtn.UncheckedUpAni, 0, 1, EUMGSequencePlayMode.Forward, speed, false)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 488-492.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:PlayUnselectAnim]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_PlayUnselectAnim = function(self)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.CheckedUpAni then
    self.wtCommonCheckBtn:GetCppInst():PlayAnimation(self.wtCommonCheckBtn.CheckedUpAni, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 495-506.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetTipIconStyle]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetTipIconStyle = function(self, bShowTipIcon, iconPath)
  if self.wtCommonCheckBtn and self.wtCommonCheckBtn.BP_SetIsLocked then
    self.wtCommonCheckBtn:BP_SetIsLocked(bShowTipIcon)
    if bShowTipIcon then
      local icon = self.wtCommonCheckBtn:Wnd("DFImage_Lock", UIImage)
      if icon and iconPath then
        icon:AsyncSetImagePath(iconPath, false)
        icon:SelfHitTestInvisible()
      end
    end
  end
end

-- Original source @DFCommonCheckButtonOnly.lua, lines 509-526.
-- First live path: PRIMARY._G[string:DFCommonCheckButtonOnly][string:SetPreIconStyle]
DFCommonCheckButtonOnly.DFCommonCheckButtonOnly_SetPreIconStyle = function(self, bShow, iconPath, colorAndOpacity)
  local wtLimitTimeImg = self.wtCommonCheckBtn:Wnd("DFImage_Time", UIImage)
  if not isvalid(wtLimitTimeImg) then
    logerror("DFCommonCheckButtonOnly:SetPreIconStyle --- wtLimitTimeImg is nil!!!")
    return
  end
  if bShow then
    if iconPath then
      wtLimitTimeImg:AsyncSetImagePath(iconPath, false)
      wtLimitTimeImg:SelfHitTestInvisible()
      wtLimitTimeImg:SetColorAndOpacity(colorAndOpacity or FLinearColor(1, 1, 1, 1))
    else
      logerror("DFCommonCheckButtonOnly:SetPreIconStyle --- iconPath is nil!!!")
    end
  else
    wtLimitTimeImg:Collapsed()
  end
end

return DFCommonCheckButtonOnly
