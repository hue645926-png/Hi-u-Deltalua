-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView
-- Debug sources: @CommonVideoChangeView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoChangeView = {}

-- Original source @CommonVideoChangeView.lua, lines 15-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:Ctor]
CommonVideoChangeView.Ctor = function(self)
  self.aniDelayTime = 3
  self.aniLastTime = 2
  self.checkTime = 5
  self._mediaImage = self:Wnd("DFCommonMediaView", UIMediaImage)
  self._mediaImage:Collapsed()
  self._skipBtn = self:Wnd("wt_SkipBtn", UIWidgetBase)
  self._skipBtn:Event("OnClicked", self.OnCloseBtnClicked, self)
  self._skipBtn:Collapsed()
  self._wtLoadingCoverRoot = self:Wnd("wt_loadingCover", UIWidgetBase)
end

-- Original source @CommonVideoChangeView.lua, lines 36-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:OnShow]
CommonVideoChangeView.OnShow = function(self)
  if self._isOnPlayEndHandle then
    self._isOnPlayEndHandle = nil
  end
  if self._isPlayAnimHandle then
    self._isPlayAnimHandle = nil
  end
  if self._isLoadingCoverHandle then
    self._isLoadingCoverHandle = nil
  end
  self._isOnPlayEndHandle = Timer.DelayCall(self.checkTime, function()
    self:OnPlayEnd()
  end)
  self._isPlayAnimHandle = Timer.DelayCall(self.aniDelayTime, function()
    if self._wtLoadingCoverRoot == nil and self._mediaImage ~= nil then
      return
    end
    self._wtLoadingCoverRoot:Visible()
    if isvalid(self._mediaImage) and not hasdestroy(self._mediaImage) then
      self._mediaImage:Collapsed()
    end
    self:PlayAnimation(self.WBP_CommonFullScreenVideo_Change2, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
  end)
  self._isLoadingCoverHandle = Timer.DelayCall(self.checkTime, function()
    if self._wtLoadingCoverRoot == nil then
      return
    end
    self._wtLoadingCoverRoot:Collapsed()
  end)
end

-- Original source @CommonVideoChangeView.lua, lines 72-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:OnInitExtraData]
CommonVideoChangeView.OnInitExtraData = function(self, rowName, aniDelayTime, aniLastTime)
  local videoConfigData = Module.CommonWidget.Field:GetVideoConfigData(rowName)
  if not videoConfigData then
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.VideoConfigError, rowName), 3)
    return
  end
  if aniDelayTime ~= nil and aniLastTime ~= nil then
    self.aniDelayTime = aniDelayTime
    self.aniLastTime = aniLastTime
    self.checkTime = aniDelayTime + aniLastTime
  end
  self._mediaImage:Visible()
  if self._mediaImage and self._mediaImage.EnableCGMediaPlay and not self._mediaImage:EnableCGMediaPlay() then
    logerror("CommonVideoChangeView:OnInitExtraData, Device not allowed CG play!")
    Timer.DelayCall(0.1, function()
      self:OnPlayEnd()
    end)
    return
  end
  self._mediaImage:Play(rowName)
end

-- Original source @CommonVideoChangeView.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:OnClose]
CommonVideoChangeView.OnClose = function(self)
end

-- Original source @CommonVideoChangeView.lua, lines 106-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:OnNavBack]
CommonVideoChangeView.OnNavBack = function(self)
  loginfo("CommonVideoChangeView:OnNavBack()")
  if self._mediaImage then
    self._mediaImage:StopMedia(true)
  end
  return true
end

-- Original source @CommonVideoChangeView.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:OnCloseBtnClicked]
CommonVideoChangeView.OnCloseBtnClicked = function(self)
  if self._mediaImage then
    self._mediaImage:StopMedia(true)
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonVideoChangeView.lua, lines 123-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:OnHide]
CommonVideoChangeView.OnHide = function(self)
  if self._isOnPlayEndHandle then
    Timer.CancelDelay(self._isOnPlayEndHandle)
    self._isOnPlayEndHandle = nil
  end
  if self._isPlayAnimHandle then
    Timer.CancelDelay(self._isPlayAnimHandle)
    self._isPlayAnimHandle = nil
  end
  if self._isLoadingCoverHandle then
    Timer.CancelDelay(self._isLoadingCoverHandle)
    self._isLoadingCoverHandle = nil
  end
end

-- Original source @CommonVideoChangeView.lua, lines 137-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoChangeView][string:OnPlayEnd]
CommonVideoChangeView.OnPlayEnd = function(self)
  if self._mediaImage then
    self._mediaImage:StopMedia(false)
  end
  if self._isOnPlayEndHandle then
    Timer.CancelDelay(self._isOnPlayEndHandle)
    self._isOnPlayEndHandle = nil
  end
  if self._isPlayAnimHandle then
    Timer.CancelDelay(self._isPlayAnimHandle)
    self._isPlayAnimHandle = nil
  end
  if self._isLoadingCoverHandle then
    Timer.CancelDelay(self._isLoadingCoverHandle)
    self._isLoadingCoverHandle = nil
  end
  Facade.UIManager:CloseUI(self)
end

return CommonVideoChangeView
