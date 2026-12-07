-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget
-- Debug sources: @MusicPlayerWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MusicPlayerWidget = {}

-- Original source @MusicPlayerWidget.lua, lines 10-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:Ctor]
MusicPlayerWidget.Ctor = function(self)
  self._wtPreviewBtn = self:Wnd("DFButton_Previous", UIButton)
  self._wtPreviewBtn:Event("OnClicked", self.OnClickedPreviewBtn, self)
  self._wtPauseOrPlayBtn = self:Wnd("DFButton_PauseOrPlay", UIButton)
  self._wtPauseOrPlayBtn:Event("OnClicked", self.OnClickedPauseOrPlayBtn, self)
  self._wtPauseOrPlayIcon = self:Wnd("DFImage_Icon_01", UIImage)
  self._wtNextBtn = self:Wnd("DFButton_Next", UIButton)
  self._wtNextBtn:Event("OnClicked", self.OnClickedNextBtn, self)
  self._wtListBtn = self:Wnd("DFButton_List", UIButton)
  self._wtListBtn:Event("OnClicked", self.OnClickedListBtn, self)
  self._wtMainIcon = self:Wnd("Image_Icon", UIImage)
  self._wtTitle = self:Wnd("DFTextBlock_78", UITextBlock)
  self._wtDesc = self:Wnd("DFCommonTextBlock_91", UITextBlock)
  self._parentWidget = nil
end

-- Original source @MusicPlayerWidget.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnShowBegin]
MusicPlayerWidget.OnShowBegin = function(self)
  self:RegisterEvents()
end

-- Original source @MusicPlayerWidget.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnHide]
MusicPlayerWidget.OnHide = function(self)
  self:UnregisterEvents()
  self._parentWidget = nil
end

-- Original source @MusicPlayerWidget.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:RegisterEvents]
MusicPlayerWidget.RegisterEvents = function(self)
  self:AddLuaEvent(Module.MusicPlayer.Config.Events.evtOnMusicPlayerPlayStateChange, self.OnMusicPlayStateChanged, self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadProgress, self.OnDownloadedChanged, self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self.OnDownloadedChanged, self)
end

-- Original source @MusicPlayerWidget.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:UnregisterEvents]
MusicPlayerWidget.UnregisterEvents = function(self)
  self:RemoveLuaEvent(Module.MusicPlayer.Config.Events.evtOnMusicPlayerPlayStateChange)
  self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadProgress)
  self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult)
end

-- Original source @MusicPlayerWidget.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnDownloadedChanged]
MusicPlayerWidget.OnDownloadedChanged = function(self, packageName)
  local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
  if packageName == musicModuleName then
    self:_RefreshIcon()
  end
end

-- Original source @MusicPlayerWidget.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnMusicPlayStateChanged]
MusicPlayerWidget.OnMusicPlayStateChanged = function(self, evtName, evtState)
  self:RefreshView()
end

-- Original source @MusicPlayerWidget.lua, lines 60-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:RefreshView]
MusicPlayerWidget.RefreshView = function(self)
  local curMusicData = MusicPlayerWidgetLogic.GetCurMusicData()
  if not curMusicData then
    logerror("[MusicPlayerWidget:OnShowBegin] curMusicData is nil")
    return
  end
  self._wtMainIcon:AsyncSetImagePath(curMusicData.Icon)
  self._wtTitle:SetText(curMusicData.Name)
  self._wtDesc:SetText(curMusicData.Desc)
  self:_RefreshIcon()
end

-- Original source @MusicPlayerWidget.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:SetParentWidget]
MusicPlayerWidget.SetParentWidget = function(self, inParentWidget)
  self._parentWidget = inParentWidget
end

-- Original source @MusicPlayerWidget.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnClickedPreviewBtn]
MusicPlayerWidget.OnClickedPreviewBtn = function(self)
  MusicPlayerWidgetLogic.PreMusic()
  self:_RefreshIcon()
end

-- Original source @MusicPlayerWidget.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnClickedPauseOrPlayBtn]
MusicPlayerWidget.OnClickedPauseOrPlayBtn = function(self)
  local curEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  MusicPlayerWidgetLogic.ClickedControlBtn_Implement(curEvtName)
  self:_RefreshIcon()
end

-- Original source @MusicPlayerWidget.lua, lines 88-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnClickedNextBtn]
MusicPlayerWidget.OnClickedNextBtn = function(self)
  MusicPlayerWidgetLogic.NextMusic()
  self:_RefreshIcon()
end

-- Original source @MusicPlayerWidget.lua, lines 93-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:OnClickedListBtn]
MusicPlayerWidget.OnClickedListBtn = function(self)
  local bIsDownloaded = MusicPlayerWidgetLogic.IsMusicDownloaded()
  if not bIsDownloaded then
    local tipsContext = StringUtil.Key2StrFormat(Module.MusicPlayer.Config.Loc.DownloadTips, {
      totalSize = MusicPlayerWidgetLogic.GetMusicPackageSize()
    })
    Module.CommonTips:ShowConfirmWindow(tipsContext, function()
      local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
      Module.LitePackage:ShowMainPanel(nil, musicModuleName)
    end)
    return
  end
  local fOnCreatedMusicPlayerPop = CreateCallBack(function(self)
    if self and self._parentWidget then
      local isHd = IsHD()
      if isHd then
        Facade.UIManager:CloseUI(self._parentWidget)
      end
    end
  end, self)
  MusicPlayerWidgetLogic.ShowMusicDetailPanel(fOnCreatedMusicPlayerPop)
end

-- Original source @MusicPlayerWidget.lua, lines 117-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.UI.MusicPlayerWidget][string:_RefreshIcon]
MusicPlayerWidget.RefreshIcon = function(self)
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if not curMusicEvtName then
    logerror("[MusicPlayerWidget:OnShowBegin] curMusicEvtName is nil")
    return
  end
  MusicPlayerWidgetLogic.SetPlayAndPauseIcon(self._wtPauseOrPlayIcon, curMusicEvtName)
end

return MusicPlayerWidget
