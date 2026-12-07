-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent
-- Debug sources: @CommonVideoComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoComponent = {}

-- Original source @CommonVideoComponent.lua, lines 16-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:Ctor]
CommonVideoComponent.Ctor = function(self)
  loginfo("CommonVideoComponent:Ctor()")
  self._wtVideoProgressBar = self:Wnd("wt_CommonVideoProgressBar", CommonVideoProgressBar)
  self._mediaImage = self:Wnd("wt_CommonMediaImage", UIMediaImage)
  self._mediaImage:Collapsed()
  self._webMediaCover = self:Wnd("wt_loadingCover", UIWidgetBase)
  self._webMediaCover:Collapsed()
  self._webMediaCoverImage = self:Wnd("DFImage_Bg", UIImage)
  self._bIsShowLoadingAnim = false
  self._webMedia = self:Wnd("wt_WebMediaPlayer", UIWidgetBase)
  if self._webMedia then
    self._webMedia:Collapsed()
    self._webMedia.OnMediaPlayStatsReported:Clear()
    self._webMedia.OnMediaPlayStatsReported:Add(self.OnMediaPlayStatsReported, self)
  end
  self._webMediaSubtitles = self:Wnd("wt_subtitles", UIWidgetBase)
  self._webMediaSubtitles:Collapsed()
  self._bNeedProgressBar = true
  self._cachedRowName = ""
  self._cachedAudioName = ""
  self.OnProgressBarHidingStateChanged = LuaEvent:NewIns("OnProgressBarStateChanged")
  self._bIsWebPlaying = false
  self.evtOnMediaPlayBegin = LuaEvent:NewIns("evtOnMediaPlayBegin")
  self.evtOnMediaPlayEnd = LuaEvent:NewIns("evtOnMediaPlayEnd")
end

-- Original source @CommonVideoComponent.lua, lines 58-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:InitComponent]
CommonVideoComponent.InitComponent = function(self, bNeedProgressBar)
  self._bNeedProgressBar = bNeedProgressBar
  if self._wtVideoProgressBar then
    if not self._bNeedProgressBar then
      self._wtVideoProgressBar:Collapsed()
    end
    self._wtVideoProgressBar.OnProgressBarHidingStateChanged:AddListener(self._OnProgressbarStateChanged, self)
    self._wtVideoProgressBar.OnProgressPercentChaneged:AddListener(self._OnProgressPercentChanged, self)
    self._wtVideoProgressBar.OnMediaPlayStateChanged:AddListener(self._OnMediaPlayStateChanged, self)
    self._wtVideoProgressBar.OnMediaBeginPlay:AddListener(self.OnMediaPlayBegin, self)
    self._wtVideoProgressBar.OnMediaEndPlay:AddListener(self.OnMediaPlayEnd, self)
    self._wtVideoProgressBar.evtOnMediaOpening:AddListener(self.OnMediaOpening, self)
  end
end

-- Original source @CommonVideoComponent.lua, lines 74-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnOpen]
CommonVideoComponent.OnOpen = function(self)
  self:StopWidgetAnim(self.Logo)
  if self._bIsShowLoadingAnim then
    self._webMediaCover:SelfHitTestInvisible()
    self._webMediaCoverImage:SetColorAndOpacity(FLinearColor.Black)
    if self._videoTexUrl ~= "" and self._videoTexUrl ~= "None" then
      ResImageUtil.AsyncLoadImgObjByPath(self._videoTexUrl, true, self.VideoTexLoadFinish, self)
    end
    self:PlayAnimation(self.Logo, 0.0, 100, EUMGSequencePlayMode.Forward, 1.0, false)
  end
end

-- Original source @CommonVideoComponent.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnShow]
CommonVideoComponent.OnShow = function(self)
  loginfo("CommonVideoFullScreenView:OnShow()")
  self._webMediaSubtitles:Collapsed()
end

-- Original source @CommonVideoComponent.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnHide]
CommonVideoComponent.OnHide = function(self)
end

-- Original source @CommonVideoComponent.lua, lines 95-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnMediaOpening]
CommonVideoComponent.OnMediaOpening = function(self)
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

-- Original source @CommonVideoComponent.lua, lines 108-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnMediaPlayBegin]
CommonVideoComponent.OnMediaPlayBegin = function(self)
  if self._wtVideoProgressBar and self._bNeedProgressBar then
    self._wtVideoProgressBar:Visible()
  end
  if self._bIsWebPlaying then
    self._webMediaCover:Collapsed()
    self:StopWidgetAnim(self.Logo)
    self._bIsShowLoadingAnim = false
    self._webMedia.OnSubtitlesSync:Clear()
    self._webMedia.OnSubtitlesSync:Add(self.OnSubtitlesSync, self)
  end
  if self._audioName and self._audioName ~= "" then
    Facade.SoundManager:PlayUIEventWithSeek(self._audioName)
  end
  self.evtOnMediaPlayBegin:Invoke()
end

-- Original source @CommonVideoComponent.lua, lines 131-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnMediaPlayEnd]
CommonVideoComponent.OnMediaPlayEnd = function(self)
  if self._audioName and self._audioName ~= "" then
    Facade.SoundManager:StopUIAudioEvent(self._audioName)
  end
  self.evtOnMediaPlayEnd:Invoke()
end

-- Original source @CommonVideoComponent.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:_OnProgressbarStateChanged]
CommonVideoComponent.OnProgressbarStateChanged = function(self, isHidden)
  self.OnProgressBarHidingStateChanged:Invoke(isHidden)
end

-- Original source @CommonVideoComponent.lua, lines 143-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:_OnProgressPercentChanged]
CommonVideoComponent.OnProgressPercentChanged = function(self, value)
  loginfo("CommonVideoComponent:_OnProgressPercentChanged()", self._cachedRowName, self._audioName, value)
  if self._audioName and self._audioName ~= "" then
    Facade.SoundManager:SeekUIAudioToPercent(self._audioName, value)
  end
end

-- Original source @CommonVideoComponent.lua, lines 151-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:_OnMediaPlayStateChanged]
CommonVideoComponent.OnMediaPlayStateChanged = function(self, bIsPlaying)
  loginfo("CommonVideoComponent:_OnMediaPlayStateChanged: bIsPlaying:", self._audioName, tostring(bIsPlaying))
  if self._audioName and self._audioName ~= "" then
    if bIsPlaying then
      Facade.SoundManager:ResumeUIAudio(self._audioName)
    else
      Facade.SoundManager:PauseUIAudio(self._audioName)
    end
  end
end

-- Original source @CommonVideoComponent.lua, lines 162-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnClose]
CommonVideoComponent.OnClose = function(self)
  loginfo("CommonVideoComponent:OnClose()")
  if self._mediaImage then
    self._mediaImage:StopMedia(false)
  end
  if self._webMedia then
    self._webMedia:StopMedia()
  end
  if self._wtVideoProgressBar then
    self._wtVideoProgressBar.OnProgressBarHidingStateChanged:RemoveListener(self._OnProgressbarStateChanged)
    self._wtVideoProgressBar.OnProgressPercentChaneged:RemoveListener(self._OnProgressPercentChanged)
  end
  if self._webMedia then
    self._webMedia:ClearMemory()
  end
end

-- Original source @CommonVideoComponent.lua, lines 182-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:VideoTexLoadFinish]
CommonVideoComponent.VideoTexLoadFinish = function(self, imageAsset, bAutoResize)
  loginfo("CommonVideoComponent:VideoTexLoadFinish", imageAsset, bAutoResize)
  if isvalid(self._webMediaCoverImage) then
    self._webMediaCoverImage:SetBrushFromTexture(imageAsset, bAutoResize)
    self._webMediaCoverImage:SetColorAndOpacity(FLinearColor.White)
  end
end

-- Original source @CommonVideoComponent.lua, lines 190-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnSystemSettingVolumeChanged]
CommonVideoComponent.OnSystemSettingVolumeChanged = function(self)
  loginfo("CommonVideoFullScreenView:OnSystemSettingVolumeChanged()")
  if self._mediaImage and self._mediaImage.SetVolumeFromConfig then
    self._mediaImage:SetVolumeFromConfig()
  end
  if self._webMedia and self._webMedia.SetVolumeFromConfig then
    self._webMedia:SetVolumeFromConfig()
  end
end

-- Original source @CommonVideoComponent.lua, lines 203-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:SwitchProgressBarState]
CommonVideoComponent.SwitchProgressBarState = function(self, bIsHidding)
  if self._wtVideoProgressBar then
    self._wtVideoProgressBar:SwitchProgressBarState(bIsHidding)
  end
end

-- Original source @CommonVideoComponent.lua, lines 209-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:GetVideoConfigData]
CommonVideoComponent.GetVideoConfigData = function(self, rowName)
  local videoConfig = Facade.TableManager:GetTable("MediaResTable")
  if not videoConfig then
    logerror("[CommonVideoComponent]", "MediaResTable Load Failed!!!")
    return nil
  end
  local configRow = videoConfig[rowName]
  if not configRow then
    logwarning("[CommonVideoComponent]", "Find Config Failed!", rowName)
    return nil
  end
  if #configRow.MediaResList == 0 then
    logwarning("[CommonVideoComponent]", "Config Media Is Empty!")
    return nil
  end
  return configRow
end

-- Original source @CommonVideoComponent.lua, lines 234-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:Play]
CommonVideoComponent.Play = function(self, rowName)
  loginfo("CommonVideoComponent:Play()", rowName)
  self:Stop()
  if self._webMedia:IsPlaying() and self._cachedRowName == rowName then
    return
  end
  self._cachedRowName = rowName
  local videoConfigData = self:GetVideoConfigData(rowName)
  if self._wtVideoProgressBar then
    self._wtVideoProgressBar:Collapsed()
  end
  if not videoConfigData then
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.VideoConfigError, rowName), 3)
    self._wtVideoProgressBar:SwitchPanelState(VideoPanelState.DOWNLOAD_FAILED)
    return
  end
  if not self:_CheckDataValid(videoConfigData) then
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.VideoConfigError, rowName), 3)
    self._wtVideoProgressBar:SwitchPanelState(VideoPanelState.DOWNLOAD_FAILED)
    return
  end
  if (not IsHD() and videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_Web or IsHD() and videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_PC_Web or videoConfigData.MediaDownloadType == EMediaDownloadType.EMDT_Both_Web) and not IsConsole() then
    if self._mediaImage then
      self._mediaImage:StopMedia(true)
      self._mediaImage:Collapsed()
    end
    self._webMedia:Visible()
    self._bIsWebPlaying = true
    logwarning("Play Media With Web MediaPlayer!", rowName)
    self._wtVideoProgressBar:InitView(false, self._videoTexPath, self._webMedia, self._bNeedProgressBar, false, self._bNeedProgressBar)
    self._wtVideoProgressBar:SwitchPanelState(VideoPanelState.READY)
    self._wtVideoProgressBar:StartPlay(tostring(rowName))
    return
  end
  self._bIsWebPlaying = false
  if self._webMedia then
    self._webMedia:StopMedia()
    self._webMedia:Collapsed()
  end
  self._webMediaCover:Collapsed()
  self._mediaImage:Visible()
  self._wtVideoProgressBar:InitView(false, self._videoTexPath, self._mediaImage, self._bNeedProgressBar, false, self._bNeedProgressBar)
  if self._bNeedProgressBar then
    self._wtVideoProgressBar:Visible()
  else
    self._wtVideoProgressBar:Collapsed()
  end
  local ret = CommonVideoLogic.CheckMeidaFileExist(self._videoUrl)
  local pufferRet = UDFCommonMediaView.CheckPufferFileUsable(rowName, self._videoUrl)
  if ret and pufferRet then
    self._wtVideoProgressBar:StartPlay(tostring(rowName))
    return
  else
    logerror("[CommonVideoComponent] Media Url Invalid!", self._videoUrl)
  end
  if IsHD() or IsInEditor() then
    self._wtVideoProgressBar:SwitchPanelState(VideoPanelState.DOWNLOAD_FAILED)
    return
  end
  self:_CheckPufferResDownload()
  self._wtVideoProgressBar:Visible()
end

-- Original source @CommonVideoComponent.lua, lines 335-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:Pause]
CommonVideoComponent.Pause = function(self)
  loginfo("CommonVideoComponent:Pause", self._videoUrl)
  if self._wtVideoProgressBar then
    self._wtVideoProgressBar:SwitchVideoState(false)
  end
end

-- Original source @CommonVideoComponent.lua, lines 342-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:Stop]
CommonVideoComponent.Stop = function(self)
  loginfo("CommonVideoComponent:Stop", self._videoUrl)
  if self._mediaImage then
    self._mediaImage:StopMedia(true)
  end
  if self._webMedia then
    self._webMedia:StopMedia()
  end
  self._cachedRowName = ""
end

-- Original source @CommonVideoComponent.lua, lines 356-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnMediaResDownloadBegin]
CommonVideoComponent.OnMediaResDownloadBegin = function(self, nowSize, totalSize)
  loginfo("CommonVideoPopView:OnMediaResDownloadBegin()", self._videoUrl)
  if self._wtVideoProgressBar then
    self._wtVideoProgressBar:SwitchPanelState(VideoPanelState.DOWNLOADING)
    self._wtVideoProgressBar:StartDownload(nowSize, totalSize)
  end
end

-- Original source @CommonVideoComponent.lua, lines 365-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnMediaResDownloadSizeUpdate]
CommonVideoComponent.OnMediaResDownloadSizeUpdate = function(self, nowSize, totalSize)
  if self._wtVideoProgressBar then
    self._wtVideoProgressBar:UpdateDownloadSize(nowSize, totalSize)
  end
end

-- Original source @CommonVideoComponent.lua, lines 372-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnMediaResDownloadEnd]
CommonVideoComponent.OnMediaResDownloadEnd = function(self, bIsSuccess)
  if not self._wtVideoProgressBar then
    logerror("[CommonVideoComponent][OnMediaResDownloadEnd]", "Progress Bar Init Failed!")
    return
  end
  if not self._bNeedProgressBar then
    self._wtVideoProgressBar:Collapsed()
  end
  if not self._isDownloading or not bIsSuccess then
    self._wtVideoProgressBar:SwitchPanelState(VideoPanelState.DOWNLOAD_FAILED)
    return
  end
  self._wtVideoProgressBar:SwitchPanelState(VideoPanelState.READY)
  self._wtVideoProgressBar:StartPlay(self._cachedRowName)
end

-- Original source @CommonVideoComponent.lua, lines 394-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:PlayOrPauseVideo]
CommonVideoComponent.PlayOrPauseVideo = function(self)
  if not IsHD() then
    return
  end
  if not self._wtVideoProgressBar then
    logerror("[CommonVideoComponent][PlayOrPauseVideo]", "Progress Bar Init Failed!")
    return
  end
  self._wtVideoProgressBar:OnVideoPanelClicked()
end

-- Original source @CommonVideoComponent.lua, lines 408-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnSubtitlesSync]
CommonVideoComponent.OnSubtitlesSync = function(self, status, subtitles)
  self._webMediaSubtitles:SetVisibility(status)
  self._webMediaSubtitles:SetText(subtitles)
end

-- Original source @CommonVideoComponent.lua, lines 414-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent][string:OnMediaPlayStatsReported]
CommonVideoComponent.OnMediaPlayStatsReported = function(self, stats)
  loginfo("CommonVideoComponent:OnMediaPlayStatsReported", stats)
  if rawget(Server, "ShopServer") then
    Server.ShopServer:ReportMediaPlayStats(stats)
  else
    logerror("CommonVideoComponent:OnMediaPlayStatsReported, Server.ShopServer is nil")
  end
end

return CommonVideoComponent
