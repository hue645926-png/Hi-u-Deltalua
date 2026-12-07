-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.LobbyBHDField
-- Debug sources: @LobbyBHDField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDField = {}

-- Original source @LobbyBHDField.lua, lines 13-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:Ctor]
LobbyBHDField.Ctor = function(self)
  self.reconnectBHDArgs = nil
  self.bReconnectBHD = false
  self.reconnectBHDTimes = 0
  self.cachedBHDArgs = nil
  self.cachedDSConnectTimes = 0
  self.extraParams = nil
  self._curTeamMatePlayerInfoList = {}
  self._friendList = {}
  self._friendLatelyList = {}
  self._curSelectedChapterInfoType = EBHDChapterInfoType.Solo
  self._bShowDriverWarningTipOnce = false
  self:AddLuaEvent(Server.FriendServer.Events.evtFriendListReqSucess, self.SetFriendList, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtFriendCoPlayerList, self.SetFriendLatelyList, self)
end

-- Original source @LobbyBHDField.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:OnDeclareField]
LobbyBHDField.OnDeclareField = function(self)
  self:InitRewardList()
end

-- Original source @LobbyBHDField.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:OnClearField]
LobbyBHDField.OnClearField = function(self)
  self._curSelectedModeType = nil
end

-- Original source @LobbyBHDField.lua, lines 54-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:OnDestroyField]
LobbyBHDField.OnDestroyField = function(self)
end

-- Original source @LobbyBHDField.lua, lines 61-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetReconnectBHDArgs]
LobbyBHDField.SetReconnectBHDArgs = function(self, bhdArgs)
  local bReconnectBHD = false
  if bhdArgs and bhdArgs.PlayerID and bhdArgs.DSIp and bhdArgs.DSPort and bhdArgs.TokenId then
    self.reconnectBHDArgs = bhdArgs
    bReconnectBHD = true
  else
    self.reconnectBHDArgs = nil
    bReconnectBHD = false
  end
  if bhdArgs then
    loginfo("[LobbyBHDField - BHD断线重连] SetReconnectBHDArgs 缓存断线重连的DS信息", bhdArgs.DSIp, bhdArgs.DSPort, bhdArgs.TokenId)
  end
  self:SetIsNeedReconnect(bReconnectBHD)
end

-- Original source @LobbyBHDField.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetReconnectBHDArgs]
LobbyBHDField.GetReconnectBHDArgs = function(self)
  return self.reconnectBHDArgs
end

-- Original source @LobbyBHDField.lua, lines 81-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetIsNeedReconnect]
LobbyBHDField.SetIsNeedReconnect = function(self, bReconnectBHD)
  if self.bReconnectBHD ~= bReconnectBHD then
    self.reconnectBHDTimes = 0
  end
  self.bReconnectBHD = bReconnectBHD
  loginfo("[LobbyBHDField - BHD断线重连] SetIsNeedReconnect", bReconnectBHD, debug.traceback())
end

-- Original source @LobbyBHDField.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetIsNeedReconnect]
LobbyBHDField.GetIsNeedReconnect = function(self)
  return self.bReconnectBHD
end

-- Original source @LobbyBHDField.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:DeltaBHDReconnectTimes]
LobbyBHDField.DeltaBHDReconnectTimes = function(self, delta)
  self.reconnectBHDTimes = self.reconnectBHDTimes + delta
end

-- Original source @LobbyBHDField.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetBHDReconnectTimes]
LobbyBHDField.GetBHDReconnectTimes = function(self)
  return self.reconnectBHDTimes
end

-- Original source @LobbyBHDField.lua, lines 100-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetLaunchArgsExtraParams]
LobbyBHDField.SetLaunchArgsExtraParams = function(self, extraParams)
  if extraParams == nil then
    loginfo("[LobbyBHDField - BHD断线重连] extraParams 被清空", extraParams, debug.traceback())
  else
    loginfo("[LobbyBHDField - BHD断线重连] extraParams 设置为新值", extraParams, debug.traceback())
  end
  self.extraParams = extraParams
end

-- Original source @LobbyBHDField.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetLaunchArgsExtraParams]
LobbyBHDField.GetLaunchArgsExtraParams = function(self)
  return self.extraParams
end

-- Original source @LobbyBHDField.lua, lines 116-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetCachedBHDArgs]
LobbyBHDField.SetCachedBHDArgs = function(self, bhdArgs)
  if bhdArgs and bhdArgs.PlayerID and bhdArgs.DSIp and bhdArgs.DSPort and bhdArgs.TokenId then
    if self.cachedBHDArgs then
      if self.cachedBHDArgs.DSIp == bhdArgs.DSIp and self.cachedBHDArgs.DSPort == bhdArgs.DSPort and self.cachedBHDArgs.TokenId == bhdArgs.TokenId then
        self:DeltaBHDCacheDSConnectTimes(1)
      else
        self.cachedDSConnectTimes = 0
      end
    end
    self.cachedBHDArgs = bhdArgs
  else
    self.cachedDSConnectTimes = 0
    self.cachedBHDArgs = nil
  end
  loginfo("[LobbyBHDField - BHD断线重连] SetCachedBHDArgs 缓存上一次触发连接的DS信息", bhdArgs.DSIp, bhdArgs.DSPort, bhdArgs.TokenId)
end

-- Original source @LobbyBHDField.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetCachedBHDArgs]
LobbyBHDField.GetCachedBHDArgs = function(self)
  return self.cachedBHDArgs
end

-- Original source @LobbyBHDField.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:DeltaBHDCacheDSConnectTimes]
LobbyBHDField.DeltaBHDCacheDSConnectTimes = function(self, delta)
  self.cachedDSConnectTimes = self.cachedDSConnectTimes + delta
end

-- Original source @LobbyBHDField.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetBHDCacheDSConnectTimes]
LobbyBHDField.GetBHDCacheDSConnectTimes = function(self)
  return self.cachedDSConnectTimes
end

-- Original source @LobbyBHDField.lua, lines 148-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetCurSelectedModeType]
LobbyBHDField.SetCurSelectedModeType = function(self, modeType)
  if modeType ~= self._curSelectedModeType then
    self._curSelectedModeType = modeType
    Module.LobbyBHD.Config.Events.evtSelectedModeTypeChanged:Invoke(self._curSelectedModeType)
  end
end

-- Original source @LobbyBHDField.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetCurSelectedModeType]
LobbyBHDField.GetCurSelectedModeType = function(self)
  return self._curSelectedModeType
end

-- Original source @LobbyBHDField.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetMainPanelHandle]
LobbyBHDField.SetMainPanelHandle = function(self, mainPanelHandle)
  self._mainPanelHandle = mainPanelHandle
end

-- Original source @LobbyBHDField.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetMainPanelHandle]
LobbyBHDField.GetMainPanelHandle = function(self)
  return self._mainPanelHandle
end

-- Original source @LobbyBHDField.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetMainPanelIns]
LobbyBHDField.SetMainPanelIns = function(self, mainPanelIns)
  self._mainPanelIns = mainPanelIns
end

-- Original source @LobbyBHDField.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetMainPanelIns]
LobbyBHDField.GetMainPanelIns = function(self)
  return self._mainPanelIns
end

-- Original source @LobbyBHDField.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetTeamPanelHandle]
LobbyBHDField.SetTeamPanelHandle = function(self, teamPanelHandle)
  self._teamPanelHandle = teamPanelHandle
end

-- Original source @LobbyBHDField.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetTeamPanelIns]
LobbyBHDField.GetTeamPanelIns = function(self)
  return self._teamPanelIns
end

-- Original source @LobbyBHDField.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetTeamPanelIns]
LobbyBHDField.SetTeamPanelIns = function(self, teamPanelIns)
  self._teamPanelIns = teamPanelIns
end

-- Original source @LobbyBHDField.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetTeamPanelHandle]
LobbyBHDField.GetTeamPanelHandle = function(self)
  return self._teamPanelHandle
end

-- Original source @LobbyBHDField.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetLeaveTeamConfirmHandle]
LobbyBHDField.SetLeaveTeamConfirmHandle = function(self, handle)
  self._confirmHandle = handle
end

-- Original source @LobbyBHDField.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetLeaveTeamConfirmHandle]
LobbyBHDField.GetLeaveTeamConfirmHandle = function(self)
  return self._confirmHandle
end

-- Original source @LobbyBHDField.lua, lines 207-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetFriendList]
LobbyBHDField.SetFriendList = function(self, friendList)
  self._friendList = {}
  for _, friend in pairs(friendList) do
    table.insert(self._friendList, friend)
  end
  Module.LobbyBHD.Config.Events.evtRefreshFriendList:Invoke()
end

-- Original source @LobbyBHDField.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetFriendList]
LobbyBHDField.GetFriendList = function(self)
  return self._friendList
end

-- Original source @LobbyBHDField.lua, lines 219-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetFriendLatelyList]
LobbyBHDField.SetFriendLatelyList = function(self, friendLatelyList)
  self._friendLatelyList = {}
  for _, friend in pairs(friendLatelyList) do
    table.insert(self._friendLatelyList, friend)
  end
  Module.LobbyBHD.Config.Events.evtRefreshFriendList:Invoke()
end

-- Original source @LobbyBHDField.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetFriendLatelyList]
LobbyBHDField.GetFriendLatelyList = function(self)
  return self._friendLatelyList
end

-- Original source @LobbyBHDField.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetFriendBtnHandle]
LobbyBHDField.SetFriendBtnHandle = function(self, friendBtnHandle)
  self._friendBtnHandle = friendBtnHandle
end

-- Original source @LobbyBHDField.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetFriendBtnHandle]
LobbyBHDField.GetFriendBtnHandle = function(self)
  return self._friendBtnHandle
end

-- Original source @LobbyBHDField.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetChatPanelHandle]
LobbyBHDField.SetChatPanelHandle = function(self, chatPanelHandler)
  self._chatPanelHandler = chatPanelHandler
end

-- Original source @LobbyBHDField.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetChatPanelHandle]
LobbyBHDField.GetChatPanelHandle = function(self)
  return self._chatPanelHandler
end

-- Original source @LobbyBHDField.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetBHDJoinTipHandle]
LobbyBHDField.SetBHDJoinTipHandle = function(self, handle)
  self._joinTipHandle = handle
end

-- Original source @LobbyBHDField.lua, lines 253-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetBHDJoinTipHandle]
LobbyBHDField.GetBHDJoinTipHandle = function(self)
  return self._joinTipHandle
end

-- Original source @LobbyBHDField.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetBHDMatchTipHandle]
LobbyBHDField.SetBHDMatchTipHandle = function(self, handle)
  self._matchTipHandle = handle
end

-- Original source @LobbyBHDField.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetBHDMatchTipHandle]
LobbyBHDField.GetBHDMatchTipHandle = function(self)
  return self._matchTipHandle
end

-- Original source @LobbyBHDField.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetChapterPanelHandle]
LobbyBHDField.SetChapterPanelHandle = function(self, handle)
  self._chapterPanelHandle = handle
end

-- Original source @LobbyBHDField.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetChapterPanelIns]
LobbyBHDField.SetChapterPanelIns = function(self, uiIns)
  self._chapterPanelInst = uiIns
end

-- Original source @LobbyBHDField.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetChapterPanelHandle]
LobbyBHDField.GetChapterPanelHandle = function(self)
  return self._chapterPanelHandle
end

-- Original source @LobbyBHDField.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetChapterPanelInst]
LobbyBHDField.GetChapterPanelInst = function(self)
  return self._chapterPanelInst
end

-- Original source @LobbyBHDField.lua, lines 281-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:InitRewardList]
LobbyBHDField.InitRewardList = function(self)
  self.rewardInfoList = {}
  local bhdRewardTable = Module.LobbyBHD.Config.BHDRewardTable
  if bhdRewardTable then
    for rowName, rewardInfo in pairs(bhdRewardTable) do
      local rewardStruct = {}
      if rewardInfo and rewardInfo.ItemID then
        if IsConsole() and rewardInfo.bIsTeamReward then
          goto lbl_48
        end
        local reward = ItemBase:New(rewardInfo.ItemID)
        rewardStruct.id = tonumber(rowName)
        rewardStruct.itemID = rewardInfo.ItemID
        rewardStruct.item = reward
        rewardStruct.itemGetDesc = rewardInfo.ItemGetDesc or ""
        rewardStruct.finishMiniTimestamp = 0
      end
      table.insert(self.rewardInfoList, rewardStruct)
      ::lbl_48::
    end
  end
  table.sort(self.rewardInfoList, function(LStruct, RStruct)
    return LStruct.id < RStruct.id
  end)
end

-- Original source @LobbyBHDField.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetRewardList]
LobbyBHDField.GetRewardList = function(self)
  return self.rewardInfoList
end

-- Original source @LobbyBHDField.lua, lines 316-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetCurChapterInfoType]
LobbyBHDField.SetCurChapterInfoType = function(self, type)
  type = setdefault(type, EBHDChapterInfoType.Solo)
  if type ~= self._curSelectedChapterInfoType then
    self._curSelectedChapterInfoType = type
    Module.LobbyBHD.Config.Events.evtChapterInfoTypeChanged:Invoke(self._curSelectedChapterInfoType)
  end
end

-- Original source @LobbyBHDField.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetCurChapterInfoType]
LobbyBHDField.GetCurChapterInfoType = function(self)
  return self._curSelectedChapterInfoType or EBHDChapterInfoType.Solo
end

-- Original source @LobbyBHDField.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:SetShowDriverWarningTipOnce]
LobbyBHDField.SetShowDriverWarningTipOnce = function(self, bOnce)
  self._bShowDriverWarningTipOnce = bOnce
end

-- Original source @LobbyBHDField.lua, lines 332-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDField][string:GetShowDriverWarningTipOnce]
LobbyBHDField.GetShowDriverWarningTipOnce = function(self)
  return self._bShowDriverWarningTipOnce
end

return LobbyBHDField
