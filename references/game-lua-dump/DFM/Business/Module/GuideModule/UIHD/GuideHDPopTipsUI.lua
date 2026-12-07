-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI
-- Debug sources: @GuideHDPopTipsUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideHDPopTipsUI = {}

-- Original source @GuideHDPopTipsUI.lua, lines 25-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_UpdateShow].<upvalue:log>
GuideHDPopTipsUI.UpdateShow = function(...)
  loginfo("[GuideHDPopTipsUI]", ...)
end

-- Original source @GuideHDPopTipsUI.lua, lines 26-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:PlayComplete].<upvalue:warn>
GuideHDPopTipsUI.PlayComplete = function(...)
  logwarning("[GuideHDPopTipsUI]", ...)
end

-- Original source @GuideHDPopTipsUI.lua, lines 27-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_AddTickTimer].<upvalue:err>
GuideHDPopTipsUI.AddTickTimer = function(...)
  logerror("[GuideHDPopTipsUI]", ...)
end

-- Original source @GuideHDPopTipsUI.lua, lines 29-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:Ctor]
GuideHDPopTipsUI.Ctor = function(self)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtContentImg = self:Wnd("wtContentImg", UIImage)
  self._wtMediaImage = self:Wnd("wtMediaImage", UIMediaImage)
  self._wtMediaImage1 = self:Wnd("wtMediaImage_1", UIMediaImage)
  self._wtDesc = self:Wnd("wtDesc", UITextBlock)
  self._wtCompleteText = self:Wnd("wtCompleteText", UITextBlock)
  self._wtPercent = self:Wnd("RadialImage_161", UIWidgetBase)
  self._wtNamedSlot = self:Wnd("wtNamedSlot", UIWidgetBase)
  self._wtTabSummary = self:Wnd("WBP_CommonKeyIconBoxText", HDKeyIconBoxText)
  self._wtTabSummary:Collapsed()
  self._DFBorder_0 = self:Wnd("WBP_CommonKeyIconBoxText", HDKeyIconBoxText):Wnd("DFBorder_0", UIWidgetBase)
  if self._DFBorder_0 then
    self._DFBorder_0:Collapsed()
  end
  self._actionNames = {}
  self._OnKeyChangedHandle = nil
  self._curMedia = nil
  self:Reset()
end

-- Original source @GuideHDPopTipsUI.lua, lines 55-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:Reset]
GuideHDPopTipsUI.Reset = function(self)
  self._showData = nil
  self._hActionGuideSkip = nil
  self._bSelfActive = false
  self._videoName = nil
  self._callbackOnEnd = nil
  self._bNoneKey = false
  self._type = 0
  self._beginPercentTime = 0
  self._totalTickTime = 0
  self._bWaitImgLoad = false
  self._actionNames = {}
  self:SetUseCompleteUIState(true)
end

-- Original source @GuideHDPopTipsUI.lua, lines 70-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:RecycleSelf]
GuideHDPopTipsUI.RecycleSelf = function(self)
  self:Hide()
  if self._bSelfActive then
    Module.Guide.Field:ReturnCacheSubUI(UIName2ID.GuideHDPopTipsUI, self)
    self._bSelfActive = false
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 78-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:OnOpen]
GuideHDPopTipsUI.OnOpen = function(self)
end

-- Original source @GuideHDPopTipsUI.lua, lines 81-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:OnClose]
GuideHDPopTipsUI.OnClose = function(self)
  self._bClose = true
  self:_RemoveTickTimer()
end

-- Original source @GuideHDPopTipsUI.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:SetData]
GuideHDPopTipsUI.SetData = function(self, showData)
  if not showData then
    return
  end
  self._showData = showData
  self._callbackOnEnd = showData.callbackOnEnd
end

-- Original source @GuideHDPopTipsUI.lua, lines 93-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:OnShowBegin]
GuideHDPopTipsUI.OnShowBegin = function(self)
  self:_StopMedia()
  self._bSelfActive = true
  self:_UpdateShow()
  self:_AddEvent()
  if self:IsAnimationPlayingExactly(self.Anima_loop) then
    self:StopWidgetAnim(self.Anima_loop)
  end
  self:_AddTickTimer()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Tutorial_Popup_Small)
  self:SetRenderOpacity(Module.Guide:GetGuideUIState(UIName2ID.GuideHDPopTipsUI) and 1 or 0)
  self:_PlayAudio()
  if IsHD() then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._handleInputTypeChanged, self))
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 121-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_handleInputTypeChanged]
GuideHDPopTipsUI.handleInputTypeChanged = function(self, inputType)
  if IsHD() then
    self:_UpdateShow()
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 128-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:OnHide]
GuideHDPopTipsUI.OnHide = function(self)
  self:_PauseTickTimer()
  self:_StopMedia()
  self:RemoveAllLuaEvent()
  self:_RemoveEvent()
  if IsHD() and self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:OnInitExtraData]
GuideHDPopTipsUI.OnInitExtraData = function(self, showData)
  self:SetData(showData)
end

-- Original source @GuideHDPopTipsUI.lua, lines 149-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_UpdateShow]
GuideHDPopTipsUI.UpdateShow__L149_243 = function(self)
  if self._showData.showType & GuideConfig.EPopWindowShowType.ProgressBar ~= 0 then
    self._type = 1
  else
    self._type = 0
  end
  self:SetType(self._type)
  self._wtMediaImage:SetVisibility(ESlateVisibility.Collapsed)
  self._wtMediaImage1:SetVisibility(ESlateVisibility.Collapsed)
  self._wtContentImg:SetVisibility(ESlateVisibility.Collapsed)
  if self._wtTabSummary then
    self._wtTabSummary:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._wtCompleteText:SetVisibility(ESlateVisibility.Collapsed)
  self._wtNamedSlot:SetVisibility(ESlateVisibility.Collapsed)
  if not self._showData then
    return
  end
  if not self._showData.descInfo then
    return
  end
  self._curMedia = self._showData.useMediaIndex == 1 and self._wtMediaImage1 or self._wtMediaImage
  local descInfo = self._showData.descInfo[1]
  if descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.Video then
    self._bWaitImgLoad = false
    local videoName = descInfo.exContentParams[1]
    log("GuidePopWindowUI show video ", videoName)
    self._curMedia:SetVisibility(ESlateVisibility.Visible)
    self._videoName = videoName
    self:_PlayMedia()
  elseif descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.SubWBP then
    local subWbpTable = GuideConfig.TableGuideWBPConfig[descInfo.exContentParams[1]]
    if subWbpTable then
      self._wtNamedSlot:SetVisibility(ESlateVisibility.Visible)
      local bpSoftClass = subWbpTable.WBPPath
      bpSoftClass = REGION_OVERSEAS and GuideUILogic.GetGuideSubWBPPath(subWbpTable) or bpSoftClass
      self:UseSlotAsChildBp(bpSoftClass)
    end
  else
    self._bWaitImgLoad = true
    self._wtContentImg:SetVisibility(ESlateVisibility.Collapsed)
    local descImage = FLuaHelper.SoftObjectPtrToString(descInfo.Image)
    
    local function OnImageLoadFinished(imageAsset, bAutoResize)
      if hasdestroy(self) then
        logwarning("GuidePopWindowUI img load finish but GuideHDPopTipsUI destroyed")
        return
      end
      if imageAsset then
        local classname = LAI.GetObjectClassName(imageAsset)
        if classname == "PaperSprite" then
          self._wtContentImg:SetBrushFromAtlasInterface(imageAsset, false)
          if bAutoResize then
            self._wtContentImg:SetBrushSize(imageAsset.BakedSourceDimension)
          end
        else
          self._wtContentImg:SetBrushFromTexture(imageAsset, false)
        end
        if self._bWaitImgLoad then
          self._wtContentImg:SetVisibility(ESlateVisibility.Visible)
        else
          logwarning("GuideHDPopWindowUI img finish load,but not show now", self._curIdx)
        end
      end
      self._bWaitImgLoad = false
    end
    
    ResImageUtil.StaticAsyncLoadImgObjByPath(descImage, true, OnImageLoadFinished)
  end
  self._wtTitle:SetText(descInfo.title)
  self._wtDesc:SetText(descInfo.descText)
  if descInfo.completeTextAndKey then
    self._wtCompleteText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:_UpdateKeyAndText()
  else
    self._wtCompleteText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtCompleteText:SetText(descInfo.completeText)
  end
  if self._showData.bNotShowCompleteUI then
    self:SetUseCompleteUIState(false)
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 246-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_UpdateKeyAndText]
GuideHDPopTipsUI.UpdateKeyAndText = function(self)
  if not self._showData or not self._showData.descInfo then
    return
  end
  local descInfo = self._showData.descInfo[1]
  if not descInfo.completeTextAndKey then
    return
  end
  local actionName = descInfo.completeTextAndKey.ActionName
  if string.isempty(actionName) then
    logerror("GuideHDPopTipsUI _UpdateKeyAndText actionName is empty, descInfo:", descInfo)
    return
  end
  local actionNames = StringUtil.StringSplit(actionName, "@")
  self._actionNames = actionNames
  local realText
  local keyTexts = {}
  for i, actionName in ipairs(actionNames) do
    local keyText = GuideLogic.ActionNam2RichIconText(actionName)
    keyTexts[i] = keyText
  end
  realText = StringUtil.SequentialFormat(descInfo.completeTextAndKey.LeftText, table.unpack(keyTexts))
  self._wtCompleteText:SetText(realText)
  if self._type == 1 then
    if (not descInfo.title or descInfo.title == "") and (not descInfo.descText or descInfo.descText == "") then
      self._wtTitle:SetText(realText)
      self._wtCompleteText:SetVisibility(ESlateVisibility.Collapsed)
    elseif not descInfo.descText or descInfo.descText == "" then
      self._wtDesc:SetText(realText)
      self._wtCompleteText:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 289-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_PlayMedia]
GuideHDPopTipsUI.PlayMedia = function(self)
  if not self._videoName then
    return
  end
  self._curMedia:Play(self._videoName)
end

-- Original source @GuideHDPopTipsUI.lua, lines 294-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_StopMedia]
GuideHDPopTipsUI.StopMedia = function(self)
  if not self._videoName then
    return
  end
  self._curMedia:StopMedia(true)
  self._videoName = nil
end

-- Original source @GuideHDPopTipsUI.lua, lines 300-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:PlayComplete]
GuideHDPopTipsUI.PlayComplete__L300_310 = function(self, callback)
  if callback then
    self._callbackOnEnd = callback
  end
  if hasdestroy(self) then
    warn("GuideHDPopTipsUI:PlayComplete has destroyed")
    return
  end
  self:PlayWidgetAnim(self.Anima_finash)
end

-- Original source @GuideHDPopTipsUI.lua, lines 312-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_OnCompletePlayed]
GuideHDPopTipsUI.OnCompletePlayed = function(self)
  if self._callbackOnEnd then
    self:_callbackOnEnd()
    self._callbackOnEnd = nil
    return
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 320-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:OnAnimFinished]
GuideHDPopTipsUI.OnAnimFinished = function(self, anim)
  if anim == self.Anima_in then
    self:PlayWidgetAnim(self.Anima_loop, 0)
  elseif anim == self.Anima_finash then
    self:_OnCompletePlayed()
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 328-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:SetUseCompleteUIState]
GuideHDPopTipsUI.SetUseCompleteUIState = function(self, bShowCompleteUI)
  if bShowCompleteUI then
    self:Wnd("DFImage_7", UIImage):SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:Wnd("DFImage_8", UIImage):SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self:Wnd("DFImage_7", UIImage):SetVisibility(ESlateVisibility.Collapsed)
    self:Wnd("DFImage_8", UIImage):SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 338-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_AddEvent]
GuideHDPopTipsUI.AddEvent = function(self)
  if not self._OnKeyChangedHandle then
    self._OnKeyChangedHandle = UDFHDKeySettingManager.Get(GetGameInstance()).NotifyKeyMappingChanged:Add(CreateCPlusCallBack(self._OnUpdateSettingTableRow, self))
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 344-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_OnUpdateSettingTableRow]
GuideHDPopTipsUI.OnUpdateSettingTableRow = function(self, actionOrAxisName)
  log("_OnUpdateSettingTableRow", actionOrAxisName)
  if table.contains(self._actionNames, actionOrAxisName or "") then
    self:_UpdateKeyAndText()
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 351-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_RemoveEvent]
GuideHDPopTipsUI.RemoveEvent = function(self)
  if self._OnKeyChangedHandle then
    UDFHDKeySettingManager.Get(GetGameInstance()).NotifyKeyMappingChanged:Remove(self._OnKeyChangedHandle)
    self._OnKeyChangedHandle = nil
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 358-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_AddTickTimer]
GuideHDPopTipsUI.AddTickTimer__L358_381 = function(self)
  log("_AddTickTimer", self._checkTimerHandle)
  if not self._showData then
    err("GuideHDPopTipsUI:_AddTickTimer, _showData is nil")
    return
  end
  local autoTime = self._showData.autoTime
  log("GuideHDPopTipsUI:_AddTickTimer, autoTime:", autoTime, self._type)
  if not (self._type == 1 and autoTime) or autoTime <= 0 then
    return
  end
  self._beginPercentTime = TimeUtil.GetCurrentTimeMillis()
  self._totalTickTime = self._showData.autoTime
  if self._checkTimerHandle then
    self._checkTimerHandle:Start()
    return
  end
  self._checkTimerHandle = Timer:NewIns(0.01, 0)
  self._checkTimerHandle:AddListener(self._UpdatePercent, self)
  self._checkTimerHandle:Start()
end

-- Original source @GuideHDPopTipsUI.lua, lines 383-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_PauseTickTimer]
GuideHDPopTipsUI.PauseTickTimer = function(self)
  log("_PauseTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Stop()
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 390-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_RemoveTickTimer]
GuideHDPopTipsUI.RemoveTickTimer = function(self)
  log("_RemoveTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Release()
    self._checkTimerHandle = nil
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 398-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_UpdatePercent]
GuideHDPopTipsUI.UpdatePercent = function(self)
  if self._beginPercentTime > 0 then
    local curTime = TimeUtil.GetCurrentTimeMillis()
    if curTime >= self._beginPercentTime + self._totalTickTime then
      self:_OnTimeEnd()
    end
    local percent = (curTime - self._beginPercentTime) / self._totalTickTime
    percent = math.min(1, percent)
    percent = math.max(0, percent)
    self._wtPercent:SetPercent(1 - percent)
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 412-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_OnTimeEnd]
GuideHDPopTipsUI.OnTimeEnd = function(self)
  self:_PauseTickTimer()
  if self._showData.autoTimeEndMethod == 1 then
    if self._callbackOnEnd then
      self:_callbackOnEnd()
      return
    end
    self:RecycleSelf()
  end
end

-- Original source @GuideHDPopTipsUI.lua, lines 423-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopTipsUI][string:_PlayAudio]
GuideHDPopTipsUI.PlayAudio = function(self)
  if not self._showData then
    return
  end
  local audioEvent = self._showData.audio
  if audioEvent then
    Facade.SoundManager:PlayGuideAudio(audioEvent)
  end
end

return GuideHDPopTipsUI
