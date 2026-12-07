-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDReconnectLogic
-- Debug sources: @LobbyBHDReconnectLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDReconnectLogic = {}

-- Original source @LobbyBHDReconnectLogic.lua, lines 11-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDReconnectLogic][string:_StartReconnectArgsProcess]
LobbyBHDReconnectLogic.StartReconnectArgsProcess = function(bhdArgs)
  logerror("[LobbyBHDReconnectLogic - BHD断线重连] 开始重连 *** 切GameFlow LobbyBHD _CacheReconnectArgsProcess", bhdArgs)
  Module.LobbyBHD.Field:SetReconnectBHDArgs(bhdArgs)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.LobbyBHD then
    Module.LobbyBHD.Config.Events.evtLobbyBHDReconnectDS:Invoke()
  else
    Module.IrisSafeHouse.Config.flowEvtToEnterLobbyBHD:Invoke("", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
  end
end

-- Original source @LobbyBHDReconnectLogic.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDReconnectLogic][string:_SuccessConnectToBHDProcess]
LobbyBHDReconnectLogic.SuccessConnectToBHDProcess = function()
  logwarning("[LobbyBHDEventLogic - BHD断线重连] 重连成功 *** BHDConnectDSSuccess 状态设置为结束")
  Module.LobbyBHD.Field:SetIsNeedReconnect(false)
end

-- Original source @LobbyBHDReconnectLogic.lua, lines 27-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDReconnectLogic][string:_FailReconnectToBHDProcess]
LobbyBHDReconnectLogic.FailReconnectToBHDProcess = function()
  logerror("[LobbyBHDReconnectLogic - BHD断线重连] 失败触发取消 *** _FailReconnectToBHDProcess 重连次数大于", LobbyBHDReconnectLogic.MAX_RECONNECT_TIMES, "清空重连信息，停留在BHD大厅")
  Module.LobbyBHD.Field:SetReconnectBHDArgs(nil)
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  if bhdGameController:GetDFExhibition() then
    Module.LobbyBHD:KillUE5(EDFKillBHDReason.ConnectDSFinalFailed)
    loginfo("[LobbyBHDReconnectLogic - BHD断线重连]  失败触发取消 *** Module.ReconnectModule:CancelReconnect() KillUE5")
  else
    loginfo("[LobbyBHDReconnectLogic - BHD断线重连]  失败触发取消 *** Module.ReconnectModule:CancelReconnect()")
  end
  Module.Reconnect:CancelReconnect()
  Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.ReconnectFailedSimpleTip)
end

return LobbyBHDReconnectLogic
