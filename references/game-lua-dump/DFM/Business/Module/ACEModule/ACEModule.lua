-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ACEModule.ACEModule
-- Debug source: @ACEModule.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ACEModule/ACEModule.lua
-- Native chunk: module_bytecode/000142_ACEModule.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMACE)
local ACEModule = class("ACEModule", require("DFM.YxFramework.Managers.Module.ModuleBase"))
local ACELogic = require("DFM.Business.Module.ACEModule.ACELogic")
local UGameSDKManager = import("GameSDKManager")

function ACEModule:Ctor()
  loginfo("[ACELogic]:Ctor")
end

function ACEModule:OnInitModule()
  ACELogic.AddListener()
  self._gameConnectIns = UGameSDKManager.GetGameConnectIns(GetGameInstance())
  if self._gameConnectIns then
    self._gameConnectIns.OnACEDisconnectDelegate:Clear()
    self._gameConnectIns.OnACEDisconnectDelegate:Add(CreateCPlusCallBack(self.OnDisConnect, self))
  end
end

function ACEModule:OnDestroyModule()
  ACELogic.RemoveListener()
end

function ACEModule:OnGameFlowChangeLeave(gameFlowType)
end

function ACEModule:OnGameFlowChangeEnter(gameFlowType)
end

function ACEModule:GetLastAreaID()
  local areaID = Facade.ConfigManager:GetString("lastUserAreaId", "")
  return areaID
end

function ACEModule:GetACETicket()
  local ace_token = Server.AccountServer:GetACETicket()
  logerror("[ACEModule]:GetACETicket", ace_token)
  return ace_token
end

function ACEModule:OnGetConnectResult(OnConnectInfo)
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  local channelId = Server.SDKInfoServer:GetChannel()
  ACELogic.CallGameTssFunc("OnGetConnectResult", true, openId, channelId, true)
end

function ACEModule:OnDisConnect()
  ACELogic.CallGameTssFunc("OnDisConnect")
end

function ACEModule:SendAceData(antiDataStr)
  local req = pb.CSAceSendAntiDataNtf:New()
  req.anti_data = antiDataStr
  req:Request()
end

function ACEModule:SendLightFeatureData(lightFeatureDataStr)
  local req = pb.CSAceSendLightFeatureDataNtf:New()
  req.light_feature_data = lightFeatureDataStr
  req:Request()
end

function ACEModule:LogOn()
end

return ACEModule
