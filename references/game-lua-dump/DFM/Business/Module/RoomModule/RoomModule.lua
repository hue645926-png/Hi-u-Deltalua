-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoomModule.RoomModule
-- Debug sources: @RoomModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoomModule = {}

-- Original source @RoomModule.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:OnInitModule].<upvalue:log>
RoomModule.OnInitModule = function(...)
  print("wlw", "[RoomModule]", ...)
end

-- Original source @RoomModule.lua, lines 22-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:Ctor]
RoomModule.Ctor = function(self)
  log("RoomModule:Ctor")
  if (IsPS5Family() or IsXboxSeries()) and DFMOnlineSessionManager then
    self:AddLuaEvent(Server.RoomServer.Events.evtCreateRoom, self.CreatePlatformRoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtJoinRoom, self.JoinPlatforRmoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtInvitedIntoRoom, self.JoinPlatforRmoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtLeaveRoom, self.DestroyPlatformRoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtKickedOutRoom, self.DestroyPlatformRoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtRoomIdChange, self.UpdatePlatformRoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtRoomSettingChanged, self.UpdatePlatformRoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtRoomInfoChanged, self.UpdatePlatformRoomSession, self)
    self:AddLuaEvent(Server.RoomServer.Events.evtAcceptInvitationFromRoomSessionComplete, self.OnAcceptInvitationFromRoomSession, self)
    DFMOnlineSessionManager.OnAcceptInvitationFromRoomSessionCompleteDelegate:Add(self.OnAcceptInvitationFromRoomSession, self)
  end
end

-- Original source @RoomModule.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:OnInitModule]
RoomModule.OnInitModule__L44_46 = function(self)
  log("RoomModule:OnInitModule")
end

-- Original source @RoomModule.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:OnGameFlowChangeLeave]
RoomModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    RoomEventLogic.RemoveListener()
  end
end

-- Original source @RoomModule.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:OnGameFlowChangeEnter]
RoomModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    RoomEventLogic.AddListener()
  end
end

-- Original source @RoomModule.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:OnDestroyModule]
RoomModule.OnDestroyModule = function(self)
  log("RoomModule:OnDestroyModule")
end

-- Original source @RoomModule.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:GetMatcModeInfoName]
RoomModule.GetMatcModeInfoName = function(self, mode)
  return RoomLogic.GetMatchModeInfoName(mode)
end

-- Original source @RoomModule.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:SetLeaveRoomConfirmHandle]
RoomModule.SetLeaveRoomConfirmHandle = function(self, confirmHandle)
  self.Field:SetLeaveRoomConfirmHandle(confirmHandle)
end

-- Original source @RoomModule.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:GetLeaveRoomConfirmHandle]
RoomModule.GetLeaveRoomConfirmHandle = function(self)
  return RoomLogic.GetLeaveRoomConfirmHandle()
end

-- Original source @RoomModule.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:ShowMainPanel]
RoomModule.ShowMainPanel = function(self)
  RoomViewLogic.ShowRoomMainPanel()
end

-- Original source @RoomModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:ShowSelectRoomPanel]
RoomModule.ShowSelectRoomPanel = function(self)
  RoomViewLogic.ShowRoomListView()
end

-- Original source @RoomModule.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:GoBackRoom]
RoomModule.GoBackRoom = function(self)
  RoomLogic.GoBackRoom()
end

-- Original source @RoomModule.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:EnterRoom]
RoomModule.EnterRoom = function(self, fCallback, bForceOpen)
  RoomLogic.EnterRoom(fCallback, bForceOpen)
end

-- Original source @RoomModule.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:GetIsInRoom]
RoomModule.GetIsInRoom = function(self)
  return RoomViewLogic.GetIsInRoom()
end

-- Original source @RoomModule.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:SetGMFlag]
RoomModule.SetGMFlag = function(self, isOpen)
  self.Field:SetGMFlag(isOpen)
end

-- Original source @RoomModule.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:ShowPasswordPanel]
RoomModule.ShowPasswordPanel = function(self, roomInfo)
  RoomViewLogic.ShowPasswordPanel(roomInfo)
end

-- Original source @RoomModule.lua, lines 161-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:JoinRoom]
RoomModule.JoinRoom = function(self, roomId, password, fCallback)
  local function fJoinRoom()
    local function fOnJoinRoomCallback(res)
      if res.result == 0 then
        RoomLogic.EnterRoom()
      end
      if fCallback then
        fCallback()
      end
    end
    
    Server.RoomServer:ReqJoinRoom(roomId, password, fOnJoinRoomCallback)
  end

  if Server.RoomServer:GetIsInRoom() then
    Server.RoomServer:ReqQuitRoom(fJoinRoom)
  elseif Server.TeamServer:IsInTeam() then
    Server.TeamServer:ExitTeam(fJoinRoom)
  else
    fJoinRoom()
  end
end

-- Original source @RoomModule.lua, lines 182-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:ExitRoom]
RoomModule.ExitRoom = function(self, fConfirmCallback, fCancelCallback)
  logerror("RoomModule:ExitRoom")

  local function fConfirmLeaveRoom()
    self:SetLeaveRoomConfirmHandle(nil)
    Server.RoomServer:ReqQuitRoom(fConfirmCallback)
  end

  local function fCancelLeaveRoom()
    self:SetLeaveRoomConfirmHandle(nil)
    if fCancelCallback then
      fCancelCallback()
    end
  end

  if Server.MatchServer:GetIsMatching() then
    logwarning("is in matching!")
    Module.CommonTips:ShowSimpleTip(RoomConfig.Loc.RoomInDS)
    return
  end
  if Server.AccountServer:GetPlayerId() == Server.RoomServer:GetRoomInfo().ownerId then
    self:SetLeaveRoomConfirmHandle(Module.CommonTips:ShowConfirmWindow(Module.Room.Config.Loc.SureExitRoom, fConfirmLeaveRoom, fCancelLeaveRoom))
  else
    self:SetLeaveRoomConfirmHandle(Module.CommonTips:ShowConfirmWindow(Module.Room.Config.Loc.LeaveTheRoomTip, fConfirmLeaveRoom, fCancelLeaveRoom))
  end
end

-- Original source @RoomModule.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:OnAcceptInvitationFromRoomSession]
RoomModule.OnAcceptInvitationFromRoomSession = function(self, customJoinInfo, bWasSuccessful)
  RoomLogic.OnAcceptInvitationFromRoomSession(customJoinInfo, bWasSuccessful)
end

-- Original source @RoomModule.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:CreatePlatformRoomSessionInfo]
RoomModule.CreatePlatformRoomSessionInfo = function(self)
  RoomLogic.CreatePlatformRoomSessionInfo()
end

-- Original source @RoomModule.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:CreatePlatformRoomSession]
RoomModule.CreatePlatformRoomSession = function(self, callBack, object)
  RoomLogic.CreatePlatformRoomSession(callBack, object)
end

-- Original source @RoomModule.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:JoinPlatforRmoomSession]
RoomModule.JoinPlatforRmoomSession = function(self, callBack, object)
  RoomLogic.JoinPlatforRmoomSession(callBack, object)
end

-- Original source @RoomModule.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:DestroyPlatformRoomSession]
RoomModule.DestroyPlatformRoomSession = function(self, callBack, object)
  RoomLogic.DestroyPlatformRoomSession(callBack, object)
end

-- Original source @RoomModule.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomModule][string:UpdatePlatformRoomSession]
RoomModule.UpdatePlatformRoomSession = function(self, callBack, object)
  RoomLogic:UpdatePlatformRoomSession(callBack, object)
end

return RoomModule
