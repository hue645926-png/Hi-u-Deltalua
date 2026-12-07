-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoomModule.Logic.RoomViewLogic
-- Debug sources: @RoomViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoomViewLogic = {}

-- Original source @RoomViewLogic.lua, lines 7-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:ShowRoomListView]
RoomViewLogic.ShowRoomListView = function()
  local gameMode = Server.RoomServer:GetCurMatchGameMode()
  local switchId = gameMode == MatchGameMode.WorldGameMode and SwitchSystemID.SwitchSystemSOLRoom or SwitchSystemID.SwitchSystemMPRoom
  if _WITH_EDITOR == 1 or Module.Room.Field:GetGMFlag() then
    local curGameMode = Server.RoomServer:GetCurMatchGameMode()
    if curGameMode == MatchGameMode.TDMGameMode or curGameMode == MatchGameMode.WorldGameMode then
      if not Module.Room.Field:GetRoomSelectPanelHandle() then
        Module.Room.Field:SetRoomSelectPanelHandle(Facade.UIManager:AsyncShowUI(UIName2ID.RoomSelectPanel))
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.NotInRightModeTip)
    end
  elseif not Module.Room.Field:GetRoomSelectPanelHandle() then
    Module.Room.Field:SetRoomSelectPanelHandle(Module.ModuleSwitcher:ModuleOpenByCheck(switchId, UIName2ID.RoomSelectPanel))
  end
end

-- Original source @RoomViewLogic.lua, lines 27-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:ShowRoomMainPanel]
RoomViewLogic.ShowRoomMainPanel = function(fCallback, bForceOpen)
  local uiNavId = UIName2ID.RoomMainPanel
  local switchId = SwitchSystemID.SwitchSystemSOLRoom
  local gameMode = Server.RoomServer:GetCurMatchGameMode()
  gameMode = setdefault(gameMode, MatchGameMode.WorldGameMode)
  if gameMode == MatchGameMode.WorldGameMode then
    uiNavId = UIName2ID.RoomMainPanel
    switchId = SwitchSystemID.SwitchSystemSOLRoom
  elseif gameMode == MatchGameMode.TDMGameMode then
    uiNavId = UIName2ID.RoomMPMainPanel
    switchId = SwitchSystemID.SwitchSystemMPRoom
  end
  RoomViewLogic.CloseRoomMainPanel()
  local bIsInvited = Server.RoomServer:GetIsInvitedToRoom()
  if _WITH_EDITOR == 1 or Module.Room.Field:GetGMFlag() or bForceOpen or bIsInvited then
    if not Module.Room.Field:GetRoomMainPanelHandle() and not RoomViewLogic.bLoadLobby then
      Module.Room.Field:SetRoomMainPanelHandle(Facade.UIManager:AsyncShowUI(uiNavId, fCallback))
    end
  else
    local function fFailCallback()
      Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.EnterRoomMainPanelFailed)
    end
    
    if not Module.Room.Field:GetRoomMainPanelHandle() then
      if switchId == SwitchSystemID.SwitchSystemMPRoom then
        if not RoomViewLogic.bLoadLobby then
          Module.Room.Field:SetRoomMainPanelHandle(Facade.UIManager:AsyncShowUI(uiNavId, fCallback))
        end
      elseif not RoomViewLogic.bLoadLobby then
        Module.Room.Field:SetRoomMainPanelHandle(Module.ModuleSwitcher:ModuleOpenByCheck(switchId, uiNavId, fFailCallback, fCallback))
      end
    end
  end
end

-- Original source @RoomViewLogic.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:ShowPasswordPanel]
RoomViewLogic.ShowPasswordPanel = function(roomInfo)
  Facade.UIManager:AsyncShowUI(UIName2ID.RoomPasswordPopWindow, nil, nil, roomInfo)
end

-- Original source @RoomViewLogic.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:ShowEditTeamNamePopWindow]
RoomViewLogic.ShowEditTeamNamePopWindow = function(name, teamId)
  Facade.UIManager:AsyncShowUI(UIName2ID.RoomTeamNamePopWindow, nil, nil, name, teamId)
end

-- Original source @RoomViewLogic.lua, lines 75-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:ShowCreateRoomPanel]
RoomViewLogic.ShowCreateRoomPanel = function()
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.RoomCreatePopWindow, nil, nil)
  Module.Room.Field:SetRoomCreatePopWindowHandle(handle)
end

-- Original source @RoomViewLogic.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:ShowRoomSettingPanel]
RoomViewLogic.ShowRoomSettingPanel = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.RoomSettingPopWindow, nil, nil)
end

-- Original source @RoomViewLogic.lua, lines 85-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:CloseRoomMainPanel]
RoomViewLogic.CloseRoomMainPanel = function()
  local uiNavId = UIName2ID.RoomMainPanel
  local gameMode = Server.RoomServer:GetCurMatchGameMode()
  if gameMode == MatchGameMode.WorldGameMode then
    uiNavId = UIName2ID.RoomMainPanel
  elseif gameMode == MatchGameMode.TDMGameMode then
    uiNavId = UIName2ID.RoomMPMainPanel
  end
  if Module.Room.Field:GetRoomMainPanelHandle() then
    local uiIns = Module.Room.Field:GetRoomMainPanelHandle():GetUIIns()
    if uiIns then
      Facade.UIManager:TryPopToStackUI(uiIns)
      local curStackUI = Facade.UIManager:GetCurrentStackUI()
      if curStackUI and curStackUI.UINavID == uiNavId then
        if Facade.UIManager:GetStackUICount() == 1 then
          Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
          logerror("RoomViewLogic.CloseRoomMainPanel 层级错误，自建房UI在最底层")
          
          local function fLoadFinishCallback()
            RoomViewLogic.bLoadLobby = false
          end
          
          if gameMode == MatchGameMode.WorldGameMode then
            Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel, fLoadFinishCallback)
          else
            Facade.UIManager:AsyncShowUI(UIName2ID.BattlefieldEntryMainPanel, fLoadFinishCallback)
          end
          RoomViewLogic.bLoadLobby = true
        end
        Facade.UIManager:PopStackUI()
      else
        Facade.UIManager:CloseUIByHandle(Module.Room.Field:GetRoomMainPanelHandle())
      end
    else
      Facade.UIManager:CloseUIByHandle(Module.Room.Field:GetRoomMainPanelHandle())
    end
    Module.Room.Field:SetRoomMainPanelHandle(nil)
  end
end

-- Original source @RoomViewLogic.lua, lines 123-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomViewLogic][string:GetIsInRoom]
RoomViewLogic.GetIsInRoom = function()
  local uiNavId
  local gameMode = Server.RoomServer:GetCurMatchGameMode()
  if gameMode == MatchGameMode.WorldGameMode then
    uiNavId = UIName2ID.RoomMainPanel
  elseif gameMode == MatchGameMode.TDMGameMode then
    uiNavId = UIName2ID.RoomMPMainPanel
  end
  if not uiNavId then
    return false
  end
  local targetUIInst = Facade.UIManager:GetStackUIByUINavId(uiNavId)
  if targetUIInst then
    return true
  else
    return false
  end
end

return RoomViewLogic
