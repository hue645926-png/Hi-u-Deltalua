-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem
-- Debug sources: @ModeHallSmallItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeHallSmallItem = {}

-- Original source @ModeHallSmallItem.lua, lines 9-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:Ctor]
ModeHallSmallItem.Ctor = function(self)
  self._wtTabBtn = self:Wnd("DFButton_0", UIButton)
  if IsHD() then
    self._wtTabBtn:Event("OnHovered", self._OnHovered, self)
  end
  self._wtImage = self:Wnd("Image_Bg", UIImage)
  self._wtModeTitle = self:Wnd("DFCommonTextBlock_1", UITextBlock)
  self._wtModeDetail = self:Wnd("DFCommonTextBlock_0", UITextBlock)
  self._wtLockImage = self:Wnd("DFImage_88", UIWidgetBase)
  self._wtDetailPanel = self:Wnd("PlatformPaddingBox_3", UIWidgetBase)
  self._wtDetailPanel:Collapsed()
  self._wtMediaPanel = self:Wnd("DFScaleBox_1", UIWidgetBase)
  self._mediaImage = self:Wnd("CommonVideoComponent", CommonVideoComponent)
  self._mediaImage:InitComponent(false)
  self._selected = false
  self.index = -1
end

-- Original source @ModeHallSmallItem.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetClickEvent]
ModeHallSmallItem.SetClickEvent = function(self, fcallback, Inst, ...)
  self._wtTabBtn:Event("OnClicked", fcallback, Inst, ...)
end

-- Original source @ModeHallSmallItem.lua, lines 43-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:OnClose]
ModeHallSmallItem.OnClose = function(self)
  if isvalid(self._mediaImage) then
    self._mediaImage:Stop()
  end
  self:RemoveAllLuaEvent()
end

-- Original source @ModeHallSmallItem.lua, lines 50-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetData].<upvalue:trunkSetData>
ModeHallSmallItem.SetData = function(self, data)
  if data then
    self._data = data
    self:SetIndex(data.ID)
    self:RefreshText()
    self:SetImage(data.ImagePath)
    self:SetMedia(data.VideoName)
  end
end

-- Original source @ModeHallSmallItem.lua, lines 60-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:RefreshText]
ModeHallSmallItem.RefreshText = function(self)
  if self._data then
    local title = self._data.ModeTitle
    self:SetTitleAndDetail(title, self._data.ModeDetail)
  end
end

-- Original source @ModeHallSmallItem.lua, lines 80-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:GetModeName]
ModeHallSmallItem.GetModeName = function(self)
  return self._data and self._data.ModeTitle or ""
end

-- Original source @ModeHallSmallItem.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetTitleAndDetail]
ModeHallSmallItem.SetTitleAndDetail = function(self, title, detail)
  self._wtModeTitle:SetText(title)
  self._wtModeDetail:SetText(detail)
end

-- Original source @ModeHallSmallItem.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetIndex]
ModeHallSmallItem.SetIndex = function(self, index)
  self.index = index
end

-- Original source @ModeHallSmallItem.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetMedia]
ModeHallSmallItem.SetMedia = function(self, media)
  self._media = media
end

-- Original source @ModeHallSmallItem.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetImage]
ModeHallSmallItem.SetImage = function(self, path)
  self._wtImage:AsyncSetImagePath(path, true)
end

-- Original source @ModeHallSmallItem.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:_OnHovered]
ModeHallSmallItem.OnHovered = function(self)
  Module.IrisSafeHouse.Config.evtSelectMode:Invoke(self.index)
end

-- Original source @ModeHallSmallItem.lua, lines 181-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetUnLocked]
ModeHallSmallItem.SetUnLocked = function(self, bIsUnLocked)
  self._bIsUnLocked = bIsUnLocked
  if bIsUnLocked then
    self._wtLockImage:Collapsed()
  else
    self._wtLockImage:SelfHitTestInvisible()
  end
end

-- Original source @ModeHallSmallItem.lua, lines 190-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:RefreshLockState]
ModeHallSmallItem.RefreshLockState = function(self)
  if self._data then
    local gameMode = Module.GameMode:GetGameModeByMatchModeId(self._data.MatchModeID)
    if gameMode == MatchGameMode.WorldGameMode then
      local bNewPlayerFinished = Module.Guide:IsNewPlayerMatchFinish()
      if bNewPlayerFinished then
        local gameRule = Module.GameMode:GetGameRuleByMatchModeId(self._data.MatchModeID)
        if gameRule == MatchGameRule.ArenaGameRule then
          if Server.GameModeServer:CheckArenaIsOnOpen() then
            self:SetUnLocked(true)
          else
            self:SetUnLocked(false)
          end
        elseif gameRule == MatchGameRule.SOLChallengeRule then
          if Server.LobbySOLChallengeServer:IsChallengeModeOpen() then
            local bIsUnlock, lockTip = Module.LobbySOLChallenge:GetSOLChallengeUnLockState()
            self:SetUnLocked(bIsUnlock)
          else
            self:SetUnLocked(false)
          end
        else
          local bIsUnLock, lockTip = Module.GameMode:GetMatchModeIdLockState(self._data.MatchModeID, self._data.IsBossMode)
          self:SetUnLocked(bIsUnLock)
        end
      else
        self:SetUnLocked(false)
      end
    else
      local bIsUnLock, lockTip = Module.BattlefieldEntry:GetIsModeSelectable(self._data.MatchModeID)
      self:SetUnLocked(bIsUnLock)
    end
  else
    logerror("[ModeHallSmallItem] data is nil", self._pos)
    self:SetUnLocked(false)
  end
end

-- Original source @ModeHallSmallItem.lua, lines 227-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:CheckIsSameByID]
ModeHallSmallItem.CheckIsSameByID = function(self, id)
  if self._data and self._data.ID == id then
    return true
  end
  return false
end

-- Original source @ModeHallSmallItem.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetPos]
ModeHallSmallItem.SetPos = function(self, pos)
  self._pos = pos
end

-- Original source @ModeHallSmallItem.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:GetPos]
ModeHallSmallItem.GetPos = function(self)
  return self._pos or 0
end

-- Original source @ModeHallSmallItem.lua, lines 244-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:GetGameMode]
ModeHallSmallItem.GetGameMode = function(self)
  if self._data then
    if self._data.IsActivityMode then
      local gameMode = Module.GameMode:GetGameModeByMatchModeId(self._data.MatchModeID)
      if gameMode == MatchGameMode.WorldGameMode then
        return MatchGameMode.WorldGameMode
      else
        return MatchGameMode.TDMGameMode
      end
    else
      return self._data.MatchModeID
    end
  end
  return 0
end

-- Original source @ModeHallSmallItem.lua, lines 266-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetFriendPlayingData]
ModeHallSmallItem.SetFriendPlayingData = function(self, displayCount, sampleFriendIds)
  self._friendPlayingCount = displayCount or 0
  self._friendPlayingIds = sampleFriendIds or {}
  if self._friendPlayingCount > 0 then
    loginfo("[ModeHallSmallItem] FriendPlaying matchModeID=", self._data and self._data.MatchModeID or 0, "count=", self._friendPlayingCount, "sampleIds=", table.concat(self._friendPlayingIds, ","))
  end
end

-- Original source @ModeHallSmallItem.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:GetFriendPlayingCount]
ModeHallSmallItem.GetFriendPlayingCount = function(self)
  return self._friendPlayingCount or 0
end

-- Original source @ModeHallSmallItem.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:GetFriendPlayingIds]
ModeHallSmallItem.GetFriendPlayingIds = function(self)
  return self._friendPlayingIds or {}
end

-- Original source @ModeHallSmallItem.lua, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:GetMatchModeID]
ModeHallSmallItem.GetMatchModeID = function(self)
  return self._data and self._data.MatchModeID or 0
end

return ModeHallSmallItem
