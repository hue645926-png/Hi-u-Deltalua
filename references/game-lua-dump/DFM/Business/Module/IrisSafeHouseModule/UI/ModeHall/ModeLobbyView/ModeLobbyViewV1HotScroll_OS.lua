-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView
-- Debug sources: @ModeLobbyViewV1HotScroll_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeLobbyView = {}

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 532-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:InitActivityModeData]
ModeLobbyView.InitActivityModeData = function(self)
  trunkInit(self)
  if not ModeLobbyViewV1HotScroll_OS.IsEnabled() then
    return
  end
  _ReloadHotList(self)
  if #(self._activityModeData or {}) > 0 and self._wtActivityModePanel then
    self._wtActivityModePanel:SelfHitTestInvisible()
  elseif self._wtActivityModePanel then
    self._wtActivityModePanel:Hidden()
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 546-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RefreshActivityModeItem]
ModeLobbyView.RefreshActivityModeItem = function(self)
  if ModeLobbyViewV1HotScroll_OS.RefreshScrollCards(self) then
    if not IsBuildRegionCN() and self.RefreshFriendPlayingData then
      self:RefreshFriendPlayingData()
    end
    _ReapplySelectedActivityCard(self)
    return
  end
  trunkRefresh(self)
  _ReapplySelectedActivityCard(self)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 559-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnCultureChanged]
ModeLobbyView.OnCultureChanged = function(self)
  trunkCulture(self)
  if ModeLobbyViewV1HotScroll_OS.IsEnabled() then
    self:RefreshActivityModeItem()
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 567-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RefreshBtnState]
ModeLobbyView.RefreshBtnState = function(self, selectedIndex, bSelect)
  local mode = self.GetModeByID and self:GetModeByID(selectedIndex)
  if _ShouldSuppressV1HotCardMedia(mode) then
    local savedVideo = mode.VideoName
    mode.VideoName = ""
    trunkRefreshBtnState(self, selectedIndex, bSelect)
    mode.VideoName = savedVideo
    return
  end
  trunkRefreshBtnState(self, selectedIndex, bSelect)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 580-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_RefreshModeBtnStatus]
ModeLobbyView.RefreshModeBtnStatus = function(self)
  trunkRefreshModeBtnStatus(self)
  _HideBlackHawkForV1HD(self)
  _ClearAllHotScrollCardLocks(self)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 588-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:CheckResourceNeedDownload]
ModeLobbyView.CheckResourceNeedDownload = function(self)
  trunkCheckDownload(self)
  _RefreshPermanentDownloadUI(self)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 594-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnPlayBtnClicked]
ModeLobbyView.OnPlayBtnClicked = function(self, bIgnoredUnlockState, bCheckConfirmPop)
  if _GuardDownloadBeforeEnter(self) then
    return
  end
  if not IsHD() and ModeLobbyViewV1HotScroll_OS.IsEnabled() then
    local mode = self.GetModeByID and self:GetModeByID(self._selectedIndex)
    local isMpHotRow = _LogicFn("IsV1MpHotActivityRow")
    if mode and isMpHotRow and isMpHotRow(mode) then
      _TryEnterMPHotTab(self, mode)
      return
    end
  end
  trunkPlay(self, bIgnoredUnlockState, bCheckConfirmPop)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 611-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnActivityModeItemClicked]
ModeLobbyView.OnActivityModeItemClicked = function(self, index)
  trunkActivityClick(self, index)
  if ModeLobbyViewV1HotScroll_OS.IsEnabled() and not IsHD() then
    _RefreshPermanentDownloadUI(self)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 619-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnBattleFieldBtnClicked]
ModeLobbyView.OnBattleFieldBtnClicked = function(self)
  trunkBF(self)
  if ModeLobbyViewV1HotScroll_OS.IsEnabled() and not IsHD() then
    _RefreshPermanentDownloadUI(self)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 627-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnIrisWorldBtnClicked]
ModeLobbyView.OnIrisWorldBtnClicked = function(self)
  trunkSOL(self)
  if ModeLobbyViewV1HotScroll_OS.IsEnabled() and not IsHD() then
    _RefreshPermanentDownloadUI(self)
  end
end

return ModeLobbyView
