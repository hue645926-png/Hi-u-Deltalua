-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>
-- Debug sources: @ModeLobbyViewV1HotScroll_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeLobbyViewV1HotScroll_truncated = {}

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_LogicFn>.<upvalue:_GetLogic>
ModeLobbyViewV1HotScroll_truncated.Install = function()
  return require("DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS")
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_LogicFn>
ModeLobbyViewV1HotScroll_truncated.Install__L21_28 = function(name)
  local fn = _GetLogic()[name]
  if type(fn) ~= "function" then
    logwarning("[ModeLobbyViewV1HotScroll_OS] ModeLobbyLogic_OS.", name, " missing")
    return nil
  end
  return fn
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:IsEnabled].<upvalue:_DirectLogin>
ModeLobbyViewV1HotScroll_truncated.IsEnabled = function()
  local ok, mod = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
  return ok and mod or nil
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 39-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_RefreshPermanentDownloadUI>.<upvalue:_PermanentModeNeedsDownload>
ModeLobbyViewV1HotScroll_truncated.Install__L39_54 = function(view, matchModeId)
  if IsHD() or not LiteDownloadManager:IsSupportLitePackage() then
    return false
  end
  local moduleName
  if matchModeId == MatchGameMode.TDMGameMode then
    moduleName = view._MPModuleName or LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  elseif matchModeId == MatchGameMode.WorldGameMode then
    moduleName = view._SOLModuleName or LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  else
    return false
  end
  return not LiteDownloadManager:IsDownloadedByModuleName(moduleName)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 59-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_RefreshPermanentDownloadUI>.<upvalue:_GetSelectedDownloadCamp>
ModeLobbyViewV1HotScroll_truncated.Install__L59_81 = function(view)
  local getMode = view.GetModeByID
  if not getMode then
    return nil
  end
  local mode = getMode(view, view._selectedIndex)
  if not mode then
    return nil
  end
  if not mode.IsActivityMode then
    if mode.MatchModeID == MatchGameMode.TDMGameMode or mode.MatchModeID == MatchGameMode.WorldGameMode then
      return mode.MatchModeID
    end
    return nil
  end
  local resolveCamp = _LogicFn("ResolveModeHallCamp")
  local camp = resolveCamp and resolveCamp(mode.MatchModeID, mode)
  if camp == MatchGameMode.TDMGameMode or camp == MatchGameMode.WorldGameMode then
    return camp
  end
  return nil
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 85-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_RefreshPermanentDownloadUI>
ModeLobbyViewV1HotScroll_truncated.Install__L85_127 = function(view)
  if not ModeLobbyViewV1HotScroll_OS.IsEnabled() or IsHD() then
    return
  end
  if not LiteDownloadManager:IsSupportLitePackage() then
    return
  end
  local bMPNeed = _PermanentModeNeedsDownload(view, MatchGameMode.TDMGameMode)
  local bSOLNeed = _PermanentModeNeedsDownload(view, MatchGameMode.WorldGameMode)
  view._bMPNeedDownload = bMPNeed
  view._bSOLNeedDownload = bSOLNeed
  if view._wtBattleFieldBtn and view._wtBattleFieldBtn.SetNeedDownload then
    view._wtBattleFieldBtn:SetNeedDownload(bMPNeed)
  end
  if view._wtIrisWorldBtn and view._wtIrisWorldBtn.SetNeedDownload then
    view._wtIrisWorldBtn:SetNeedDownload(bSOLNeed)
  end
  local selCamp = _GetSelectedDownloadCamp(view)
  local selMp = selCamp == MatchGameMode.TDMGameMode
  local selSol = selCamp == MatchGameMode.WorldGameMode
  local cfg = Module.IrisSafeHouse and Module.IrisSafeHouse.Config
  if not view._wtPlayBtn then
    return
  end
  if bMPNeed and selMp and view._wtCommonDownloadBtn and cfg and cfg.Loc then
    view._wtCommonDownloadBtn:RefreshDownloadState(view._MPModuleName, cfg.Loc.BFModeTitle)
    view._wtPlayBtn:Collapsed()
    view._wtCommonDownloadBtn:Visible()
  elseif bSOLNeed and selSol and view._wtCommonDownloadBtn and cfg and cfg.Loc then
    view._wtCommonDownloadBtn:RefreshDownloadState(view._SOLModuleName, cfg.Loc.IrisModeTitle)
    view._wtPlayBtn:Collapsed()
    view._wtCommonDownloadBtn:Visible()
  else
    if view._wtCommonDownloadBtn then
      view._wtCommonDownloadBtn:Collapsed()
    end
    view._wtPlayBtn:Visible()
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 132-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_GuardDownloadBeforeEnter>
ModeLobbyViewV1HotScroll_truncated.Install__L132_146 = function(view)
  local getMode = view.GetModeByID
  if not getMode then
    return false
  end
  local mode = getMode(view, view._selectedIndex)
  if not mode then
    return false
  end
  local tryBlock = _LogicFn("TryBlockEnterForLiteDownload")
  if tryBlock then
    return tryBlock(mode) == true
  end
  return false
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 148-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:IsEnabled]
ModeLobbyViewV1HotScroll_truncated.IsEnabled__L148_157 = function()
  if not REGION_OVERSEAS then
    return false
  end
  local dl = _DirectLogin()
  if dl and dl.IsV2 and dl.IsV2() then
    return false
  end
  return true
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 160-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_HideBlackHawkForV1HD>
ModeLobbyViewV1HotScroll_truncated.Install__L160_171 = function(view)
  if not ModeLobbyViewV1HotScroll_OS.IsEnabled() or not IsHD() then
    return
  end
  if view._wtBlackHawkModePanel then
    view._wtBlackHawkModePanel:Collapsed()
  end
  if view._wtBlackHawkBtn then
    view._wtBlackHawkBtn:Collapsed()
  end
  view._bIsBlackHawkUnlocked = false
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 174-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:RefreshScrollCards].<upvalue:_ReloadHotList>
ModeLobbyViewV1HotScroll_truncated.RefreshScrollCards = function(view)
  local ensureBoard = _LogicFn("EnsureTDMMapBoardForHotTab")
  if ensureBoard then
    ensureBoard()
  end
  local getList = _LogicFn("GetV1ActivityModeList")
  if not getList then
    logerror("[ModeLobbyViewV1HotScroll_OS] GetV1ActivityModeList missing, keep trunk _activityModeData count=", #(view._activityModeData or {}))
    view._osV1HotModeList = view._activityModeData or {}
    return
  end
  local list = getList() or {}
  view._osV1HotModeList = list
  view._activityModeData = list
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 192-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:RefreshScrollCards].<upvalue:_RefreshHotCardLockState>
ModeLobbyViewV1HotScroll_truncated.RefreshScrollCards__L192_196 = function(item)
  if item and item.SetUnLocked then
    item:SetUnLocked(true)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 201-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:RefreshScrollCards].<upvalue:_ShouldSuppressV1HotCardMedia>
ModeLobbyViewV1HotScroll_truncated.RefreshScrollCards__L201_211 = function(row)
  if not (IsHD() and ModeLobbyViewV1HotScroll_OS.IsEnabled()) or not row then
    return false
  end
  if row.VideoName == "ModeHall_HotZone" then
    return true
  end
  local gameRule = Module.GameMode and Module.GameMode.GetGameRuleByMatchModeId and Module.GameMode:GetGameRuleByMatchModeId(row.MatchModeID)
  return gameRule == MatchGameRule.ArenaGameRule
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 213-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_ClearAllHotScrollCardLocks>
ModeLobbyViewV1HotScroll_truncated.Install__L213_223 = function(view)
  if not ModeLobbyViewV1HotScroll_OS.IsEnabled() then
    return
  end
  local cnt = view.OnGetActivityModeItemCount and view:OnGetActivityModeItemCount() or 0
  for i = 1, cnt do
    local itemIns = Facade.UIManager:GetSubUI(view, UIName2ID.ModeHallSmallItem, i)
    local item = itemIns and getfromweak(itemIns)
    _RefreshHotCardLockState(item)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 228-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_TryEnterMPHotTab>
ModeLobbyViewV1HotScroll_truncated.Install__L228_241 = function(view, data)
  local tryEnter = _LogicFn("TryEnterMpHotActivity")
  if not tryEnter then
    logerror("[ModeLobbyViewV1HotScroll_OS] TryEnterMpHotActivity missing")
    return
  end
  tryEnter(data, function(doJump)
    if view.CheckIsInRoomOrTeam then
      view:CheckIsInRoomOrTeam(MatchGameMode.TDMGameMode, doJump)
    else
      doJump()
    end
  end)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 245-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:RefreshScrollCards].<upvalue:_OnV1HotCardClicked>
ModeLobbyViewV1HotScroll_truncated.RefreshScrollCards__L245_278 = function(view, configId)
  local cnt = view.OnGetActivityModeItemCount and view:OnGetActivityModeItemCount() or 0
  for i = 1, cnt do
    local itemIns = Facade.UIManager:GetSubUI(view, UIName2ID.ModeHallSmallItem, i)
    local item = itemIns and getfromweak(itemIns)
    if item and item.CheckIsSameByID and item:CheckIsSameByID(configId) then
      local matchModeId = item.GetMatchModeID and item:GetMatchModeID() or 0
      local count = item.GetFriendPlayingCount and item:GetFriendPlayingCount() or 0
      if 0 < count then
        local ids = item.GetFriendPlayingIds and item:GetFriendPlayingIds() or {}
        local ok, Tracker = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS")
        if ok and Tracker and Tracker.ReportFriendPlayingClicked then
          Tracker.ReportFriendPlayingClicked(matchModeId, count, ids[1] or 0, matchModeId)
        end
      end
      break
    end
  end
  local mode = view.GetModeByID and view:GetModeByID(configId)
  local isMpHotRow = _LogicFn("IsV1MpHotActivityRow")
  if mode and isMpHotRow and isMpHotRow(mode) and IsHD() then
    if view.RefreshBtnState then
      view:RefreshBtnState(configId, true)
    end
    _TryEnterMPHotTab(view, mode)
    return
  end
  if view.OnActivityModeItemClicked then
    view:OnActivityModeItemClicked(configId)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 280-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:RefreshScrollCards].<upvalue:_BindBoardLockRefresh>
ModeLobbyViewV1HotScroll_truncated.RefreshScrollCards__L280_303 = function(view)
  if view._osV1BoardRefreshBound then
    return
  end
  local evt = Server.GameModeServer and Server.GameModeServer.Events and Server.GameModeServer.Events.evtOnTDMMapBoardInfoUpdated
  if not evt or not view.AddLuaEvent then
    return
  end
  view._osV1BoardRefreshBound = true
  view:AddLuaEvent(evt, function()
    if not ModeLobbyViewV1HotScroll_OS.IsEnabled() then
      return
    end
    local cnt = view.OnGetActivityModeItemCount and view:OnGetActivityModeItemCount() or 0
    for i = 1, cnt do
      local itemIns = Facade.UIManager:GetSubUI(view, UIName2ID.ModeHallSmallItem, i)
      local item = itemIns and getfromweak(itemIns)
      if item then
        _RefreshHotCardLockState(item)
      end
    end
  end, view)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 305-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:RefreshScrollCards]
ModeLobbyViewV1HotScroll_truncated.RefreshScrollCards__L305_369 = function(view)
  if not ModeLobbyViewV1HotScroll_OS.IsEnabled() then
    return false
  end
  if not view._wtActivityModeScrollBox then
    logerror("[ModeLobbyViewV1HotScroll_OS] DFScrollBox_1 missing")
    return true
  end
  _ReloadHotList(view)
  view._itemSize = nil
  Facade.UIManager:RemoveSubUIByParent(view, view._wtActivityModeScrollBox)
  local modeList = view._activityModeData or {}
  if #modeList == 0 then
    if view._wtActivityModePanel then
      view._wtActivityModePanel:Hidden()
    end
    return true
  end
  if view._wtActivityModePanel then
    view._wtActivityModePanel:SelfHitTestInvisible()
  end
  for i, row in ipairs(modeList) do
    local itemIns = Facade.UIManager:AddSubUI(view, UIName2ID.ModeHallSmallItem, view._wtActivityModeScrollBox, i)
    local item = getfromweak(itemIns)
    if item then
      item:SetPos(i + 3)
      item:SetData(row)
      if _ShouldSuppressV1HotCardMedia(row) and item.SetMedia then
        item:SetMedia("")
      end
      item:SetClickEvent(_OnV1HotCardClicked, view, row.ID)
      _RefreshHotCardLockState(item)
      local itemgeo = item.GetCachedGeometry and item:GetCachedGeometry()
      if not view._itemSize and itemgeo and 0 < itemgeo.Size.X then
        view._itemSize = itemgeo.Size.X
        view._itemPadding = view._itemPadding or 0
        view._itemSizeWithPadding = view._itemSize + view._itemPadding
        view._totalLength = view._itemSizeWithPadding * view:OnGetActivityModeItemCount()
        if not view._scrollLength then
          local geo = view._wtActivityModeScrollBox:GetCachedGeometry()
          if 0 < geo.Size.X then
            view._scrollLength = geo.Size.X
          end
        end
      end
    else
      logerror("[ModeLobbyViewV1HotScroll_OS] AddSubUI ModeHallSmallItem failed idx=", i)
    end
  end
  if view._hScrollTimer then
    Timer.CancelDelay(view._hScrollTimer)
    view._hScrollTimer = nil
  end
  if 0 < #modeList and view._onActivityScrollBoxScrolled then
    view._hScrollTimer = Timer.DelayCall(0.1, view._onActivityScrollBoxScrolled, view, 0)
  end
  _BindBoardLockRefresh(view)
  return true
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 374-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_ReapplySelectedActivityCard>
ModeLobbyViewV1HotScroll_truncated.Install__L374_385 = function(view)
  local idx = view._selectedIndex
  if not idx or idx < 1 then
    return
  end
  local mode = view.GetModeByID and view:GetModeByID(idx)
  if not mode or not mode.IsActivityMode then
    return
  end
  view._selectedIndex = -1
  view:RefreshBtnState(idx, true)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 394-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_InstallModeHallSmallItemPoolFix>
ModeLobbyViewV1HotScroll_truncated.Install__L394_515 = function()
  if _smallItemPoolFixInstalled or not REGION_OVERSEAS then
    return
  end
  local ModeHallSmallItem = require("DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem")
  _smallItemPoolFixInstalled = true

  function ModeHallSmallItem:_GetHoverAnim()
    return IsHD() and self.WBP_ModeHall_SmallItem_hover or self.WBP_ModeHall_SmallItem_hover_Mobile
  end

  function ModeHallSmallItem:_GetHoverOutAnim()
    return IsHD() and self.WBP_ModeHall_SmallItem_hover_out or self.WBP_ModeHall_SmallItem_hover_out_Mobile
  end

  function ModeHallSmallItem:_StopAllHoverAnims()
    if not self.StopAnimation then
      return
    end
    local hover = self:_GetHoverAnim()
    local hoverOut = self:_GetHoverOutAnim()
    if hover then
      self:StopAnimation(hover)
    end
    if hoverOut then
      self:StopAnimation(hoverOut)
    end
  end

  function ModeHallSmallItem:_SkipToUnselectedEnd()
    local hoverOut = self:_GetHoverOutAnim()
    if hoverOut and self.SkipAnimation then
      self:SkipAnimation(hoverOut, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end

  function ModeHallSmallItem:_CollapseDetailAndMedia()
    if isvalid(self._mediaImage) then
      self._mediaImage:Stop()
    end
    self._wtImage:SelfHitTestInvisible()
    self._wtMediaPanel:Collapsed()
    self._wtDetailPanel:Collapsed()
  end

  function ModeHallSmallItem:_InitVisualState()
    self._selected = false
    self:_CollapseDetailAndMedia()
    self:_StopAllHoverAnims()
    self:_SkipToUnselectedEnd()
  end

  function ModeHallSmallItem:ResetSelectedState()
    self:_InitVisualState()
  end

  function ModeHallSmallItem:OnOpen()
    self:ResetSelectedState()
  end

  function ModeHallSmallItem:OnHide()
    self:ResetSelectedState()
  end

  local trunkSetData = ModeHallSmallItem.SetData

  function ModeHallSmallItem:SetData(data)
    self:ResetSelectedState()
    trunkSetData(self, data)
  end

  function ModeHallSmallItem:Selected()
    if self._selected then
      return
    end
    self._selected = true
    self:PlayHoveredAnim()
  end

  function ModeHallSmallItem:Unselect()
    if not self._selected then
      return
    end
    self._selected = false
    self:PlayUnhoveredAnim()
  end

  function ModeHallSmallItem:PlayHoveredAnim(bRestore)
    bRestore = setdefault(bRestore, false)
    if self._media ~= "" and isvalid(self._mediaImage) and Module.CommonWidget:IsMediaFileValid(self._media) then
      self._wtMediaPanel:SelfHitTestInvisible()
      self._wtImage:Collapsed()
      self._mediaImage:Play(self._media)
    else
      self._wtMediaPanel:Collapsed()
      self._wtImage:SelfHitTestInvisible()
    end
    self._wtDetailPanel:SelfHitTestInvisible()
    local hoverOut = self:_GetHoverOutAnim()
    local hover = self:_GetHoverAnim()
    if hoverOut and self:IsAnimationPlaying(hoverOut) then
      self:StopAnimation(hoverOut)
    end
    if hover then
      self:PlayAnimation(hover, 0, 1, EUMGSequencePlayMode.Forward, 1, bRestore)
    end
  end

  function ModeHallSmallItem:PlayUnhoveredAnim(bRestore)
    bRestore = setdefault(bRestore, false)
    self:_CollapseDetailAndMedia()
    local hover = self:_GetHoverAnim()
    local hoverOut = self:_GetHoverOutAnim()
    if hover and self:IsAnimationPlaying(hover) then
      self:StopAnimation(hover)
    end
    if hoverOut then
      self:PlayAnimation(hoverOut, 0, 1, EUMGSequencePlayMode.Forward, 1, bRestore)
    end
  end

  loginfo("[ModeLobbyViewV1HotScroll_OS] ModeHallSmallItem pool/hover patch installed")
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 518-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install]
ModeLobbyViewV1HotScroll_truncated.Install__L518_633 = function()
  if _installed or not REGION_OVERSEAS then
    return
  end
  _installed = true
  _InstallModeHallSmallItemPoolFix()
  pcall(require, "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS")
  local ModeLobbyView = require("DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView")
  local trunkInit = ModeLobbyView.InitActivityModeData

  function ModeLobbyView:InitActivityModeData()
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

  local trunkRefresh = ModeLobbyView.RefreshActivityModeItem

  function ModeLobbyView:RefreshActivityModeItem()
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

  local trunkCulture = ModeLobbyView._OnCultureChanged

  function ModeLobbyView:_OnCultureChanged()
    trunkCulture(self)
    if ModeLobbyViewV1HotScroll_OS.IsEnabled() then
      self:RefreshActivityModeItem()
    end
  end

  local trunkRefreshBtnState = ModeLobbyView.RefreshBtnState

  function ModeLobbyView:RefreshBtnState(selectedIndex, bSelect)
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

  local trunkRefreshModeBtnStatus = ModeLobbyView._RefreshModeBtnStatus

  function ModeLobbyView:_RefreshModeBtnStatus()
    trunkRefreshModeBtnStatus(self)
    _HideBlackHawkForV1HD(self)
    _ClearAllHotScrollCardLocks(self)
  end

  local trunkCheckDownload = ModeLobbyView.CheckResourceNeedDownload

  function ModeLobbyView:CheckResourceNeedDownload()
    trunkCheckDownload(self)
    _RefreshPermanentDownloadUI(self)
  end

  local trunkPlay = ModeLobbyView.OnPlayBtnClicked

  function ModeLobbyView:OnPlayBtnClicked(bIgnoredUnlockState, bCheckConfirmPop)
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

  local trunkActivityClick = ModeLobbyView.OnActivityModeItemClicked

  function ModeLobbyView:OnActivityModeItemClicked(index)
    trunkActivityClick(self, index)
    if ModeLobbyViewV1HotScroll_OS.IsEnabled() and not IsHD() then
      _RefreshPermanentDownloadUI(self)
    end
  end

  local trunkBF = ModeLobbyView.OnBattleFieldBtnClicked

  function ModeLobbyView:OnBattleFieldBtnClicked()
    trunkBF(self)
    if ModeLobbyViewV1HotScroll_OS.IsEnabled() and not IsHD() then
      _RefreshPermanentDownloadUI(self)
    end
  end

  local trunkSOL = ModeLobbyView.OnIrisWorldBtnClicked

  function ModeLobbyView:OnIrisWorldBtnClicked()
    trunkSOL(self)
    if ModeLobbyViewV1HotScroll_OS.IsEnabled() and not IsHD() then
      _RefreshPermanentDownloadUI(self)
    end
  end
end

return ModeLobbyViewV1HotScroll_truncated
