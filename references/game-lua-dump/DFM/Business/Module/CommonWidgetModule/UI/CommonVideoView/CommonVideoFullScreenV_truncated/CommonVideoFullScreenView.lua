-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>
-- Debug sources: @CommonVideoFullScreenView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoFullScreenV_truncated = {}

-- Original source @CommonVideoFullScreenView.lua, lines 22-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:Ctor]
CommonVideoFullScreenV_truncated.Ctor = function(self)
  self._progressBar = self:Wnd("WBP_CommonVideoProgressBar", UIWidgetBase)
  self._mediaImage = self:Wnd("DFCommonMediaView", UIMediaImage)
  self._mediaImage:Collapsed()
  self._webMedia = self:Wnd("wt_WebMediaPlayer", UIWidgetBase)
  if self._webMedia then
    self._webMedia:Collapsed()
    self._webMedia.OnMediaPlayStatsReported:Clear()
    self._webMedia.OnMediaPlayStatsReported:Add(self.OnMediaPlayStatsReported, self)
  end
  self._returnBtn = self:Wnd("wtCommonButtonBack", DFButtonOnly)
  self._returnBtn:Event("OnClicked", self.OnCloseBtnClicked, self)
  self._returnBtn:Collapsed()
  self._skipBtn = self:Wnd("wt_SkipBtn", UIWidgetBase)
  self._skipBtn:Collapsed()
  if IsHD() then
    self._skipBtnHD = self:Wnd("Pan1_1", UIWidgetBase)
    self._skipBtnHD:Collapsed()
    self._skipBtnHDIcon = self:Wnd("WBP_CommonKeyIconBox_1", UIWidgetBase)
    self._skipBtnHDIcon:InitByDisplayInputActionName("JumpOver", true, 0, false)
  end
  self._webMediaSubtitles = self:Wnd("wt_subtitles", UIWidgetBase)
  self._webMediaSubtitles:Collapsed()
  self._webMediaCover = self:Wnd("wt_loadingCover", UIWidgetBase)
  self._webMediaCover:Collapsed()
  self._webMediaCoverImage = self:Wnd("DFImage_Bg", UIImage)
  self._bIsShowLoadingAnim = false
  self._cachedRowName = ""
  self._bNeedProgressBar = false
  self._cachedMediaPlayEndCallback = nil
  self._defaultShowSkipDelay = 0
  self._hideSkipBtnTime = 0
  self._bIsNeedSkipBtn = true
  self._bIsWebPlaying = false
  self._bAutoClose = true
end

-- Original source @CommonVideoFullScreenView.lua, lines 79-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnOpen]
CommonVideoFullScreenV_truncated.OnOpen = function(self)
  loginfo("CommonVideoFullScreenView:OnOpen()")
  if self._bIsWebPlaying then
    self._progressBar:StartPlay(self._cachedRowName)
  end
  self:StopWidgetAnim(self.Logo)
  if self._bIsShowLoadingAnim then
    self._webMediaCover:SelfHitTestInvisible()
    self._webMediaCoverImage:SetColorAndOpacity(FLinearColor.Black)
    if self._videoTexUrl ~= "" and self._videoTexUrl ~= "None" then
      ResImageUtil.AsyncLoadImgObjByPath(self._videoTexUrl, true, self.VideoTexLoadFinish, self)
    end
    self:PlayAnimation(self.Logo, 0.0, 100, EUMGSequencePlayMode.Forward, 1.0, false)
  end
  self:_Reset()
end

-- Original source @CommonVideoFullScreenView.lua, lines 101-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:_Reset]
CommonVideoFullScreenV_truncated.Reset = function(self)
  loginfo("CommonVideoFullScreenView:_Reset()")
  self.bWasSkip = nil
end

-- Original source @CommonVideoFullScreenView.lua, lines 107-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnShow]
CommonVideoFullScreenV_truncated.OnShow = function(self)
  loginfo("CommonVideoFullScreenView:OnShow()")
  self._webMediaSubtitles:Collapsed()
end

-- Original source @CommonVideoFullScreenView.lua, lines 124-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnInitExtraData]
CommonVideoFullScreenV_truncated.OnInitExtraData = function(self, rowName, needProgressBar, needSkipBtn, fOnMediaPlayEnd, caller, defaultShowSkipDelay, skipShowTime, bAutoClose, fGetVideoLength, fOnMediaPlayBegin)
  loginfo("CommonVideoFullScreenView:OnInitExtraData RowName = " .. rowName .. [[
   debug traceback: 
   ]] .. debug.traceback())
  loginfo("CommonVideoFullScreenView:OnInitExtraData", rowName, needProgressBar, needSkipBtn, fOnMediaPlayEnd, caller, defaultShowSkipDelay, skipShowTime, bAutoClose, fGetVideoLength, fOnMediaPlayBegin)
  local videoConfigData = Module.CommonWidget.Field:GetVideoConfigData(rowName)
  if not videoConfigData then
    logerror("CommonVideoFullScreenView:OnInitExtraData, videoConfigData is nil!!!")
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.VideoConfigError, rowName), 3)
    return
  end
  if caller then
    self._cachedMediaPlayEndCallback = CreateCallBack(fOnMediaPlayEnd, caller)
  else
    self._cachedMediaPlayEndCallback = fOnMediaPlayEnd
  end
  self._fOnMediaPlayBegin = fOnMediaPlayBegin
  if IsHD() then
    self._skipBtnHDIcon:BP_UpdateProgressBar(0)
  end
  if not self:_CheckDataValid(videoConfigData) then
    logerror("CommonVideoFullScreenView:OnInitExtraData, data is not valid!!!")
    Timer.DelayCall(0.1, self.OnMediaPlayEnd, self)
    return
  end
  if self._mediaImage and self._mediaImage.EnableCGMediaPlay and not self._mediaImage:EnableCGMediaPlay() then
    logerror("CommonVideoFullScreenView:OnInitExtraData, Device not allowed CG play!")
    Timer.DelayCall(0.1, self.OnMediaPlayEnd, self)
    return
  end
  bAutoClose = bAutoClose or true
  self:SetAutoClose(bAutoClose)
  self._cachedRowName = rowName
  self._bNeedProgressBar = needProgressBar
  self._defaultShowSkipDelay = defaultShowSkipDelay or 0
  self._hideSkipBtnTime = skipShowTime or 0
  if (not IsHD() and videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_Web or IsHD() and videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_PC_Web or videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_Both_Web) and not IsConsole() then
    if self._mediaImage then
      self._mediaImage:StopMedia(true)
      self._mediaImage:Collapsed()
    end
    self._webMedia:Visible()
    self._bIsWebPlaying = true
    if self._bNeedProgressBar then
      self._progressBar:Visible()
    else
      self._progressBar:Collapsed()
    end
    self:CheckSkipBtn(true)
    if self._webMedia and self._webMedia.OnMediaPlayEnd then
      self._webMedia.OnMediaPlayBegin:Clear()
      self._webMedia.OnMediaPlayBegin:Add(self.OnMediaPlayBegin, self)
      self._webMedia.OnMediaOpening:Clear()
      self._webMedia.OnMediaOpening:Add(self.OnMediaOpening, self)
    end
    logwarning("CommonVideoFullScreenView:OnInitExtraData, Play Media With Web MediaPlayer!", rowName)
    self._progressBar:InitView(true, self._videoTexPath, self._webMedia, needProgressBar, needSkipBtn, needProgressBar)
    self._progressBar:SwitchPanelState(VideoPanelState.READY)
    self._progressBar:StartPlay(tostring(rowName))
    if fGetVideoLength then
      fGetVideoLength(math.ceil(self._webMedia:GetTotalTime() / 1000))
    end
    return
  end
  self._bIsWebPlaying = false
  if self._webMedia then
    self._webMedia:StopMedia()
    self._webMedia:Collapsed()
  end
  self._webMediaCover:Collapsed()
  self._mediaImage:Visible()
  self._progressBar:InitView(true, self._videoTexPath, self._mediaImage, needProgressBar, needSkipBtn, needProgressBar)
  self._returnBtn:Collapsed()
  if self._mediaImage and self._mediaImage.OnMediaPlayEnd then
    self._mediaImage.OnMediaPlayBegin:Clear()
    self._mediaImage.OnMediaPlayBegin:Add(self.OnMediaPlayBegin, self)
  end
  local ret = CommonVideoLogic.CheckMeidaFileExist(self._videoUrl)
  local pufferRet = UDFCommonMediaView.CheckPufferFileUsable(rowName, self._videoUrl)
  if ret and pufferRet then
    if not needProgressBar then
      self._progressBar:Collapsed()
    end
    self._progressBar:StartPlay(rowName)
    if fGetVideoLength then
      fGetVideoLength(math.ceil(self._mediaImage:GetTotalTime() / 1000))
    end
    self:CheckSkipBtn(needSkipBtn)
    return
  else
    logerror("CommonVideoFullScreenView:OnInitExtraData, meida file not exist!!!", self._videoUrl)
  end
  self:CheckSkipBtn(needSkipBtn)
  if IsHD() or IsInEditor() then
    self._progressBar:SwitchPanelState(VideoPanelState.DOWNLOAD_FAILED)
    Timer.DelayCall(0.02, function()
      self:OnMediaPlayEnd(true)
    end)
    return
  end
  self:_CheckPufferResDownload()
  self._progressBar:Visible()
end

-- Original source @CommonVideoFullScreenView.lua, lines 299-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:CheckSkipBtn]
CommonVideoFullScreenV_truncated.CheckSkipBtn = function(self, bNeedSkipBtn)
  self._bIsNeedSkipBtn = bNeedSkipBtn
  if bNeedSkipBtn then
    if self._defaultShowSkipDelay and self._defaultShowSkipDelay > 0 and IsHD() then
      self._skipBtnHD:Collapsed()
    end
    self._showSkipBtnDelayHandle = Timer.DelayCall(self._defaultShowSkipDelay, function(self)
      self:ShowSkipButton()
      self:AddMouseButtonDownEvent()
      if IsHD() then
        self:BindSkipBtnPress()
      else
        self:BindSkipBtnClick()
      end
    end, self)
  elseif IsHD() then
    self._skipBtnHD:Collapsed()
  else
    self._skipBtn:Collapsed()
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 326-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnClose]
CommonVideoFullScreenV_truncated.OnClose = function(self)
  loginfo("CommonVideoFullScreenView:OnClose")
  Timer.CancelDelay(self._hideSkipBtnDelayHandle)
  Timer.CancelDelay(self._showSkipBtnDelayHandle)
  self:RemoveBtnActions()
  self:RemoveMouseButtonDownEvent()
  self:ClearUpdateBtnProgressTimer()
  if self._fOnCloseOrRecycleCallBack then
    self._fOnCloseOrRecycleCallBack(self)
    self._fOnCloseOrRecycleCallBack = nil
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 340-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnDeactivate]
CommonVideoFullScreenV_truncated.OnDeactivate = function(self)
  loginfo("CommonVideoFullScreenView:OnDeactivate")
  Timer.CancelDelay(self._hideSkipBtnDelayHandle)
  Timer.CancelDelay(self._showSkipBtnDelayHandle)
  self:RemoveBtnActions()
  self:RemoveMouseButtonDownEvent()
  self:ClearUpdateBtnProgressTimer()
  if self._fOnCloseOrRecycleCallBack then
    self._fOnCloseOrRecycleCallBack(self)
    self._fOnCloseOrRecycleCallBack = nil
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 353-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:VideoTexLoadFinish]
CommonVideoFullScreenV_truncated.VideoTexLoadFinish = function(self, imageAsset, bAutoResize)
  loginfo("CommonVideoFullScreenView:VideoTexLoadFinish", imageAsset, bAutoResize)
  if isvalid(self._webMediaCoverImage) then
    self._webMediaCoverImage:SetBrushFromTexture(imageAsset, bAutoResize)
    self._webMediaCoverImage:SetColorAndOpacity(FLinearColor.White)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 361-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnNavBack]
CommonVideoFullScreenV_truncated.OnNavBack = function(self)
  loginfo("CommonVideoComponent:OnNavBack()")
  return true
end

-- Original source @CommonVideoFullScreenView.lua, lines 367-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:AddPlayEndCallback]
CommonVideoFullScreenV_truncated.AddPlayEndCallback = function(self, fPlayEndCallback)
  self._fPlayEndCallback = fPlayEndCallback
end

-- Original source @CommonVideoFullScreenView.lua, lines 371-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:AddCloseOrRecycleCallback]
CommonVideoFullScreenV_truncated.AddCloseOrRecycleCallback = function(self, fOnCloseOrRecycleCallback)
  self._fOnCloseOrRecycleCallBack = fOnCloseOrRecycleCallback
end

-- Original source @CommonVideoFullScreenView.lua, lines 375-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:SetHideSkipTime]
CommonVideoFullScreenV_truncated.SetHideSkipTime = function(self, hideSkipBtnTime)
  loginfo("CommonVideoFullScreenView:SetHideSkipTime", hideSkipBtnTime)
  self._hideSkipBtnTime = hideSkipBtnTime
end

-- Original source @CommonVideoFullScreenView.lua, lines 380-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:SetAutoClose]
CommonVideoFullScreenV_truncated.SetAutoClose = function(self, bAutoClose)
  loginfo("CommonVideoFullScreenView:SetAutoClose", bAutoClose)
  self._bAutoClose = bAutoClose
end

-- Original source @CommonVideoFullScreenView.lua, lines 385-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:PlayWithCommonMediaView]
CommonVideoFullScreenV_truncated.PlayWithCommonMediaView = function(self, mediaName, canBeSkip, showSkipBtnTime, hideSkipBtnTime, fPlayEndCallback)
  loginfo("CommonVideoFullScreenView:PlayWithCommonMediaView", mediaName)
  self._mediaImage:SelfHitTestInvisible()
  self._mediaImage.OnMediaPlayEnd:Clear()
  self._mediaImage.OnMediaPlayEnd:Add(self.OnMediaPlayEnd, self)
  self._mediaImage.OnMediaPlayBegin:Clear()
  self._mediaImage.OnMediaPlayBegin:Add(self.OnMediaPlayBegin, self)
  self._mediaImage:Play(mediaName)
  self:HideProgressBar()
  self:SetHideSkipTime(hideSkipBtnTime)
  self:AddPlayEndCallback(fPlayEndCallback)
  self:SetAutoClose(false)
  self._bIsNeedSkipBtn = canBeSkip
  if canBeSkip and showSkipBtnTime then
    self._showSkipBtnDelayHandle = Timer.DelayCall(showSkipBtnTime, function(self)
      self:ShowSkipButton()
      self:AddMouseButtonDownEvent()
      if IsHD() then
        self:BindSkipBtnPress()
      else
        self:BindSkipBtnClick()
      end
    end, self)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 414-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:StopMedia]
CommonVideoFullScreenV_truncated.StopMedia = function(self, bIsSkip)
  logwarning("CommonVideoFullScreenView:StopMedia()", self._videoUrl, bIsSkip)
  self.bWasSkip = bIsSkip
  if self._webMedia and isvalid(self._webMedia) then
    self._webMedia:StopMedia()
  end
  if self._mediaImage and isvalid(self._mediaImage) then
    self._mediaImage:StopMedia()
  end
  self:OnMediaPlayEnd(bIsSkip)
end

-- Original source @CommonVideoFullScreenView.lua, lines 431-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:HideProgressBar]
CommonVideoFullScreenV_truncated.HideProgressBar = function(self)
  loginfo("CommonVideoFullScreenView:HideProgressBar")
  if self._progressBar then
    self._progressBar:Collapsed()
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 438-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:ShowSkipButton]
CommonVideoFullScreenV_truncated.ShowSkipButton = function(self)
  if not self._bIsNeedSkipBtn then
    return
  end
  loginfo("CommonVideoFullScreenView:ShowSkipButton")
  if IsHD() and self._skipBtnHD:IsVisible() or not IsHD() and self._skipBtn:IsVisible() then
    return
  end
  if IsHD() then
    self:ClearUpdateBtnProgressTimer()
    self._skipBtnHDIcon:BP_UpdateProgressBar(0)
  end
  self:PlayWidgetAnim(self.SkipBtnShow)
  if IsHD() then
    self._skipBtnHD:SelfHitTestInvisible()
    self:BindSkipBtnPress()
  else
    self._skipBtn:SelfHitTestInvisible()
  end
  self:RefreshHideSkipBtnDelayHandle()
end

-- Original source @CommonVideoFullScreenView.lua, lines 465-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:RefreshHideSkipBtnDelayHandle]
CommonVideoFullScreenV_truncated.RefreshHideSkipBtnDelayHandle = function(self)
  loginfo("CommonVideoFullScreenView:RefreshHideSkipBtnDelayHandle")
  Timer.CancelDelay(self._hideSkipBtnDelayHandle)
  if self._hideSkipBtnTime and self._hideSkipBtnTime ~= 0 then
    self._hideSkipBtnDelayHandle = Timer.DelayCall(self._hideSkipBtnTime, self.HideSkipButton, self)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 473-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:HideSkipButton]
CommonVideoFullScreenV_truncated.HideSkipButton = function(self)
  loginfo("CommonVideoFullScreenView:HideSkipButton")
  self:PlayWidgetAnim(self.SkipBtnHide)
  if IsHD() then
    self:BindAnyKeyPress()
    self:ClearUpdateBtnProgressTimer()
    self._skipBtnHDIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 483-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:BindSkipBtnPress]
CommonVideoFullScreenV_truncated.BindSkipBtnPress = function(self)
  if self._skipBtnPressHandle then
    self:RemoveInputActionBinding(self._skipBtnPressHandle)
    self._skipBtnPressHandle = nil
  end
  self._skipBtnPressHandle = self:AddInputActionBinding("JumpOver", EInputEvent.IE_Pressed, self.OnSkipBtnPressed, self, EDisplayInputActionPriority.UI_Pop)
end

-- Original source @CommonVideoFullScreenView.lua, lines 498-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:BindSkipBtnRelease]
CommonVideoFullScreenV_truncated.BindSkipBtnRelease = function(self)
  if self._skipBtnReleaseHandle then
    self:RemoveInputActionBinding(self._skipBtnReleaseHandle)
    self._skipBtnReleaseHandle = nil
  end
  self._skipBtnReleaseHandle = self:AddInputActionBinding("JumpOver", EInputEvent.IE_Released, self.OnSkipBtnReleased, self, EDisplayInputActionPriority.UI_Pop)
end

-- Original source @CommonVideoFullScreenView.lua, lines 512-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:BindAnyKeyPress]
CommonVideoFullScreenV_truncated.BindAnyKeyPress = function(self)
  if self._anyKeyPressHandle then
    self:RemoveInputActionBinding(self._anyKeyPressHandle)
    self._anyKeyPressHandle = nil
  end
  self._anyKeyPressHandle = self:AddInputActionBinding("AnyKey", EInputEvent.IE_Pressed, self.OnAnyKeyPressed, self, EDisplayInputActionPriority.UI_Pop)
  if IsHD() and not self._GamepadAnyKey_Axis then
    self._GamepadAnyKey_Axis = self:AddAxisInputActionBinding("AnyKey_Axis", self.OnAnyKeyPressed, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 534-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:AddMouseButtonDownEvent]
CommonVideoFullScreenV_truncated.AddMouseButtonDownEvent = function(self)
  local gameInst = GetGameInstance()
  if gameInst then
    self._mouseButtonDownHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 541-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:RemoveMouseButtonDownEvent]
CommonVideoFullScreenV_truncated.RemoveMouseButtonDownEvent = function(self)
  if self._mouseButtonDownHandle then
    local gameInst = GetGameInstance()
    if gameInst then
      UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._mouseButtonDownHandle)
      self._mouseButtonDownHandle = nil
    end
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 551-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:RemoveBtnActions]
CommonVideoFullScreenV_truncated.RemoveBtnActions = function(self)
  if self._anyKeyPressHandle then
    self:RemoveInputActionBinding(self._anyKeyPressHandle)
    self._anyKeyPressHandle = nil
  end
  if self._skipBtnPressHandle then
    self:RemoveInputActionBinding(self._skipBtnPressHandle)
    self._skipBtnPressHandle = nil
  end
  if self._skipBtnReleaseHandle then
    self:RemoveInputActionBinding(self._skipBtnReleaseHandle)
    self._skipBtnReleaseHandle = nil
  end
  if IsHD() and self._GamepadAnyKey_Axis then
    self:RemoveInputActionBinding(self._GamepadAnyKey_Axis)
    self._GamepadAnyKey_Axis = nil
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 574-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnSkipBtnPressed]
CommonVideoFullScreenV_truncated.OnSkipBtnPressed = function(self)
  if not self._bIsNeedSkipBtn then
    return
  end
  if not self._skipBtnHD:IsVisible() then
    self:ShowSkipButton()
    return
  end
  self._skipBtnHDIcon:PlayWidgetAnim(self._skipBtnHDIcon.HoldOnPress)
  self:ClearUpdateBtnProgressTimer()
  self._updateBtnProgressTimer = Timer:NewIns(0.01, 0)
  self._updateBtnProgressTimer:AddListener(self.UpdateBtnProgress, self)
  self._updateBtnProgressTimer:Start()
  self._curBtnProgress = 0
  self._btnProgressInterp = 0.04
  self:BindSkipBtnRelease()
end

-- Original source @CommonVideoFullScreenView.lua, lines 593-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnSkipBtnReleased]
CommonVideoFullScreenV_truncated.OnSkipBtnReleased = function(self)
  self:ClearUpdateBtnProgressTimer()
  self._skipBtnHDIcon:BP_UpdateProgressBar(0)
  self:BindSkipBtnPress()
end

-- Original source @CommonVideoFullScreenView.lua, lines 599-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnAnyKeyPressed]
CommonVideoFullScreenV_truncated.OnAnyKeyPressed = function(self)
  loginfo("CommonVideoFullScreenView:OnAnyKeyPressed")
  if self._bIsNeedSkipBtn then
    self:ShowSkipButton()
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 606-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:_OnMouseButtonDown]
CommonVideoFullScreenV_truncated.OnMouseButtonDown = function(self)
  loginfo("CommonVideoFullScreenView:_OnMouseButtonDown")
  if self._bIsNeedSkipBtn then
    self:ShowSkipButton()
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 613-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:BindSkipBtnClick]
CommonVideoFullScreenV_truncated.BindSkipBtnClick = function(self)
  self._skipBtn:Event("OnClicked", self.OnSkipBtnClicked, self)
end

-- Original source @CommonVideoFullScreenView.lua, lines 617-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnSkipBtnClicked]
CommonVideoFullScreenV_truncated.OnSkipBtnClicked = function(self)
  loginfo("CommonVideoFullScreenView:OnSkipBtnClicked")
  self:StopMedia(true)
end

-- Original source @CommonVideoFullScreenView.lua, lines 622-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnCloseBtnClicked]
CommonVideoFullScreenV_truncated.OnCloseBtnClicked = function(self)
  loginfo("CommonVideoFullScreenView:OnCloseBtnClicked")
  self:StopMedia(true)
end

-- Original source @CommonVideoFullScreenView.lua, lines 628-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:UpdateBtnProgress]
CommonVideoFullScreenV_truncated.UpdateBtnProgress = function(self)
  self._curBtnProgress = self._curBtnProgress or 0
  self._btnProgressInterp = self._btnProgressInterp or 0.1
  self._curBtnProgress = math.clamp(self._curBtnProgress + self._btnProgressInterp, 0, 1)
  self._skipBtnHDIcon:BP_UpdateProgressBar(self._curBtnProgress)
  if 0 < self._btnProgressInterp and self._curBtnProgress >= 1 or 0 > self._btnProgressInterp and self._curBtnProgress <= 0 then
    self:ClearUpdateBtnProgressTimer()
    if self._curBtnProgress >= 1 then
      self:StopMedia(true)
    end
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 641-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnSystemSettingVolumeChanged]
CommonVideoFullScreenV_truncated.OnSystemSettingVolumeChanged = function(self)
  loginfo("CommonVideoFullScreenView:OnSystemSettingVolumeChanged()")
  if self._mediaImage and self._mediaImage.SetVolumeFromConfig then
    self._mediaImage:SetVolumeFromConfig()
  end
  if self._webMedia and self._webMedia.SetVolumeFromConfig then
    self._webMedia:SetVolumeFromConfig()
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 652-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:ClearUpdateBtnProgressTimer]
CommonVideoFullScreenV_truncated.ClearUpdateBtnProgressTimer = function(self)
  if self._updateBtnProgressTimer then
    self._updateBtnProgressTimer:Stop()
    self._updateBtnProgressTimer = nil
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 659-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaOpening]
CommonVideoFullScreenV_truncated.OnMediaOpening = function(self, openedUrl)
  loginfo("CommonVideoFullScreenView:OnMediaOpening() url:", openedUrl)
  if self._bIsWebPlaying then
    self._webMediaCover:SelfHitTestInvisible()
    self._webMediaCoverImage:SetColorAndOpacity(FLinearColor.Black)
    if self._videoTexUrl ~= "" and self._videoTexUrl ~= "None" then
      ResImageUtil.AsyncLoadImgObjByPath(self._videoTexUrl, true, self.VideoTexLoadFinish, self)
    end
    self:StopWidgetAnim(self.Logo)
    self:PlayAnimation(self.Logo, 0.0, 100, EUMGSequencePlayMode.Forward, 1.0, false)
    self._bIsShowLoadingAnim = true
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 673-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaPlayBegin]
CommonVideoFullScreenV_truncated.OnMediaPlayBegin = function(self, openedUrl)
  loginfo("CommonVideoFullScreenView:OnMediaPlayBegin() url:", openedUrl)
  self.bWasSkip = nil
  if self._bIsWebPlaying then
    self._webMediaCover:Collapsed()
    self:StopWidgetAnim(self.Logo)
    self._bIsShowLoadingAnim = false
    if self._audioName and self._audioName ~= "" then
      Facade.SoundManager:PlayUIEventWithSeek(self._audioName)
    end
  end
  if self._fOnMediaPlayBegin then
    self._fOnMediaPlayBegin(self)
  end
  if self._bIsWebPlaying then
    self._webMedia.OnMediaPlayEnd:Clear()
    self._webMedia.OnMediaPlayEnd:Add(self.OnMediaPlayEnd, self)
    self._webMedia.OnSubtitlesSync:Clear()
    self._webMedia.OnSubtitlesSync:Add(self.OnSubtitlesSync, self)
  else
    self._mediaImage.OnMediaPlayEnd:Clear()
    self._mediaImage.OnMediaPlayEnd:Add(self.OnMediaPlayEnd, self)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 704-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaPlayEnd]
CommonVideoFullScreenV_truncated.OnMediaPlayEnd = function(self, bIsSkip)
  loginfo("CommonVideoFullScreenView:OnMediaPlayEnd() bIsSkip:", tostring(bIsSkip))
  bIsSkip = self.bWasSkip ~= nil and self.bWasSkip or bIsSkip or false
  self.bWasSkip = bIsSkip
  if self._bIsWebPlaying and self._audioName and self._audioName ~= "" then
    if not bIsSkip and self._bOnlySkipPlayStop then
      logwarning("Skip play stop audio!", self._videoUrl)
    else
      Facade.SoundManager:StopUIAudioEvent(self._audioName)
    end
  end
  if self._cachedMediaPlayEndCallback then
    loginfo("Cached Media Play End Callback Excute!")
    self._cachedMediaPlayEndCallback(self)
    self._cachedMediaPlayEndCallback = nil
  end
  if self._fPlayEndCallback then
    self._fPlayEndCallback()
    self._fPlayEndCallback = nil
  end
  if self._bIsWebPlaying then
    if isvalid(self._webMedia) and not hasdestroy(self._webMedia) then
      self._webMedia.OnMediaOpening:Clear()
      self._webMedia.OnMediaPlayBegin:Clear()
      self._webMedia.OnMediaPlayEnd:Clear()
    end
  elseif isvalid(self._mediaImage) and not hasdestroy(self._mediaImage) then
    self._mediaImage.OnMediaPlayBegin:Clear()
    self._mediaImage.OnMediaPlayEnd:Clear()
  end
  if self._bIsWebPlaying and isvalid(self._webMedia) and not hasdestroy(self._webMedia) then
    self._webMedia:StopMedia()
  end
  if isvalid(self._mediaImage) and not hasdestroy(self._mediaImage) then
    self._mediaImage:StopMedia()
  end
  if self._bAutoClose then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 763-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaResDownloadBegin]
CommonVideoFullScreenV_truncated.OnMediaResDownloadBegin = function(self, nowSize, totalSize)
  loginfo("CommonVideoFullScreenView:OnMediaResDownloadBegin()", self._videoUrl)
  if self._progressBar then
    self._progressBar:SwitchPanelState(VideoPanelState.DOWNLOADING)
    self._progressBar:StartDownload(nowSize, totalSize)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 772-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaResDownloadSizeUpdate]
CommonVideoFullScreenV_truncated.OnMediaResDownloadSizeUpdate = function(self, nowSize, totalSize)
  if self._progressBar then
    self._progressBar:UpdateDownloadSize(nowSize, totalSize)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 779-811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaResDownloadEnd]
CommonVideoFullScreenV_truncated.OnMediaResDownloadEnd = function(self, bIsSuccess)
  if not self._progressBar then
    logerror("[CommonVideoFullScreenView][OnMediaResDownloadEnd]", "Progress Bar Init Failed!")
    return
  end
  if not self._isDownloading or not bIsSuccess then
    self._progressBar:SwitchPanelState(VideoPanelState.DOWNLOAD_FAILED)
    logerror("[CommonVideoFullScreenView][OnMediaResDownloadEnd]", "Res Error!", self._cachedRowName)
    self:OnMediaPlayEnd(true)
    return
  end
  local ret = CommonVideoLogic.CheckMeidaFileExist(self._videoUrl)
  local pufferRet = UDFCommonMediaView.CheckPufferFileUsable(self._cachedRowName, self._videoUrl)
  if ret and pufferRet then
    self._progressBar:SwitchPanelState(VideoPanelState.READY)
    if not self._bNeedProgressBar then
      self._progressBar:Collapsed()
    end
    self._progressBar:StartPlay(self._cachedRowName)
  else
    logerror("[CommonVideoFullScreenView][OnMediaResDownloadEnd] Download End, but asset invalid!!!", self._cachedRowName, self._videoUrl)
    self:OnMediaPlayEnd(true)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 815-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnAnimFinished]
CommonVideoFullScreenV_truncated.OnAnimFinished = function(self, anim)
  if anim == self.SkipBtnHide then
    loginfo("CommonVideoFullScreenView:OnAnimFinished, SkipBtnHide")
    if IsHD() then
      self._skipBtnHD:Collapsed()
    else
      self._skipBtn:Collapsed()
    end
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 827-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnShowBegin]
CommonVideoFullScreenV_truncated.OnShowBegin = function(self)
  loginfo("CommonVideoFullScreenView:OnShowBegin")
  if IsHD() then
    self:_EnableGamepadFeature(true)
    self:AddGPInputTypeChangedEvent()
    self:OnGPInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 837-851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnHideBegin]
CommonVideoFullScreenV_truncated.OnHideBegin = function(self)
  loginfo("CommonVideoFullScreenView:OnHideBegin")
  if IsHD() then
    self:_EnableGamepadFeature(false)
    self:RemoveGPInputTypeChangedEvent()
  end
  self._cachedRowName = ""
  self:StopMedia(true)
  if self._webMedia then
    self._webMedia:ClearMemory()
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 853-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:AddGPInputTypeChangedEvent]
CommonVideoFullScreenV_truncated.AddGPInputTypeChangedEvent = function(self)
  loginfo("CommonVideoFullScreenView:AddGPInputTypeChangedEvent")
  local delegateInst = UGPInputDelegates and UGPInputDelegates.Get(GetGameInstance())
  if delegateInst and delegateInst.OnInputTypeChanged then
    self._inputTypeChangedHandle = delegateInst.OnInputTypeChanged:Add(CreateCPlusCallBack(self.OnGPInputTypeChanged, self))
  else
    logerror("CommonVideoFullScreenView:AddGPInputTypeChangedEvent, delegateInst or OnInputTypeChanged is nil!!!", delegateInst)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 863-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:RemoveGPInputTypeChangedEvent]
CommonVideoFullScreenV_truncated.RemoveGPInputTypeChangedEvent = function(self)
  loginfo("CommonVideoFullScreenView:RemoveGPInputTypeChangedEvent")
  if self._inputTypeChangedHandle then
    local delegateInst = UGPInputDelegates and UGPInputDelegates.Get(GetGameInstance())
    if delegateInst and delegateInst.OnInputTypeChanged then
      delegateInst.OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
      self._inputTypeChangedHandle = nil
    else
      logerror("CommonVideoFullScreenView:RemoveGPInputTypeChangedEvent, delegateInst or OnInputTypeChanged is nil!!!", delegateInst)
    end
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 876-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnGPInputTypeChanged]
CommonVideoFullScreenV_truncated.OnGPInputTypeChanged = function(self, inputType)
  loginfo("CommonVideoFullScreenView:OnGPInputTypeChanged", inputType)
  if not EGPInputType or inputType == EGPInputType.Gamepad then
  else
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 887-918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:_EnableGamepadFeature]
CommonVideoFullScreenV_truncated.EnableGamepadFeature = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._NavConfigHandler then
      self._NavConfigHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoDpad_NoA, self, WidgetUtil.ENavConfigPriority.UI_Pop)
    end
    if not self._navGroup then
      self._navGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
      if self._navGroup then
        self._navGroup:MarkIsStackControlGroup()
      end
    end
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, true, false)
  else
    self:RemoveBtnActions()
    if self._navGroup then
      WidgetUtil.RemoveNavigationGroup(self)
      self._navGroup = nil
    end
    if self._NavConfigHandler then
      WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
      self._NavConfigHandler = nil
    end
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
  end
end

-- Original source @CommonVideoFullScreenView.lua, lines 922-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnSubtitlesSync]
CommonVideoFullScreenV_truncated.OnSubtitlesSync = function(self, status, subtitles)
  self._webMediaSubtitles:SetVisibility(status)
  self._webMediaSubtitles:SetText(subtitles)
end

-- Original source @CommonVideoFullScreenView.lua, lines 928-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaPlayStatsReported]
CommonVideoFullScreenV_truncated.OnMediaPlayStatsReported = function(self, stats)
  loginfo("CommonVideoFullScreenView:OnMediaPlayStatsReported", stats)
  if rawget(Server, "ShopServer") then
    Server.ShopServer:ReportMediaPlayStats(stats)
  else
    logerror("CommonVideoFullScreenView:OnMediaPlayStatsReported, Server.ShopServer is nil")
  end
end

return CommonVideoFullScreenV_truncated
