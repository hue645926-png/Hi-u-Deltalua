-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreparationModule.PreparationModule
-- Debug sources: @PreparationModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreparationModule = {}

-- Original source @PreparationModule.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ShowAllocTimePanel].<upvalue:log>
PreparationModule.ShowAllocTimePanel = function(...)
  print("", "[PreparationModule]", ...)
end

-- Original source @PreparationModule.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:OnInitModule]
PreparationModule.OnInitModule = function(self)
end

-- Original source @PreparationModule.lua, lines 28-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:_InitAddListener]
PreparationModule.InitAddListener = function(self)
  log("PreparationModule:_InitAddListener")
  self:AddLuaEvent(Server.MatchServer.Events.evtStartMatching, self._OnSetIsMatching, self, true)
  self:AddLuaEvent(Server.MatchServer.Events.evtGotoInGame, self._OnSetIsMatching, self, false)
  self:AddLuaEvent(Server.TeamServer.Events.evtReceiveTeamPrepare, self._ReceiveTeamPrepare, self)
end

-- Original source @PreparationModule.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:_InitTDMListener]
PreparationModule.InitTDMListener = function(self)
  self:AddLuaEvent(Server.MatchServer.Events.evtPrepareJoinMatch, self._OnPrepareJoinMatch, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtLobbyJoinMatch, self._OnLobbyJoinMatch, self)
end

-- Original source @PreparationModule.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:OnDestroyModule]
PreparationModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
  self:CloseAllocTimePanel()
end

-- Original source @PreparationModule.lua, lines 48-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:OnGameFlowChangeLeave]
PreparationModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self:CloseAllocTimePanel()
    if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
      self:RemoveAllLuaEvent()
    end
  else
    self:CloseLoadingUI()
  end
end

-- Original source @PreparationModule.lua, lines 60-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:OnGameFlowChangeEnter]
PreparationModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
      self:_InitAddListener()
    elseif gameFlowType == EGameFlowStageType.Lobby then
      self:_InitTDMListener()
    end
  end
end

-- Original source @PreparationModule.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:_OnLobbyJoinMatch]
PreparationModule.OnLobbyJoinMatch = function(self)
  self:SetMatchRoomBagIdReq()
  log("PreparationModule:_OnLobbyJoinMatch 配装信息已发送到服务端")
end

-- Original source @PreparationModule.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:_OnPrepareJoinMatch]
PreparationModule.OnPrepareJoinMatch = function(self, dsRoomId)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local identityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    identityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, true)
  end
end

-- Original source @PreparationModule.lua, lines 90-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:_OnSetIsMatching]
PreparationModule.OnSetIsMatching = function(self, bMatching)
  if bMatching then
    self:ShowAllocTimePanel()
  else
    self:CloseAllocTimePanel()
  end
end

-- Original source @PreparationModule.lua, lines 99-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:_ReceiveTeamPrepare]
PreparationModule.ReceiveTeamPrepare = function(self, from)
  local myInfo = Server.TeamServer:GetMyInfo()
  if Facade.GameFlowManager:CheckIsInFrontEnd() and myInfo then
    if myInfo.State & TeamMemberState.MemPrepare == 0 and not isInPrepare then
      self:ShowTeamPreparePanel()
    elseif not TeamSvr:IsReady() then
      Module.CommonTips:ShowSimpleTip(string.format(Module.Preparation.Config.Tips.RemindPrepare, from ~= nil and tostring(from) or Module.Preparation.Config.Tips.Captain))
      TeamSvr:AddState(myInfo.PlayerID, TeamMemberState.MemPrepare)
    end
  end
end

-- Original source @PreparationModule.lua, lines 120-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ShowTeamPreparePanel]
PreparationModule.ShowTeamPreparePanel = function(self)
  if not self.Field.teamPreparePanel then
    UIManager:AsyncShowUI(UIName2ID.TeamPreparePanel, function(ui)
      self.Field.teamPreparePanel = ui
    end)
  end
end

-- Original source @PreparationModule.lua, lines 128-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:CloseTeamPreparePanel]
PreparationModule.CloseTeamPreparePanel = function(self)
  if self.Field.teamPreparePanel then
    UIManager:CloseUI(self.Field.teamPreparePanel)
    self.Field.teamPreparePanel = nil
  end
end

-- Original source @PreparationModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ShowLoadingUI]
PreparationModule.ShowLoadingUI = function(self)
  self.loadingUIHandle = UIManager:AsyncShowUI(UIName2ID.LoadingUI)
end

-- Original source @PreparationModule.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:CloseLoadingUI]
PreparationModule.CloseLoadingUI = function(self)
  if self.loadingUIHandle then
    UIManager:CloseUIByHandle(self.loadingUIHandle)
  end
end

-- Original source @PreparationModule.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ShowMainPanel]
PreparationModule.ShowMainPanel = function(self)
  UIManager:AsyncShowUI(UIName2ID.PreparationView)
end

-- Original source @PreparationModule.lua, lines 150-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ShowAllocTimePanel]
PreparationModule.ShowAllocTimePanel__L150_155 = function(self)
  log("PreparationModule:ShowAllocTimePanel")
  if DFHD_LUA ~= 1 then
  end
end

-- Original source @PreparationModule.lua, lines 158-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:CloseAllocTimePanel]
PreparationModule.CloseAllocTimePanel = function(self)
  log("PreparationModule:CloseAllocTimePanel")
  if self.AllocTimePanelHandle then
    UIManager:CloseUIByHandle(self.AllocTimePanelHandle)
    self.AllocTimePanelHandle = nil
  end
end

-- Original source @PreparationModule.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:GetCurCarryToRoomBagId]
PreparationModule.GetCurCarryToRoomBagId = function(self)
  return PreparationMPLogic.GetCurCarryToRoomBagIdProcess()
end

-- Original source @PreparationModule.lua, lines 175-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:SetMatchRoomBagIdReq]
PreparationModule.SetMatchRoomBagIdReq = function(self)
  local bagId = self:GetCurCarryToRoomBagId()
  local roomId = Module.Preparation.Field:GetCurDSRoomId()
  Server.MatchServer:DoMatchRoomSetTdmRoomArmedForceReq(roomId, bagId)
end

-- Original source @PreparationModule.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ShowExitTeamConfirm]
PreparationModule.ShowExitTeamConfirm = function(self, fOnConfirmCallbackIns, fOnCancelCallbackIns)
  return PreparationLogic.ShowExitTeamConfirmProcess(fOnConfirmCallbackIns, fOnCancelCallbackIns)
end

-- Original source @PreparationModule.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ForwardHeroFashionSuitTable]
PreparationModule.ForwardHeroFashionSuitTable = function(self, tFashionSuitTable)
  return PreparationLogic.ForwardHeroFashionSuitTable(tFashionSuitTable)
end

-- Original source @PreparationModule.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationModule][string:ForwardEquipmentData]
PreparationModule.ForwardEquipmentData = function(self)
  return PreparationLogic.ForwardEquipmentData()
end

return PreparationModule
