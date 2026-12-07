-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS
-- Debug sources: @LobbyTopBar_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyTopBar_OS = {}

-- Original source @LobbyTopBar_OS.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install].<upvalue:_GetHallUITable>
LobbyTopBar_OS.Install = function()
  return require("DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS")
end

-- Original source @LobbyTopBar_OS.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install].<upvalue:_IsLoginV2>
LobbyTopBar_OS.Install__L16_18 = function()
  return _GetHallUITable().IsLoginV2()
end

-- Original source @LobbyTopBar_OS.lua, lines 20-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install].<upvalue:_ShouldSkipTopBarMobileExtras>.<upvalue:_GetStackMainPanel>
LobbyTopBar_OS.Install__L20_26 = function(navId)
  if not (Facade and Facade.UIManager) or not Facade.UIManager.GetStackUIByUINavId then
    return nil
  end
  local weakIns = Facade.UIManager:GetStackUIByUINavId(navId, true)
  return weakIns and getfromweak(weakIns) or nil
end

-- Original source @LobbyTopBar_OS.lua, lines 29-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install].<upvalue:_ShouldSkipTopBarMobileExtras>
LobbyTopBar_OS.Install__L29_40 = function()
  local hallUITable = _GetHallUITable()
  if not _IsLoginV2() or not hallUITable.IsMobileMainPanelEmbed then
    return false
  end
  local mpPanel = _GetStackMainPanel(UIName2ID.BattlefieldEntryMainPanel)
  if hallUITable.IsMobileMainPanelEmbed(mpPanel) then
    return true
  end
  local solPanel = _GetStackMainPanel(UIName2ID.IrisWorldEntryMainPanel)
  return hallUITable.IsMobileMainPanelEmbed(solPanel)
end

-- Original source @LobbyTopBar_OS.lua, lines 44-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install].<upvalue:_AddOverseaMobileSubUIAtIndex>.<upvalue:_TryGetSubUIFullPath>.<upvalue:_RefreshUITableSubUIEntry>
LobbyTopBar_OS.Install__L44_56 = function(uiNavId)
  if not IsHD() and _IsLoginV2() then
    _GetHallUITable().EnsureMobileLobbyTopBarBpRows()
  end
  local entry = rawget(UITable, uiNavId)
  if entry and not entry.FullPath and entry.BPKey then
    entry.BPPath = nil
    entry.FullPath = nil
    entry.BPClassName = nil
    rawset(UITable, uiNavId, nil)
    UITable[uiNavId] = entry
  end
end

-- Original source @LobbyTopBar_OS.lua, lines 58-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install].<upvalue:_AddOverseaMobileSubUIAtIndex>.<upvalue:_TryGetSubUIFullPath>
LobbyTopBar_OS.Install__L58_71 = function(uiNavId)
  _RefreshUITableSubUIEntry(uiNavId)
  local uiSettings = UITable[uiNavId]
  if not uiSettings then
    logwarning("[LobbyTopBar] UITable missing for sub UI", UIName2ID.GetNameByID(uiNavId), uiNavId)
    return nil
  end
  local fullPath = UIName2ID.GetBPFullPathByID(uiNavId)
  if not fullPath or fullPath == "" then
    logwarning("[LobbyTopBar] fullPath invalid, skip sub UI", uiSettings.BPKey, uiSettings.LuaPath)
    return nil
  end
  return fullPath
end

-- Original source @LobbyTopBar_OS.lua, lines 73-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install].<upvalue:_AddOverseaMobileSubUIAtIndex>
LobbyTopBar_OS.Install__L73_99 = function(owner, uiNavId, index, container, token, onFinished)
  local fullPath = _TryGetSubUIFullPath(uiNavId)
  if not fullPath then
    if onFinished then
      onFinished(nil, 0)
    end
    return
  end

  local function doAdd()
    if token ~= owner._overseaMobileExtrasToken or is_ui_invalid(owner) then
      return
    end
    local weakUIIns, instanceID = Facade.UIManager:AddSubUIAtIndex(owner, uiNavId, index, container)
    if not instanceID or instanceID == 0 then
      logwarning("[LobbyTopBar] AddSubUIAtIndex failed", UIName2ID.GetBPKeyByID(uiNavId), "index=", index)
    end
    if onFinished then
      onFinished(weakUIIns, instanceID)
    end
  end

  if Facade.UIManager:TryGetLoadedResByPath(fullPath) then
    doAdd()
  else
    loginfo("[LobbyTopBar] AsyncLoadUIResOnly before AddSubUI", UIName2ID.GetBPKeyByID(uiNavId))
    Facade.UIManager:AsyncLoadUIResOnly(uiNavId, CreateCallBack(doAdd, owner))
  end
end

-- Original source @LobbyTopBar_OS.lua, lines 101-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar_OS][string:Install]
LobbyTopBar_OS.Install__L101_352 = function(LobbyTopBar)
  if LobbyTopBar._overseaMobilePatched then
    return
  end
  LobbyTopBar._overseaMobilePatched = true

  function LobbyTopBar:InitOverseaMobileLeftTopExtras()
    if not REGION_OVERSEAS or IsHD() or not _IsLoginV2() then
      return
    end
    if _ShouldSkipTopBarMobileExtras() then
      loginfo("[LobbyTopBar] InitOverseaMobileLeftTopExtras skip, using main panel embed")
      return
    end
    if not self.UINavID then
      logwarning("[LobbyTopBar] InitOverseaMobileLeftTopExtras UINavID nil, skip")
      return
    end
    local container = self._wtVbLeftTop or self:Wnd("DFVerticalBox_0", UIWidgetBase) or self:Wnd("DFVerticalBox", UIWidgetBase)
    if not container then
      logwarning("[LobbyTopBar] InitOverseaMobileLeftTopExtras container missing")
      return
    end
    self._wtVbLeftTop = container
    self:RemoveOverseaMobileLeftTopExtras()
    self._overseaMobileExtrasToken = (self._overseaMobileExtrasToken or 0) + 1
    local token = self._overseaMobileExtrasToken
    local bInMPLobby = Module.BattlefieldEntry and Module.BattlefieldEntry.IsInMPLobby and Module.BattlefieldEntry:IsInMPLobby() or false
    loginfo("[LobbyTopBar] InitOverseaMobileLeftTopExtras bInMPLobby=", bInMPLobby)
    local insertIndex = self._wtRecoveryTipID and 1 or 0
    if not bInMPLobby then
      _AddOverseaMobileSubUIAtIndex(self, UIName2ID.PlayerReturnEntranceMobile, insertIndex, container, token, function(reflowWeak, reflowId)
        if token ~= self._overseaMobileExtrasToken or is_ui_invalid(self) then
          return
        end
        self._wtOverseaMobileReflowId = reflowId
        self:_AlignOverseaMobileVBoxSlot(getfromweak(reflowWeak))
        container:SelfHitTestInvisible()
        loginfo("[LobbyTopBar] InitOverseaMobileLeftTopExtras non-MP done reflowId=", self._wtOverseaMobileReflowId)
      end)
      return
    end
    _AddOverseaMobileSubUIAtIndex(self, UIName2ID.ActivityMainPageMobileOS, insertIndex, container, token, function(activityWeak, activityId)
      if token ~= self._overseaMobileExtrasToken or is_ui_invalid(self) then
        return
      end
      self._wtOverseaMobileActivityId = activityId
      self:_AlignOverseaMobileVBoxSlot(getfromweak(activityWeak))
      local reflowIndex = activityId and 0 < activityId and insertIndex + 1 or insertIndex
      _AddOverseaMobileSubUIAtIndex(self, UIName2ID.PlayerReturnEntranceMobile, reflowIndex, container, token, function(reflowWeak, reflowId)
        if token ~= self._overseaMobileExtrasToken or is_ui_invalid(self) then
          return
        end
        self._wtOverseaMobileReflowId = reflowId
        self:_AlignOverseaMobileVBoxSlot(getfromweak(reflowWeak))
        container:SelfHitTestInvisible()
        loginfo("[LobbyTopBar] InitOverseaMobileLeftTopExtras done activityId=", self._wtOverseaMobileActivityId, "reflowId=", self._wtOverseaMobileReflowId)
      end)
    end)
  end

  function LobbyTopBar:_AlignOverseaMobileVBoxSlot(widgetIns)
    if not widgetIns then
      return
    end
    local verticalBoxSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(widgetIns)
    if verticalBoxSlot then
      verticalBoxSlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Left)
    end
  end

  function LobbyTopBar:RemoveOverseaMobileLeftTopExtras()
    self._overseaMobileExtrasToken = (self._overseaMobileExtrasToken or 0) + 1
    if self._wtOverseaMobileActivityId then
      Facade.UIManager:RemoveSubUI(self, UIName2ID.ActivityMainPageMobileOS, self._wtOverseaMobileActivityId)
      self._wtOverseaMobileActivityId = nil
    end
    if self._wtOverseaMobileReflowId then
      Facade.UIManager:RemoveSubUI(self, UIName2ID.PlayerReturnEntranceMobile, self._wtOverseaMobileReflowId)
      self._wtOverseaMobileReflowId = nil
    end
  end

  local function _GetPlayHeadReddotAnchor(self)
    if not self._wtPlayHead then
      return nil
    end
    return self._wtPlayHead:Wnd("DFCanvasPanel_110") or self._wtPlayHead
  end

  local _SOL_RANK_REWARD_KEYS = {
    "Reward_No1",
    "NewRewardPeak_No1"
  }
  local _MP_RANK_REWARD_KEYS = {
    "NewReward_No1",
    "NewRewardCommander_No1"
  }

  local function _ResolveRankReddotObType()
    local armedMode = Server.ArmedForceServer:GetCurArmedForceMode()
    if armedMode == EArmedForceMode.SOL then
      return EReddotTrieObserverType.Ranking
    end
    return EReddotTrieObserverType.Tournament
  end

  local function _AppendRankRewardReddotEntries(entries, obType)
    local keys = obType == EReddotTrieObserverType.Tournament and _MP_RANK_REWARD_KEYS or _SOL_RANK_REWARD_KEYS
    for _, key in ipairs(keys) do
      local data = Module.ReddotTrie:GetReddotData(obType, key)
      if data then
        entries[#entries + 1] = {
          reddotData = data,
          reddotStyle = {
            reddotType = EReddotType.Normal
          }
        }
      end
    end
  end

  local function _EnsureRankSeasonData(fOnReady)
    if not fOnReady then
      return
    end
    local armedMode = Server.ArmedForceServer:GetCurArmedForceMode()
    if armedMode == EArmedForceMode.SOL then
      if Server.RankingServer and not Server.RankingServer:GetCurSerial() then
        Server.RankingServer:ReqSeasonRankInfo(nil, fOnReady)
        return
      end
    elseif Server.TournamentServer and not Server.TournamentServer:GetCurSerial() then
      Server.TournamentServer:ReqSeasonRankInfo(nil, fOnReady)
      return
    end
    fOnReady()
  end

  local function _BuildPlayHeadReddotEntries(self)
    local entries = {}
    local roleData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.RoleInfo, "RoleInfoMessage")
    if roleData then
      entries[#entries + 1] = {
        reddotData = roleData,
        reddotStyle = {
          reddotType = EReddotType.Normal
        }
      }
    end
    local rankObType = _ResolveRankReddotObType()
    local rankEntryCount = #entries
    _AppendRankRewardReddotEntries(entries, rankObType)
    if #entries == rankEntryCount then
      logwarning("[LobbyTopBar] PlayHead rank reward reddotData all nil obType=", tostring(rankObType))
    end
    return entries
  end

  function LobbyTopBar:_UnregisterPlayHeadReddot()
    if self._reddot then
      Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddot)
      self._reddot = nil
    end
  end

  function LobbyTopBar:_RegisterPlayHeadReddot()
    self:_UnregisterPlayHeadReddot()
    local anchor = _GetPlayHeadReddotAnchor(self)
    if not anchor then
      logwarning("[LobbyTopBar] PlayHead reddot anchor missing")
      return
    end
    local entries = _BuildPlayHeadReddotEntries(self)
    if #entries == 0 then
      return
    end
    self._reddot = Module.ReddotTrie:RegisterStaticReddotDot(anchor, entries)
    loginfo("[LobbyTopBar] PlayHead reddot registered count=", #entries, "rankObType=", tostring(_ResolveRankReddotObType()))
  end

  function LobbyTopBar:_RefreshPlayHeadReddotAfterSeasonData()
    if is_ui_invalid(self) then
      return
    end
    self:_RegisterPlayHeadReddot()
  end

  local _origOnShowBegin = LobbyTopBar.OnShowBegin

  function LobbyTopBar:OnShowBegin()
    _origOnShowBegin(self)
    if not IsHD() and _IsLoginV2() then
      self:InitOverseaMobileLeftTopExtras()
    elseif not IsHD() then
      _GetHallUITable().CollapseMobileV2OnlyWidgetsOnTopBar(self)
    end
    _EnsureRankSeasonData(CreateCallBack(self._RefreshPlayHeadReddotAfterSeasonData, self))
  end

  local _origOnHide = LobbyTopBar.OnHide

  function LobbyTopBar:OnHide()
    _origOnHide(self)
    self:RemoveOverseaMobileLeftTopExtras()
  end

  local _origShowAnnouncement = LobbyTopBar.ShowAnnouncement

  function LobbyTopBar:ShowAnnouncement()
    if not IsHD() and _IsLoginV2() then
      self:InitOverseaMobileLeftTopExtras()
    elseif not IsHD() then
      _GetHallUITable().CollapseMobileV2OnlyWidgetsOnTopBar(self)
    end
    return _origShowAnnouncement(self)
  end

  local _origInitReflowTip = LobbyTopBar.InitReflowTip

  function LobbyTopBar:InitReflowTip()
    if IsHD() then
      return
    end
    if _IsLoginV2() then
      return
    end
    _origInitReflowTip(self)
    if self._wtReflowTipID and self._wtVbLeftTop then
      self._wtVbLeftTop:SelfHitTestInvisible()
    end
  end

  function LobbyTopBar:RefreshEmbeddedMobileReflow()
    if IsHD() or _IsLoginV2() then
      return
    end
    loginfo("[LobbyTopBar] RefreshEmbeddedMobileReflow")
    self:InitReflowTip()
  end

  function LobbyTopBar:OnOpen()
    self:_RegisterPlayHeadReddot()
    _EnsureRankSeasonData(CreateCallBack(self._RefreshPlayHeadReddotAfterSeasonData, self))
  end

  local _origOnClose = LobbyTopBar.OnClose

  function LobbyTopBar:OnClose()
    self:_UnregisterPlayHeadReddot()
    _origOnClose(self)
  end
end

return LobbyTopBar_OS
