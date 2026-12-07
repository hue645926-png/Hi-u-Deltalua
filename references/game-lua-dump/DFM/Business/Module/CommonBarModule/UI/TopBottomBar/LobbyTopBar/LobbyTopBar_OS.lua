-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar
-- Debug sources: @LobbyTopBar_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyTopBar = {}

-- Original source @LobbyTopBar_OS.lua, lines 107-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:InitOverseaMobileLeftTopExtras]
LobbyTopBar.InitOverseaMobileLeftTopExtras = function(self)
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

-- Original source @LobbyTopBar_OS.lua, lines 168-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_AlignOverseaMobileVBoxSlot]
LobbyTopBar.AlignOverseaMobileVBoxSlot = function(self, widgetIns)
  if not widgetIns then
    return
  end
  local verticalBoxSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(widgetIns)
  if verticalBoxSlot then
    verticalBoxSlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Left)
  end
end

-- Original source @LobbyTopBar_OS.lua, lines 178-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:RemoveOverseaMobileLeftTopExtras]
LobbyTopBar.RemoveOverseaMobileLeftTopExtras = function(self)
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

-- Original source @LobbyTopBar_OS.lua, lines 194-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RegisterPlayHeadReddot].<upvalue:_GetPlayHeadReddotAnchor>
LobbyTopBar.RegisterPlayHeadReddot = function(self)
  if not self._wtPlayHead then
    return nil
  end
  return self._wtPlayHead:Wnd("DFCanvasPanel_110") or self._wtPlayHead
end

-- Original source @LobbyTopBar_OS.lua, lines 204-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RegisterPlayHeadReddot].<upvalue:_ResolveRankReddotObType>
LobbyTopBar.RegisterPlayHeadReddot__L204_210 = function()
  local armedMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedMode == EArmedForceMode.SOL then
    return EReddotTrieObserverType.Ranking
  end
  return EReddotTrieObserverType.Tournament
end

-- Original source @LobbyTopBar_OS.lua, lines 212-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RegisterPlayHeadReddot].<upvalue:_BuildPlayHeadReddotEntries>.<upvalue:_AppendRankRewardReddotEntries>
LobbyTopBar.RegisterPlayHeadReddot__L212_223 = function(entries, obType)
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

-- Original source @LobbyTopBar_OS.lua, lines 225-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnShowBegin].<upvalue:_EnsureRankSeasonData>
LobbyTopBar.OnShowBegin = function(fOnReady)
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

-- Original source @LobbyTopBar_OS.lua, lines 242-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RegisterPlayHeadReddot].<upvalue:_BuildPlayHeadReddotEntries>
LobbyTopBar.RegisterPlayHeadReddot__L242_258 = function(self)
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

-- Original source @LobbyTopBar_OS.lua, lines 260-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_UnregisterPlayHeadReddot]
LobbyTopBar.UnregisterPlayHeadReddot = function(self)
  if self._reddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddot)
    self._reddot = nil
  end
end

-- Original source @LobbyTopBar_OS.lua, lines 267-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RegisterPlayHeadReddot]
LobbyTopBar.RegisterPlayHeadReddot__L267_281 = function(self)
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

-- Original source @LobbyTopBar_OS.lua, lines 283-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:_RefreshPlayHeadReddotAfterSeasonData]
LobbyTopBar.RefreshPlayHeadReddotAfterSeasonData = function(self)
  if is_ui_invalid(self) then
    return
  end
  self:_RegisterPlayHeadReddot()
end

-- Original source @LobbyTopBar_OS.lua, lines 292-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnShowBegin]
LobbyTopBar.OnShowBegin__L292_301 = function(self)
  _origOnShowBegin(self)
  if not IsHD() and _IsLoginV2() then
    self:InitOverseaMobileLeftTopExtras()
  elseif not IsHD() then
    _GetHallUITable().CollapseMobileV2OnlyWidgetsOnTopBar(self)
  end
  _EnsureRankSeasonData(CreateCallBack(self._RefreshPlayHeadReddotAfterSeasonData, self))
end

-- Original source @LobbyTopBar_OS.lua, lines 304-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnHide]
LobbyTopBar.OnHide = function(self)
  _origOnHide(self)
  self:RemoveOverseaMobileLeftTopExtras()
end

-- Original source @LobbyTopBar_OS.lua, lines 310-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:ShowAnnouncement]
LobbyTopBar.ShowAnnouncement = function(self)
  if not IsHD() and _IsLoginV2() then
    self:InitOverseaMobileLeftTopExtras()
  elseif not IsHD() then
    _GetHallUITable().CollapseMobileV2OnlyWidgetsOnTopBar(self)
  end
  return _origShowAnnouncement(self)
end

-- Original source @LobbyTopBar_OS.lua, lines 321-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:InitReflowTip]
LobbyTopBar.InitReflowTip = function(self)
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

-- Original source @LobbyTopBar_OS.lua, lines 334-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:RefreshEmbeddedMobileReflow]
LobbyTopBar.RefreshEmbeddedMobileReflow = function(self)
  if IsHD() or _IsLoginV2() then
    return
  end
  loginfo("[LobbyTopBar] RefreshEmbeddedMobileReflow")
  self:InitReflowTip()
end

-- Original source @LobbyTopBar_OS.lua, lines 342-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnOpen]
LobbyTopBar.OnOpen = function(self)
  self:_RegisterPlayHeadReddot()
  _EnsureRankSeasonData(CreateCallBack(self._RefreshPlayHeadReddotAfterSeasonData, self))
end

-- Original source @LobbyTopBar_OS.lua, lines 348-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopBar][string:OnClose]
LobbyTopBar.OnClose = function(self)
  self:_UnregisterPlayHeadReddot()
  _origOnClose(self)
end

return LobbyTopBar
