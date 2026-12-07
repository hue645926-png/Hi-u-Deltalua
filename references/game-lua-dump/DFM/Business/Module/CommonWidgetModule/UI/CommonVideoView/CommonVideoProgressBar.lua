-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar
-- Debug sources: @CommonVideoProgressBar.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoProgressBar = {}

-- Original source @CommonVideoProgressBar.lua, lines 19-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:Ctor]
CommonVideoProgressBar.Ctor = function(self)
  self._defaultBg = self:Wnd("DFImage", UIImage)
  self._defaultBgMask = self:Wnd("DFImage_mask", UIImage)
  self._downloadDesTextBlock = self:Wnd("DFTextblock", UITextBlock)
  self._downloadDesTextBlock:Collapsed()
  self._downloadProgressBar = self:Wnd("DFRadialImage_18", UIWidgetBase)
  self._downloadPercentTextBlock = self:Wnd("DFTextBlock_34", UITextBlock)
  self._downloadIconPanel = self:Wnd("DFCanvasPanel_69", UIWidgetBase)
  self._downloadIconPanel:SelfHitTestInvisible()
  self._downloadProgressBarPanel = self:Wnd("DFCanvasPanel_100", UIWidgetBase)
  self._downloadProgressBarPanel:Collapsed()
  self._bNeedProgressBar = false
  self._bNeedSkipBtn = false
  self._videoControllerPanel = self:Wnd("DFCanvasPanel_118", UIWidgetBase)
  self._pauseIcon = self:Wnd("DFImage_70", UIImage)
  self._videoProgressSlider = self:Wnd("DFSlider_8", UIWidgetBase)
  self._videoProgressSlider:SetValue(0)
  self._videoProgressSlider:Event("OnValueChanged", self.OnVideoProgressSliderValueChanged, self)
  self._videoProgressSlider:Event("OnMouseCaptureBegin", self.OnVideoProgressSliderControllerCaptureBegin, self)
  self._videoProgressSlider:Event("OnMouseCaptureEnd", self.OnVideoProgressSliderControllerCaptureEnd, self)
  self._videoProgressBar = self:Wnd("DFProgressBar_47", UIWidgetBase)
  self._videoProgressBar:SetPercent(0)
  self._videoTimeStampTextBlock = self:Wnd("DFTextBlock_25", UITextBlock)
  self._videoIsPlaying = false
  self._videoProgressBarIsHidding = false
  self._videoPlayAnim = {
    Playing = self.WBP_CommonVideoProgressBar_Switch02,
    Pause = self.WBP_CommonVideoProgressBar_Switch01
  }
  self._progressBarAnim = {
    Hidding = self.WBP_CommonVideoProgressBar_Switch03,
    Up = self.WBP_CommonVideoProgressBar_Switch04
  }
  self._cachedMediaImage = nil
  self._pause2PlayBtn = self:Wnd("DFButton_9", UIButton)
  self._pause2PlayBtn:Event("OnClicked", self.OnVideoPlayPauseBtnClicked, self, true)
  self._pause2PlayBtn:Collapsed()
  self._play2PauseBtn = self:Wnd("DFButton_41", UIButton)
  self._play2PauseBtn:Event("OnClicked", self.OnVideoPlayPauseBtnClicked, self, false)
  self._play2PauseBtn:Collapsed()
  self._videoPanelBtn = self:Wnd("DFButton_82", UIButton)
  self._videoPanelBtn:Event("OnClicked", self.OnVideoPanelClicked, self)
  self._videoTotalTime = 0
  self._videoCurTime = 0
  self._cachedVideoTotalTimeStr = ""
  self._videoProgressSliderIsCapture = false
  self._bHasRegisterTick = false
  self._curPanelState = VideoPanelState.NONE
  local initState = self._curPanelState
  if IsHD() or IsInEditor() then
    initState = VideoPanelState.READY
  end
  self:SwitchPanelState(initState)
  self._waitForHideProgressBarTimer = Timer:NewIns(5, 1)
  self._waitForHideProgressBarTimer:AddListener(self.OnHideProgressBar, self)
  self.OnProgressBarHidingStateChanged = LuaEvent:NewIns("OnProgressBarStateChanged")
  self.evtOnMediaOpening = LuaEvent:NewIns("CommonVideoProgressBar:OnMediaOpening")
  self.OnMediaBeginPlay = LuaEvent:NewIns("CommonVideoProgressBar:OnMediaBeginPlay")
  self.OnMediaEndPlay = LuaEvent:NewIns("CommonVideoProgressBar:OnMediaEndPlay")
  self.OnProgressPercentChaneged = LuaEvent:NewIns("CommonVideoProgressBar:OnProgressPercentChaneged")
  self.OnMediaPlayStateChanged = LuaEvent:NewIns("CommonVideoProgressBar:OnMediaPlayStateChanged")
end

-- Original source @CommonVideoProgressBar.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnOpen]
CommonVideoProgressBar.OnOpen = function(self)
end

-- Original source @CommonVideoProgressBar.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnShow]
CommonVideoProgressBar.OnShow = function(self)
  self:SetSliderHandleVisible(false)
end

-- Original source @CommonVideoProgressBar.lua, lines 147-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnClose]
CommonVideoProgressBar.OnClose = function(self)
  self:RemoveTick()
end

-- Original source @CommonVideoProgressBar.lua, lines 152-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:Destroy]
CommonVideoProgressBar.Destroy = function(self)
  logwarning("CommonVideoProgressBar:Destroy()!!!")
  self:RemoveTick()
  self:ToggleCppDelegates(false)
end

-- Original source @CommonVideoProgressBar.lua, lines 165-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:InitView]
CommonVideoProgressBar.InitView = function(self, bIsFullScreen, defaultBgPath, mediaImage, needProgressBar, needSkipBtn, needPanelBtn)
  bIsFullScreen = bIsFullScreen or false
  self:Set_State(false, bIsFullScreen)
  if defaultBgPath and defaultBgPath ~= "" then
    self._defaultBg:AsyncSetImagePath(defaultBgPath, true)
    self._defaultBg:Visible()
    if self._defaultBgMask then
      self._defaultBgMask:Visible()
    end
  else
    self._defaultBg:Collapsed()
    if self._defaultBgMask then
      self._defaultBgMask:Collapsed()
    end
  end
  self:ToggleCppDelegates(false)
  self._cachedMediaImage = makeweak(mediaImage)
  if mediaImage == nil then
    logerror("[CommonVideoProgressBar] Get Invalid MediaImage!")
  else
    mediaImage:Collapsed()
  end
  needPanelBtn = needPanelBtn or false
  if not needPanelBtn then
    self._videoPanelBtn:Collapsed()
  else
    self._videoPanelBtn:Visible()
  end
  self._bNeedProgressBar = needProgressBar
  self._bNeedSkipBtn = needSkipBtn
  if self._bNeedSkipBtn then
    self._bNeedProgressBar = false
  end
  if not self._bNeedProgressBar then
    self._videoControllerPanel:Collapsed()
  else
    self._videoControllerPanel:Visible()
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 220-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:StartDownload]
CommonVideoProgressBar.StartDownload = function(self, downloadSize, totalSize)
  if totalSize == 0 then
    return
  end
  loginfo("CommonVideoProgressBar:StartDownload()", downloadSize, totalSize)
  self._downloadIconPanel:Collapsed()
  self._downloadProgressBarPanel:SelfHitTestInvisible()
  self:UpdateDownloadSize(downloadSize, totalSize)
  self._downloadDesTextBlock:SelfHitTestInvisible()
end

-- Original source @CommonVideoProgressBar.lua, lines 238-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:UpdateDownloadSize]
CommonVideoProgressBar.UpdateDownloadSize = function(self, downloadSize, totalSize)
  loginfo("CommonVideoProgressBar:UpdateDownloadSize()", downloadSize, totalSize)
  local curPercent = downloadSize / totalSize
  self._downloadProgressBar:SetPercent(curPercent)
  self._downloadPercentTextBlock:SetText(string.format("%d%%", math.floor(curPercent * 100)))
  local curDownloadedMBSize = downloadSize / resMBSize
  local totalDownloadedMBSize = totalSize / resMBSize
  local tipText = string.format(Module.CommonWidget.Config.Loc.VideoDownloadingTip, curDownloadedMBSize, totalDownloadedMBSize)
  self._downloadDesTextBlock:SetText(tipText)
end

-- Original source @CommonVideoProgressBar.lua, lines 252-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:EndDownload]
CommonVideoProgressBar.EndDownload = function(self)
  loginfo("CommonVideoProgressBar:EndDownload()")
  self._downloadIconPanel:Collapsed()
  self._downloadProgressBarPanel:Collapsed()
end

-- Original source @CommonVideoProgressBar.lua, lines 265-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:StartPlay]
CommonVideoProgressBar.StartPlay = function(self, rowName)
  self._defaultBg:Collapsed()
  if self._defaultBgMask then
    self._defaultBgMask:Collapsed()
  end
  if not self._cachedMediaImage then
    return
  end
  local mediaImageIns = getfromweak(self._cachedMediaImage)
  if not mediaImageIns then
    return
  end
  if isinvalid(mediaImageIns) then
    return
  end
  self:SwitchPanelState(VideoPanelState.PLAYING)
  mediaImageIns:Visible()
  self:ToggleCppDelegates(true)
  mediaImageIns:Play(rowName)
end

-- Original source @CommonVideoProgressBar.lua, lines 292-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:ToggleCppDelegates]
CommonVideoProgressBar.ToggleCppDelegates = function(self, bEnable)
  local mediaImageIns = getfromweak(self._cachedMediaImage)
  if not mediaImageIns or isinvalid(mediaImageIns) then
    return
  end
  mediaImageIns.OnMediaPlayBegin:Remove(self.OnMediaPlayBegin, self)
  mediaImageIns.OnMediaPlayEnd:Remove(self.OnMediaPlayEnd, self)
  if mediaImageIns.OnMediaOpening then
    mediaImageIns.OnMediaOpening:Remove(self.OnMediaOpening, self)
  end
  if bEnable then
    mediaImageIns.OnMediaPlayBegin:Add(self.OnMediaPlayBegin, self)
    mediaImageIns.OnMediaPlayEnd:Add(self.OnMediaPlayEnd, self)
    if mediaImageIns.OnMediaOpening then
      mediaImageIns.OnMediaOpening:Add(self.OnMediaOpening, self)
    end
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 317-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnMediaPlayEnd]
CommonVideoProgressBar.OnMediaPlayEnd = function(self)
  loginfo("[CommonVideoProgressBar][OnMediaPlayEnd]")
  if self.OnMediaEndPlay then
    self.OnMediaEndPlay:Invoke()
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 326-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnMediaOpening]
CommonVideoProgressBar.OnMediaOpening = function(self, mediaUrl)
  loginfo("[CommonVideoProgressBar][OnMediaOpening]")
  if self.evtOnMediaOpening then
    self.evtOnMediaOpening:Invoke(mediaUrl)
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 336-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnMediaPlayBegin]
CommonVideoProgressBar.OnMediaPlayBegin = function(self, mediaUrl)
  loginfo("[CommonVideoProgressBar][OnMediaPlayBegin]", mediaUrl)
  self:SwitchPanelState(VideoPanelState.PLAYING)
  self:SwitchVideoState(true)
  self:SwitchProgressBarState(false)
  self:SetSliderHandleVisible(false)
  local mediaImageIns = getfromweak(self._cachedMediaImage)
  if not mediaImageIns then
    return
  end
  self._videoTotalTime = mediaImageIns:GetTotalTime()
  self._videoCurTime = 0
  self._cachedVideoTotalTimeStr = TimeUtil.GetSecondsFormatMMSSStr(math.floor(self._videoTotalTime / 1000), "MMSS")
  self:UpdateTimeStamp()
  if not self._bHasRegisterTick and self._bNeedProgressBar then
    LuaTickController:Get():RegisterTick(self)
    self._bHasRegisterTick = true
  end
  self:WaitForHideProgressBar()
  self.OnMediaBeginPlay:Invoke()
end

-- Original source @CommonVideoProgressBar.lua, lines 367-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:Update]
CommonVideoProgressBar.Update = function(self, deltaTime)
  if self._videoIsPlaying and not self:IsOnPlayerControl() and self._bNeedProgressBar and self._cachedMediaImage then
    local mediaImageIns = getfromweak(self._cachedMediaImage)
    if mediaImageIns then
      self._videoCurTime = mediaImageIns:GetCurMediaTime()
    end
    self:UpdateTimeStamp()
    self:UpdateProgress()
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 384-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:UpdateProgress]
CommonVideoProgressBar.UpdateProgress = function(self)
  local value = self._videoCurTime / self._videoTotalTime
  if self._videoProgressBar then
    self._videoProgressBar:SetPercent(value)
  end
  if self._videoProgressSlider then
    self._videoProgressSlider:SetValue(value)
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 396-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:UpdateTimeStamp]
CommonVideoProgressBar.UpdateTimeStamp = function(self)
  if self._videoCurTime < 0 then
    self._videoCurTime = 0
  end
  local curTimeStr = TimeUtil.GetSecondsFormatMMSSStr(math.floor(self._videoCurTime / 1000), "MMSS")
  local param = {
    CurTime = curTimeStr,
    TotalTime = self._cachedVideoTotalTimeStr
  }
  local timeStampText = StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.VideoTimeStampText, param)
  if self._videoTimeStampTextBlock then
    self._videoTimeStampTextBlock:SetText(timeStampText)
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 412-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:RemoveTick]
CommonVideoProgressBar.RemoveTick = function(self)
  LuaTickController:Get():RemoveTick(self)
  self._bHasRegisterTick = false
end

-- Original source @CommonVideoProgressBar.lua, lines 419-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:SwitchVideoState]
CommonVideoProgressBar.SwitchVideoState = function(self, bIsPlaying)
  if bIsPlaying == self._videoIsPlaying then
    return
  end
  local anim
  if bIsPlaying then
    anim = self._videoPlayAnim.Playing
  else
    anim = self._videoPlayAnim.Pause
  end
  if not anim then
    logwarning("[CommonVideoProgressBar][SwitchVideoState]", "Invalid Video Anim!")
    return
  end
  local mediaImageIns = getfromweak(self._cachedMediaImage)
  if not mediaImageIns then
    return
  end
  if bIsPlaying then
    self._pauseIcon:Collapsed()
    if not self:IsProgressHidding() then
      self._play2PauseBtn:Visible()
    end
    self._pause2PlayBtn:Collapsed()
    mediaImageIns:Resume()
  else
    self._pauseIcon:SelfHitTestInvisible()
    if not self:IsProgressHidding() then
      self._pause2PlayBtn:Visible()
    end
    self._play2PauseBtn:Collapsed()
    mediaImageIns:Pause()
  end
  if self:IsProgressHidding() then
    self._play2PauseBtn:Collapsed()
    self._pause2PlayBtn:Collapsed()
  end
  self._videoIsPlaying = bIsPlaying
  self:PlayAnimation(anim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self.OnMediaPlayStateChanged:Invoke(bIsPlaying)
end

-- Original source @CommonVideoProgressBar.lua, lines 476-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:SwitchProgressBarState]
CommonVideoProgressBar.SwitchProgressBarState = function(self, bIsHidding)
  if bIsHidding == self._videoProgressBarIsHidding then
    return
  end
  local anim
  if bIsHidding then
    anim = self._progressBarAnim.Hidding
  else
    anim = self._progressBarAnim.Up
  end
  if not anim then
    logwarning("[CommonVideoProgressBar][SwitchProgressBarState]", "Invalid Video ProgressBar Anim!")
    return
  end
  self._videoProgressBarIsHidding = bIsHidding
  self:PlayAnimation(anim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  if self._videoProgressBarIsHidding then
    self._videoProgressSlider:Collapsed()
    self._pause2PlayBtn:Collapsed()
    self._play2PauseBtn:Collapsed()
  else
    self._videoProgressSlider:Visible()
    if self._videoIsPlaying then
      self._play2PauseBtn:Visible()
    else
      self._pause2PlayBtn:Visible()
    end
  end
  self.OnProgressBarHidingStateChanged:Invoke(bIsHidding)
end

-- Original source @CommonVideoProgressBar.lua, lines 516-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnVideoProgressSliderValueChanged]
CommonVideoProgressBar.OnVideoProgressSliderValueChanged = function(self, value)
  self._videoCurTime = math.floor(self._videoTotalTime * value)
  self._videoProgressBar:SetPercent(value)
  self:UpdateTimeStamp()
  if not self._videoProgressSliderIsCapture then
    return
  end
  local mediaImageIns = getfromweak(self._cachedMediaImage)
  if mediaImageIns then
    mediaImageIns:SeekTo(self._videoCurTime)
  end
  self.OnProgressPercentChaneged:Invoke(value)
end

-- Original source @CommonVideoProgressBar.lua, lines 540-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:IsOnPlayerControl]
CommonVideoProgressBar.IsOnPlayerControl = function(self)
  return self._videoProgressSliderIsCapture
end

-- Original source @CommonVideoProgressBar.lua, lines 545-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:IsProgressHidding]
CommonVideoProgressBar.IsProgressHidding = function(self)
  return self._videoProgressBarIsHidding
end

-- Original source @CommonVideoProgressBar.lua, lines 550-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnVideoProgressSliderControllerCaptureBegin]
CommonVideoProgressBar.OnVideoProgressSliderControllerCaptureBegin = function(self)
  loginfo("CommonVideoProgressBar:OnVideoProgressSliderControllerCaptureBegin()")
  self._videoProgressSliderIsCapture = true
  local mediaImageIns = getfromweak(self._cachedMediaImage)
  if mediaImageIns then
    mediaImageIns:Pause()
  end
  self:SetSliderHandleVisible(true)
  self._waitForHideProgressBarTimer:Stop()
end

-- Original source @CommonVideoProgressBar.lua, lines 564-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnVideoProgressSliderControllerCaptureEnd]
CommonVideoProgressBar.OnVideoProgressSliderControllerCaptureEnd = function(self)
  loginfo("CommonVideoProgressBar:OnVideoProgressSliderControllerCaptureEnd()")
  self._videoProgressSliderIsCapture = false
  if self._videoIsPlaying then
    local mediaImageIns = getfromweak(self._cachedMediaImage)
    if mediaImageIns then
      mediaImageIns:Resume()
    end
  end
  self:SetSliderHandleVisible(false)
  self._waitForHideProgressBarTimer:Start(true)
end

-- Original source @CommonVideoProgressBar.lua, lines 581-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:SetSliderHandleVisible]
CommonVideoProgressBar.SetSliderHandleVisible = function(self, bIsShow)
  if self:IsProgressHidding() then
    return
  end
  if bIsShow then
    self:PlayAnimation(self.WBP_CommonVideoProgressBar_huakuai_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:PlayAnimation(self.WBP_CommonVideoProgressBar_huakuai_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 596-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:SwitchPanelState]
CommonVideoProgressBar.SwitchPanelState = function(self, inState)
  if inState == self._curPanelState then
    return
  end
  self._curPanelState = inState
  if inState == VideoPanelState.DOWNLOADING then
    self._downloadIconPanel:Collapsed()
    self._downloadProgressBarPanel:Visible()
    self._downloadDesTextBlock:Collapsed()
    self._videoControllerPanel:Collapsed()
    return
  end
  if inState == VideoPanelState.DOWNLOAD_FAILED then
    self._downloadIconPanel:SelfHitTestInvisible()
    self._downloadProgressBarPanel:Collapsed()
    self._downloadDesTextBlock:SelfHitTestInvisible()
    self._downloadDesTextBlock:SetText(Module.CommonWidget.Config.Loc.VideoDownloadFailedText)
    self._videoControllerPanel:Collapsed()
    if self._cachedMediaImage then
      local mediaImageIns = getfromweak(self._cachedMediaImage)
      if mediaImageIns then
        mediaImageIns:Pause()
        mediaImageIns:Collapsed()
      end
    end
    return
  end
  if inState == VideoPanelState.PLAYING or inState == VideoPanelState.READY then
    self._downloadIconPanel:Collapsed()
    self._downloadProgressBarPanel:Collapsed()
    self._downloadDesTextBlock:Collapsed()
    if self._bNeedProgressBar then
      self._videoControllerPanel:Visible()
    else
      self._videoControllerPanel:Collapsed()
    end
    return
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 659-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnVideoPanelClicked]
CommonVideoProgressBar.OnVideoPanelClicked = function(self)
  loginfo("CommonVideoProgressBar:OnVideoPanelClicked()")
  if self._curPanelState == VideoPanelState.DOWNLOADING or self._curPanelState == VideoPanelState.READY then
    return
  end
  if self._curPanelState == VideoPanelState.DOWNLOAD_FAILED then
    return
  end
  if self._curPanelState == VideoPanelState.PLAYING then
    if self._videoProgressBarIsHidding then
      self:SwitchProgressBarState(false)
      Timer.DelayCall(0.35, self.SetSliderHandleVisible, self, false)
    else
      self:SwitchVideoState(not self._videoIsPlaying)
    end
    self:WaitForHideProgressBar()
  end
end

-- Original source @CommonVideoProgressBar.lua, lines 692-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnVideoPlayPauseBtnClicked]
CommonVideoProgressBar.OnVideoPlayPauseBtnClicked = function(self, bIsPlaying)
  self:SwitchVideoState(bIsPlaying)
  self:WaitForHideProgressBar()
end

-- Original source @CommonVideoProgressBar.lua, lines 698-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:WaitForHideProgressBar]
CommonVideoProgressBar.WaitForHideProgressBar = function(self)
  self._waitForHideProgressBarTimer:Reset()
  self._waitForHideProgressBarTimer:Start()
end

-- Original source @CommonVideoProgressBar.lua, lines 704-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoProgressBar][string:OnHideProgressBar]
CommonVideoProgressBar.OnHideProgressBar = function(self)
  if self._bNeedProgressBar then
    self:SwitchProgressBarState(true)
  end
end

return CommonVideoProgressBar
