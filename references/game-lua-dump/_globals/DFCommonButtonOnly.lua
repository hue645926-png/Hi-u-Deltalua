-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonButtonOnly.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonButtonOnly = {}

-- Original source @DFCommonButtonOnly.lua, lines 4-8.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetStretchState].<upvalue:logerror>
DFCommonButtonOnly.DFCommonButtonOnly_SetStretchState = function(...)
  if not VersionUtil.IsShipping() then
    orilogerror(...)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 28-53.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:Ctor]
DFCommonButtonOnly.DFCommonButtonOnly_Ctor = function(self)
  if DFHD_LUA == 1 then
    self.wtCommonBtn = self:Wnd("DFCommonButton_PCOnly", UIWidgetBase)
  end
  if self.wtCommonBtn == nil then
    self.wtCommonBtn = self:Wnd("DFCommonButton", UIWidgetBase)
  end
  if self.wtCommonBtn then
    self.wtImgBg = self.wtCommonBtn:Wnd("ImageBackGround", UIWidgetBase)
    self.wtText = self.wtCommonBtn:Wnd("DFHorizontalBox_0", UIWidgetBase)
    if self.wtText == nil then
      self.wtText = self.wtCommonBtn:Wnd("DFHorizontalBox_926", UIWidgetBase)
    end
    self.wtBtnPanel = self.wtCommonBtn:Wnd("ButtonPanel", UIWidgetBase)
  end
  UIThemeUtil.CheckIfAutoApplyTheme(self.wtCommonBtn)
  self._manualCommonBtnLife = nil
end

-- Original source @DFCommonButtonOnly.lua, lines 56-59.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetCanbeFocusable]
DFCommonButtonOnly.DFCommonButtonOnly_SetCanbeFocusable = function(self, bInFocusable)
  self:SetCppValue("bIsFocusable", bInFocusable)
  self.wtCommonBtn.ButtonInternal:SetCppValue("IsFocusable", bInFocusable)
end

-- Original source @DFCommonButtonOnly.lua, lines 61-63.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetIsFocusable]
DFCommonButtonOnly.DFCommonButtonOnly_SetIsFocusable = function(self, bInFocusable)
  self.wtCommonBtn.ButtonInternal:SetIsFocusable(bInFocusable)
end

-- Original source @DFCommonButtonOnly.lua, lines 67-87.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:_GetKeyIconBox]
DFCommonButtonOnly.DFCommonButtonOnly_GetKeyIconBox = function(self)
  if self.wtKeyIconBox and not hasdestroy(self.wtKeyIconBox) then
    return self.wtKeyIconBox
  end
  self.wtKeyIconBox = nil
  if not self.wtCommonBtn or hasdestroy(self.wtCommonBtn) then
    return nil
  end
  local box = self.wtCommonBtn:Wnd("KeyIcon", HDKeyIconBox)
  if box and not hasdestroy(box) then
    self.wtKeyIconBox = box
    box:RemoveEvent("OnIconStateChanged")
    box:Event("OnIconStateChanged", self._OnIconStateChanged, self)
    return box
  end
  return nil
end

-- Original source @DFCommonButtonOnly.lua, lines 90-104.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetDisplayInputAction]
DFCommonButtonOnly.DFCommonButtonOnly_SetDisplayInputAction = function(self, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  bShowNoneKey = setdefault(bShowNoneKey, true)
  keyIconHeight = setdefault(keyIconHeight, 0)
  if DFHD_LUA == 1 then
    local keyIconBox = self:_GetKeyIconBox()
    if keyIconBox then
      keyIconBox:SetOnlyDisplayOnGamepad(bOnlyDisplayOnGamepad)
      keyIconBox:InitByDisplayInputActionName(displayInputAction, bShowNoneKey, keyIconHeight, true)
    else
      logerror("Cant find KeyIcon named [KeyIcon], Failed to DFCommonButtonOnly:SetDisplayInputAction(displayInputAction,bShowNoneKey, keyIconHeight)", " self:", self)
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 107-112.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetDisplayInputActionWithLongPress]
DFCommonButtonOnly.DFCommonButtonOnly_SetDisplayInputActionWithLongPress = function(self, actionHandle, caller, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  if DFHD_LUA == 1 then
    self:SetDisplayInputAction(displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
    self:SetLongPressBinding(actionHandle, caller, displayInputAction)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 115-121.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:_OnButtonStateChanged]
DFCommonButtonOnly.DFCommonButtonOnly_OnButtonStateChanged = function(self, inState)
  if IsHD() and self:_GetKeyIconBox() then
    self:_RefreshKeyIconVisibility()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 123-129.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:RemoveButtonStateChangedEvent]
DFCommonButtonOnly.DFCommonButtonOnly_RemoveButtonStateChangedEvent = function(self)
  if IsHD() and self.wtCommonBtn then
    self:RemoveEvent("OnButtonStateChanged")
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 131-133.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnInitExtraData]
DFCommonButtonOnly.DFCommonButtonOnly_OnInitExtraData = function(self, tabUIContentData)
  self.tabUIContentData = tabUIContentData
end

-- Original source @DFCommonButtonOnly.lua, lines 135-153.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnOpen]
DFCommonButtonOnly.DFCommonButtonOnly_OnOpen = function(self)
  if self.tabUIContentData then
    self.tabUIContentData:UpdateTabByLuaTabUIContent(self)
  end
  if IsHD() and self.wtCommonBtn then
    self:Event("OnButtonStateChanged", self._OnButtonStateChanged, self)
  end
  if IsHD() then
    self.wtKeyIconBox = nil
    local keyIconBox = self:_GetKeyIconBox()
    if keyIconBox then
      self._wantKeyIconVisible = true
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 156-163.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:Event]
DFCommonButtonOnly.DFCommonButtonOnly_Event = function(self, delegateName, fCallback, caller, ...)
  if self.wtCommonBtn then
    logframe("Start binding!!! DFCommonButtonOnly:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller, " self:", self)
    self.wtCommonBtn:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFCommonButton], Failed to DFCommonButtonOnly:Event(delegateName, fCallback, caller, ...)", " self:", self)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 174-186.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetStretchState]
DFCommonButtonOnly.DFCommonButtonOnly_SetStretchState__L174_186 = function(self, eStretchState)
  if self.wtCommonBtn then
    self._wtScaleBox = self.wtCommonBtn:Wnd("DFScaleBox_0", UIWidgetBase)
    if self._wtScaleBox then
      logframe("Start Removing!!! DFCommonButtonOnly:SetStretchState(eStretchState)", eStretchState, " self:", self)
      self._wtScaleBox:SetStretch(eStretchState)
    else
      logerror("Cant find _wtScaleBox , Failed to DFCommonButtonOnly:SetStretchState(eStretchState)", " self:", self)
    end
  else
    logerror("Cant find Btn named [DFCommonButton], Failed to DFCommonButtonOnly:SetStretchState(eStretchState)", " self:", self)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 188-204.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetMainTitle]
DFCommonButtonOnly.DFCommonButtonOnly_SetMainTitle = function(self, text)
  if text then
    self.btnMainTitle = text
    if self.BP_SetMainTitle then
      if type(text) ~= "table" then
        self:BP_SetMainTitle(text)
      end
    elseif self.wtCommonBtn and self.wtCommonBtn.SetMainTitleText4AllState then
      logframe("self.wtCommonBtn:SetMainTitleText4AllState(text)", text)
      self.wtCommonBtn:SetMainTitleText4AllState(text)
    else
      logerror("Cant find Btn named [DFCommonButton], Failed to DFCommonButtonOnly:SetMainTitleText4AllState(text)")
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 207-212.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetBtnEnable]
DFCommonButtonOnly.DFCommonButtonOnly_SetBtnEnable = function(self, bEnable)
  if self.wtCommonBtn and self.wtCommonBtn.SetIsEnabled then
    self.wtCommonBtn:SetIsEnabled(bEnable)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 214-221.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetIsLocked]
DFCommonButtonOnly.DFCommonButtonOnly_SetIsLocked = function(self, bLocked)
  if self.wtCommonBtn and self.wtCommonBtn.SetIsLocked ~= nil then
    logframe("self.wtCommonBtn:SetIsLocked(bLocked)", bLocked)
    self.wtCommonBtn:SetIsLocked(bLocked)
  else
    logerror("Cant find Btn named [DFCommonButtonOnly], Failed to DFCommonButtonOnly:SetIsLocked(bLocked)", bLocked)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 223-229.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:GetIsEnabled]
DFCommonButtonOnly.DFCommonButtonOnly_GetIsEnabled = function(self)
  if isvalid(self.wtCommonBtn) then
    return self.wtCommonBtn.bIsEnabled
  end
  return false
end

-- Original source @DFCommonButtonOnly.lua, lines 231-235.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetIsEnabled]
DFCommonButtonOnly.DFCommonButtonOnly_SetIsEnabled = function(self, bEnable)
  if isvalid(self.wtCommonBtn) and self.wtCommonBtn.SetIsEnabled then
    self.wtCommonBtn:SetIsEnabled(bEnable)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 237-241.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetIsEnabledStyle]
DFCommonButtonOnly.DFCommonButtonOnly_SetIsEnabledStyle = function(self, bEnableStyle)
  if isvalid(self.wtCommonBtn) and self.wtCommonBtn.SetIsEnabledStyle then
    self.wtCommonBtn:SetIsEnabledStyle(bEnableStyle)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 243-245.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:AsyncSetImageIconPathAllState]
DFCommonButtonOnly.DFCommonButtonOnly_AsyncSetImageIconPathAllState = function(self, imagePath, bAutoResize)
  return ResImageUtil.AsyncLoadImgObjByPath(imagePath, bAutoResize, self.SetImageIconAllState, self)
end

-- Original source @DFCommonButtonOnly.lua, lines 247-267.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetImageIconAllState]
DFCommonButtonOnly.DFCommonButtonOnly_SetImageIconAllState = function(self, imageAsset, bAutoResize)
  bAutoResize = setdefault(bAutoResize, true)
  if self.wtCommonBtn and imageAsset then
    local classname = LAI.GetObjectClassName(imageAsset)
    if classname == "PaperSprite" then
      self.wtCommonBtn:SetImageIconFromAtlasInterface4AllState(imageAsset, bAutoResize)
    elseif classname == "Texture2D" then
      self.wtCommonBtn:SetImageIcon4AllState(imageAsset, bAutoResize)
    else
      if isvalid(UIImage.IconWaitingObj) and LAI.GetObjectClassName(imageAsset) == "Texture2D" then
        self.wtCommonBtn:SetImageIcon4AllState(imageAsset, bAutoResize)
      end
      logbox("DFCommonButtonOnly:SetImageIconAllState 请检查资源格式是否正确———— classname:", classname, "imageAsset:", imageAsset, debug.traceback())
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 269-273.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetImageIconState]
DFCommonButtonOnly.DFCommonButtonOnly_SetImageIconState = function(self, paperSpriteRes, state)
  if self.wtCommonBtn then
    self.wtCommonBtn:SetImageIconFromAtlasInterface4ButtonState(paperSpriteRes, state, true)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 275-279.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetIsShowIcon]
DFCommonButtonOnly.DFCommonButtonOnly_SetIsShowIcon = function(self, bInShowIcon)
  if self.wtCommonBtn then
    self.wtCommonBtn:SetIsShowIcon(bInShowIcon)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 281-285.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:RemoveEvent]
DFCommonButtonOnly.DFCommonButtonOnly_RemoveEvent = function(self, event)
  if self.wtCommonBtn then
    self.wtCommonBtn:RemoveEvent(event)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 287-293.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetInfoRenderOpacity]
DFCommonButtonOnly.DFCommonButtonOnly_SetInfoRenderOpacity = function(self, Opacity)
  if self.wtCommonBtn and self.wtImgBg and self.wtText and self.wtBtnPanel then
    self.wtImgBg:SetRenderOpacity(Opacity)
    self.wtText:SetRenderOpacity(Opacity)
    self.wtBtnPanel:SetRenderOpacity(Opacity)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 295-318.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnClose]
DFCommonButtonOnly.DFCommonButtonOnly_OnClose = function(self)
  if IsHD() then
    if self.wtCommonBtn and not hasdestroy(self.wtCommonBtn) then
      self:RemoveEvent("OnButtonStateChanged")
    end
    if self.wtKeyIconBox then
      if not hasdestroy(self.wtKeyIconBox) then
        self.wtKeyIconBox:RemoveEvent("OnIconStateChanged")
      end
      self.wtKeyIconBox = nil
    end
    if self._wtNameSlot2 then
      Facade.UIManager:RemoveSubUIByParent(self, self._wtNameSlot2)
    end
    self._wtKeyIconBoxBySlot1 = nil
    self._wtKeyIconBoxBySlot2 = nil
    self._wtNameSlot1 = nil
    self._wtNameSlot2 = nil
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 320-324.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetPressedSoundName]
DFCommonButtonOnly.DFCommonButtonOnly_SetPressedSoundName = function(self, pressedSoundName)
  if self.wtCommonBtn.SetPressedSoundName then
    self.wtCommonBtn:SetPressedSoundName(pressedSoundName)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 326-330.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetHoveredSoundName]
DFCommonButtonOnly.DFCommonButtonOnly_SetHoveredSoundName = function(self, hoveredSoundName)
  if self.wtCommonBtn.SetHoveredSoundName then
    self.wtCommonBtn:SetHoveredSoundName(hoveredSoundName)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 332-336.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetV1S3ButtonStyle]
DFCommonButtonOnly.DFCommonButtonOnly_SetV1S3ButtonStyle = function(self, style)
  if self.wtCommonBtn then
    self.wtCommonBtn:SetStyle(style)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 338-345.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetV1S3SubTitle]
DFCommonButtonOnly.DFCommonButtonOnly_SetV1S3SubTitle = function(self, subTitle)
  if self.wtCommonBtn then
    self.wtTextBlockSub = self.wtCommonBtn:Wnd("TextBlockSub", UITextBlock)
    if self.wtTextBlockSub then
      self.wtTextBlockSub:SetText(subTitle)
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 347-354.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetV1S3TextIcon]
DFCommonButtonOnly.DFCommonButtonOnly_SetV1S3TextIcon = function(self, TextIconPath)
  if self.wtCommonBtn then
    self.wtTextIcon = self.wtCommonBtn:Wnd("TextIcon", UIImage)
    if self.wtTextIcon then
      self.wtTextIcon:AsyncSetImagePath(TextIconPath)
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 356-374.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnShowBegin]
DFCommonButtonOnly.DFCommonButtonOnly_OnShowBegin = function(self)
  if not self._manualCommonBtnLife then
    self:OnShowBeginCommonBtn()
  end
  if IsHD() and self:_GetKeyIconBox() then
    self:_RefreshKeyIconVisibility()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 376-380.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnShow]
DFCommonButtonOnly.DFCommonButtonOnly_OnShow = function(self)
  if self.wtCommonBtn and self.wtCommonBtn.OnShowBegin then
    self.wtCommonBtn:OnShow()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 382-386.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnHideBegin]
DFCommonButtonOnly.DFCommonButtonOnly_OnHideBegin = function(self)
  if not self._manualCommonBtnLife then
    self:OnHideBeginCommonBtn()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 388-392.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnHide]
DFCommonButtonOnly.DFCommonButtonOnly_OnHide = function(self)
  if self.wtCommonBtn and self.wtCommonBtn.OnShowBegin then
    self.wtCommonBtn:OnHide()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 394-398.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetPreciseTap]
DFCommonButtonOnly.DFCommonButtonOnly_SetPreciseTap = function(self)
  if self.wtCommonBtn and self.wtCommonBtn.ButtonInternal then
    self.wtCommonBtn.ButtonInternal:SetCppValue("TouchMethod", EButtonTouchMethod.PreciseTap)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 401-406.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:GetActivatedState]
DFCommonButtonOnly.DFCommonButtonOnly_GetActivatedState = function(self)
  if self.wtCommonBtn then
    return self.wtCommonBtn:GetActivatedState()
  end
  return false
end

-- Original source @DFCommonButtonOnly.lua, lines 408-416.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:GetKeyIconWidget]
DFCommonButtonOnly.DFCommonButtonOnly_GetKeyIconWidget = function(self)
  local _wtKeyIconBox
  if self.wtCommonBtn then
    _wtKeyIconBox = self.wtCommonBtn:Wnd("KeyIcon", HDKeyIconBox)
  end
  return _wtKeyIconBox
end

-- Original source @DFCommonButtonOnly.lua, lines 418-422.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:ButtonClick]
DFCommonButtonOnly.DFCommonButtonOnly_ButtonClick = function(self)
  if self.wtCommonBtn then
    self.wtCommonBtn:HandleClicked()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 425-451.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetLongPressBinding]
DFCommonButtonOnly.DFCommonButtonOnly_SetLongPressBinding = function(self, ActionHandle, caller, actionName)
  if not actionName then
    return
  end
  if ActionHandle then
    self._HoldInputHandle = ActionHandle
    local keyIconBox = self:_GetKeyIconBox()
    if keyIconBox then
      keyIconBox:BP_ShowHoldProgressBarTips(true)
      caller:AddHoldInputActionProgressedBinding(ActionHandle, self.OnConfirmBtnInLongPressing, self)
      caller:AddHoldInputActionReleaseBinding(ActionHandle, self.OnConfirmBtnLongPressFinished, self)
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 453-458.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnConfirmBtnInLongPressing]
DFCommonButtonOnly.DFCommonButtonOnly_OnConfirmBtnInLongPressing = function(self, Percent)
  local keyIconBox = self:_GetKeyIconBox()
  if keyIconBox then
    keyIconBox:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 460-465.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnConfirmBtnLongPressFinished]
DFCommonButtonOnly.DFCommonButtonOnly_OnConfirmBtnLongPressFinished = function(self)
  local keyIconBox = self:_GetKeyIconBox()
  if keyIconBox then
    keyIconBox:BP_UpdateProgressBar(0)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 467-476.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:ToggleKeyIconInputChangedEvent]
DFCommonButtonOnly.DFCommonButtonOnly_ToggleKeyIconInputChangedEvent = function(self, bOpenInputChangedEvent)
  if not IsHD() then
    return
  end
  local keyIconBox = self:_GetKeyIconBox()
  if keyIconBox then
    keyIconBox:_ToggleInputChangedEvent(bOpenInputChangedEvent)
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 479-494.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetKeyIconVisibility]
DFCommonButtonOnly.DFCommonButtonOnly_SetKeyIconVisibility = function(self, bShow)
  if not IsHD() then
    return
  end
  if self:_GetKeyIconBox() then
    if bShow then
      self._wantKeyIconVisible = true
    else
      self._wantKeyIconVisible = false
    end
    self:_RefreshKeyIconVisibility()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 497-501.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:_OnIconStateChanged]
DFCommonButtonOnly.DFCommonButtonOnly_OnIconStateChanged = function(self)
  if not self._refreshingIcon then
    self:_RefreshKeyIconVisibility()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 503-507.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetDeactivatedKeyIconIsHidden]
DFCommonButtonOnly.DFCommonButtonOnly_SetDeactivatedKeyIconIsHidden = function(self, bHidden)
  if DFHD_LUA == 1 then
    self._DeactivatedKeyIconIsHidden = bHidden
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 511-532.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:_RefreshKeyIconVisibility]
DFCommonButtonOnly.DFCommonButtonOnly_RefreshKeyIconVisibility = function(self)
  local keyIconBox = self:_GetKeyIconBox()
  if keyIconBox and self.wtCommonBtn and not hasdestroy(self.wtCommonBtn) then
    if self._wantKeyIconVisible and keyIconBox:AnyKeyIconVisible() then
      if self.wtCommonBtn.ButtonState < EButtonState.Deactivated then
        keyIconBox:SelfHitTestInvisible()
        self._refreshingIcon = true
        keyIconBox:SetKeyStyleEnable(true)
        self._refreshingIcon = false
      elseif self.wtCommonBtn.ButtonState ~= EButtonState.Disabled and not self._DeactivatedKeyIconIsHidden then
        keyIconBox:SelfHitTestInvisible()
        self._refreshingIcon = true
        keyIconBox:SetKeyStyleEnable(false)
        self._refreshingIcon = false
      else
        keyIconBox:Collapsed()
      end
    else
      keyIconBox:Collapsed()
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 535-561.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetDisplayInputActionBySlot2]
DFCommonButtonOnly.DFCommonButtonOnly_SetDisplayInputActionBySlot2 = function(self, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  bShowNoneKey = setdefault(bShowNoneKey, true)
  keyIconHeight = setdefault(keyIconHeight, 0)
  if DFHD_LUA == 1 then
    self._wtNameSlot2 = self.wtCommonBtn:Wnd("KeyIconSlot_2", UIWidgetBase)
    if not self._wtNameSlot2 then
      logerror("[DFCommonButtonOnly:SetDisplayInputActionBySlot] Cant find KeyIconSlot_2 ")
      return
    end
    local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.HDKeyIconBox, 1002)
    local uiIns = getfromweak(weakUIIns)
    if not uiIns then
      weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBox, self._wtNameSlot2, 1002)
      uiIns = getfromweak(weakUIIns)
    end
    if uiIns then
      uiIns:SetOnlyDisplayOnGamepad(bOnlyDisplayOnGamepad)
      uiIns:InitByDisplayInputActionName(displayInputAction, bShowNoneKey, keyIconHeight, true)
    else
      logerror("[DFCommonButtonOnly:SetDisplayInputActionBySlot] Cant find _wtKeyIconBoxBySlot2")
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 563-587.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetDisplayInputActionBySlot1]
DFCommonButtonOnly.DFCommonButtonOnly_SetDisplayInputActionBySlot1 = function(self, displayInputAction, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  bShowNoneKey = setdefault(bShowNoneKey, true)
  keyIconHeight = setdefault(keyIconHeight, 0)
  if DFHD_LUA == 1 then
    self._wtNameSlot1 = self.wtCommonBtn:Wnd("KeyIconSlot_1", UIWidgetBase)
    if not self._wtNameSlot1 then
      logerror("[DFCommonButtonOnly:SetDisplayInputActionBySlot] Cant find KeyIconSlot_1 ")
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
      logerror("[DFCommonButtonOnly:SetDisplayInputActionBySlot] Cant find _wtKeyIconBoxBySlot1")
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 589-599.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SwitchKeyIconBox2Visible]
DFCommonButtonOnly.DFCommonButtonOnly_SwitchKeyIconBox2Visible = function(self, bVisible)
  local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.HDKeyIconBox, 1002)
  local uiIns = getfromweak(weakUIIns)
  if uiIns then
    if bVisible then
      uiIns:SelfHitTestInvisible()
    else
      uiIns:Collapsed()
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 601-609.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SwitchKeyIconBox1Visible]
DFCommonButtonOnly.DFCommonButtonOnly_SwitchKeyIconBox1Visible = function(self, bVisible)
  if self._wtKeyIconBoxBySlot1 then
    if bVisible then
      self._wtKeyIconBoxBySlot1:SelfHitTestInvisible()
    else
      self._wtKeyIconBoxBySlot1:Collapsed()
    end
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 611-615.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnShowBeginCommonBtn]
DFCommonButtonOnly.DFCommonButtonOnly_OnShowBeginCommonBtn = function(self)
  if self.wtCommonBtn and self.wtCommonBtn.OnShowBegin then
    self.wtCommonBtn:OnShowBegin()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 617-621.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:OnHideBeginCommonBtn]
DFCommonButtonOnly.DFCommonButtonOnly_OnHideBeginCommonBtn = function(self)
  if self.wtCommonBtn and self.wtCommonBtn.OnShowBegin then
    self.wtCommonBtn:OnHideBegin()
  end
end

-- Original source @DFCommonButtonOnly.lua, lines 623-625.
-- First live path: PRIMARY._G[string:DFCommonButtonOnly][string:SetManualCommonBtnLife]
DFCommonButtonOnly.DFCommonButtonOnly_SetManualCommonBtnLife = function(self, bIsManual)
  self._manualCommonBtnLife = bIsManual
end

return DFCommonButtonOnly
