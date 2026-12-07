-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem
-- Debug sources: @ModeHallBigItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeHallBigItem = {}

-- Original source @ModeHallBigItem.lua, lines 10-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:Ctor]
ModeHallBigItem.Ctor = function(self)
  self._wtTabBtn = self:Wnd("DFButton_0", UIButton)
  if IsHD() then
    self._wtTabBtn:Event("OnHovered", self._OnHovered, self)
  end
  self._wtImage = self:Wnd("Image_Bg", UIImage)
  self._wtSmallTitleImage = self:Wnd("Image_Icon", UIImage)
  self._wtHoverPanel = self:Wnd("Panel_Hover", UIWidgetBase)
  self._wtHoverModeTitle = self:Wnd("DFTextBlock_45", UITextBlock)
  self._wtHoverModeDetail = self:Wnd("DFTextBlock_141", UITextBlock)
  self._wtHoverLockImage = self:Wnd("DFImage_Lock", UIWidgetBase)
  self._wtDownloadBtn = self:Wnd("DFButton", UIButton)
  self._wtDownloadBtn:SelfHitTestInvisible()
  self._wtDownloadPanel = self:Wnd("Panel_Download", UIWidgetBase)
  self._wtWaitDownloadPanel = self:Wnd("Download_01", UIWidgetBase)
  self._wtDownloadingPanel = self:Wnd("Download_02", UIWidgetBase)
  self._wtDownloadProgressImage = self:Wnd("DFImage_Progress", UIImage)
  self._wtDownloadText = self:Wnd("DFTextBlock_ProgressNum", UITextBlock)
  self._wtMPImage1 = self:Wnd("Image_Icon_1", UIWidgetBase)
  self._wtMPImage2 = self:Wnd("Image_Icon_2", UIWidgetBase)
  self._wtMPImage3 = self:Wnd("Image_Icon_3", UIWidgetBase)
  self._wtSOLImage1 = self:Wnd("Image_Icon_4", UIWidgetBase)
  self._wtSOLImage2 = self:Wnd("Image_Icon_5", UIWidgetBase)
  self._wtSOLImage3 = self:Wnd("Image_Icon_6", UIWidgetBase)
  self._mediaImage = self:Wnd("CommonVideoComponent", CommonVideoComponent)
  self._mediaImage:InitComponent(false)
  self._selected = false
  self.index = -1
  self._wtHoverPanel:Collapsed()
  self:SkipAnimation(self.WBP_ModeHall_BigItem_levitate_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:SetNeedDownload(false)
end

-- Original source @ModeHallBigItem.lua, lines 47-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetIsMP]
ModeHallBigItem.SetIsMP = function(self, bIsMP)
  if bIsMP then
    self._wtMPImage1:SelfHitTestInvisible()
    self._wtMPImage2:SelfHitTestInvisible()
    self._wtMPImage3:SelfHitTestInvisible()
    self._wtSOLImage1:Collapsed()
    self._wtSOLImage2:Collapsed()
    self._wtSOLImage3:Collapsed()
  else
    self._wtMPImage1:Collapsed()
    self._wtMPImage2:Collapsed()
    self._wtMPImage3:Collapsed()
    self._wtSOLImage1:SelfHitTestInvisible()
    self._wtSOLImage2:SelfHitTestInvisible()
    self._wtSOLImage3:SelfHitTestInvisible()
  end
end

-- Original source @ModeHallBigItem.lua, lines 65-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:OnClose]
ModeHallBigItem.OnClose = function(self)
  if isvalid(self._mediaImage) then
    self._mediaImage:Stop()
  end
end

-- Original source @ModeHallBigItem.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetClickEvent]
ModeHallBigItem.SetClickEvent = function(self, fcallback, Inst, ...)
  self._wtTabBtn:Event("OnClicked", fcallback, Inst, ...)
end

-- Original source @ModeHallBigItem.lua, lines 75-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetData]
ModeHallBigItem.SetData = function(self, data)
  if data then
    self._data = data
    self:SetIndex(data.ID)
    self:RefreshText()
    self:SetImage(data.ImagePath)
    self:SetMedia(data.VideoName)
  end
end

-- Original source @ModeHallBigItem.lua, lines 85-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:RefreshText]
ModeHallBigItem.RefreshText = function(self)
  if self._data then
    local title = self._data.ModeTitle
    self:SetTitleAndDetail(title, self._data.ModeDetail)
  end
end

-- Original source @ModeHallBigItem.lua, lines 93-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:GetModeName]
ModeHallBigItem.GetModeName = function(self)
  return self._data and self._data.ModeTitle or ""
end

-- Original source @ModeHallBigItem.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetTitleAndDetail]
ModeHallBigItem.SetTitleAndDetail = function(self, title, detail)
  self._wtHoverModeTitle:SetText(title)
  self._wtHoverModeDetail:SetText(detail)
end

-- Original source @ModeHallBigItem.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:RefreshDetail]
ModeHallBigItem.RefreshDetail = function(self)
  if self._data then
    local detail = self._data.ModeDetail
    self._wtHoverModeDetail:SetText(detail)
  end
end

-- Original source @ModeHallBigItem.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetIndex]
ModeHallBigItem.SetIndex = function(self, index)
  self.index = index
end

-- Original source @ModeHallBigItem.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetMedia]
ModeHallBigItem.SetMedia = function(self, media)
  self._media = media
end

-- Original source @ModeHallBigItem.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetImage]
ModeHallBigItem.SetImage = function(self, path)
  self._wtImage:AsyncSetImagePath(path, false)
end

-- Original source @ModeHallBigItem.lua, lines 122-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:Selected]
ModeHallBigItem.Selected = function(self)
  if not self._selected then
    self:PlayHoveredAnim()
  end
  self._selected = true
end

-- Original source @ModeHallBigItem.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:Unselect]
ModeHallBigItem.Unselect = function(self)
  if self._selected then
    self:PlayUnhoveredAnim()
  end
  self._selected = false
end

-- Original source @ModeHallBigItem.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:_OnHovered]
ModeHallBigItem.OnHovered = function(self)
  Module.IrisSafeHouse.Config.evtSelectMode:Invoke(self.index)
end

-- Original source @ModeHallBigItem.lua, lines 140-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:PlayHoveredAnim]
ModeHallBigItem.PlayHoveredAnim = function(self, bRestore)
  bRestore = setdefault(bRestore, false)
  if self._media ~= "" and isvalid(self._mediaImage) and Module.CommonWidget:IsMediaFileValid(self._media) then
    self._wtHoverPanel:SelfHitTestInvisible()
    self._mediaImage:Play(self._media)
  else
    self._wtHoverPanel:Collapsed()
  end
  if self:IsAnimationPlaying(self.WBP_ModeHall_BigItem_levitate_out) then
    self:StopAnimation(self.WBP_ModeHall_BigItem_levitate_out)
  end
  self:PlayAnimation(self.WBP_ModeHall_BigItem_levitate, 0, 1, EUMGSequencePlayMode.Forward, 1, bRestore)
  self:RefreshDetail()
end

-- Original source @ModeHallBigItem.lua, lines 155-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:PlayUnhoveredAnim]
ModeHallBigItem.PlayUnhoveredAnim = function(self, bRestore)
  bRestore = setdefault(bRestore, false)
  if isvalid(self._mediaImage) then
    self._mediaImage:Stop()
  end
  self._wtHoverPanel:Collapsed()
  if self:IsAnimationPlaying(self.WBP_ModeHall_BigItem_levitate) then
    self:StopAnimation(self.WBP_ModeHall_BigItem_levitate)
  end
  self:PlayAnimation(self.WBP_ModeHall_BigItem_levitate_out, 0, 1, EUMGSequencePlayMode.Forward, 1, bRestore)
end

-- Original source @ModeHallBigItem.lua, lines 167-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetUnLocked]
ModeHallBigItem.SetUnLocked = function(self, bIsUnLocked)
  if bIsUnLocked then
    self._wtHoverLockImage:Collapsed()
  else
    self._wtHoverLockImage:SelfHitTestInvisible()
  end
end

-- Original source @ModeHallBigItem.lua, lines 175-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:PlayMedia]
ModeHallBigItem.PlayMedia = function(self, media)
  if isvalid(self._mediaImage) then
    self._mediaImage:Play(media)
  end
end

-- Original source @ModeHallBigItem.lua, lines 181-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetNeedDownload]
ModeHallBigItem.SetNeedDownload = function(self, bNeedDownload)
  if bNeedDownload then
    self._wtDownloadPanel:SelfHitTestInvisible()
  else
    self._wtDownloadPanel:Collapsed()
  end
end

-- Original source @ModeHallBigItem.lua, lines 189-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetDownloading]
ModeHallBigItem.SetDownloading = function(self, bDownloading)
  if bDownloading then
    self._wtDownloadingPanel:SelfHitTestInvisible()
    self._wtWaitDownloadPanel:Collapsed()
  else
    self._wtDownloadingPanel:Collapsed()
    self._wtWaitDownloadPanel:SelfHitTestInvisible()
  end
end

-- Original source @ModeHallBigItem.lua, lines 199-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetDownloadInfo]
ModeHallBigItem.SetDownloadInfo = function(self, downloadInfo)
  local progress = downloadInfo.PercentValue and downloadInfo.PercentValue / 100 or 0
  self._wtDownloadText:SetText(string.format("%s%%", math.floor(progress * 100)))
  local matIns = self._wtDownloadProgressImage:GetDynamicMaterial()
  if matIns then
    matIns:SetScalarParameterValue("Progress", progress)
  end
end

-- Original source @ModeHallBigItem.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetTitleImage]
ModeHallBigItem.SetTitleImage = function(self, path)
  self._wtSmallTitleImage:AsyncSetImagePath(path, false)
end

-- Original source @ModeHallBigItem.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetPos]
ModeHallBigItem.SetPos = function(self, pos)
  self._pos = pos
end

-- Original source @ModeHallBigItem.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:GetPos]
ModeHallBigItem.GetPos = function(self)
  return self._pos or 0
end

-- Original source @ModeHallBigItem.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:GetGameMode]
ModeHallBigItem.GetGameMode = function(self)
  return self._data and self._data.MatchModeID or 0
end

-- Original source @ModeHallBigItem.lua, lines 233-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:SetFriendPlayingData]
ModeHallBigItem.SetFriendPlayingData = function(self, displayCount, sampleFriendIds)
  self._friendPlayingCount = displayCount or 0
  self._friendPlayingIds = sampleFriendIds or {}
  if self._friendPlayingCount > 0 then
    loginfo("[ModeHallBigItem] FriendPlaying mode=", self:GetGameMode(), "count=", self._friendPlayingCount, "sampleIds=", table.concat(self._friendPlayingIds, ","))
  end
end

-- Original source @ModeHallBigItem.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:GetFriendPlayingCount]
ModeHallBigItem.GetFriendPlayingCount = function(self)
  return self._friendPlayingCount or 0
end

-- Original source @ModeHallBigItem.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallBigItem][string:GetFriendPlayingIds]
ModeHallBigItem.GetFriendPlayingIds = function(self)
  return self._friendPlayingIds or {}
end

return ModeHallBigItem
