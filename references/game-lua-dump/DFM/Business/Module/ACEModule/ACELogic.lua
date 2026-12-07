-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ACEModule.ACELogic
-- Debug source: @ACELogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ACEModule/ACELogic.lua
-- Native chunk: module_bytecode/000141_ACELogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMACE)

local function log(...)
  logerror("[ACELogic]", ...)
end

local ACELogic = {}
local UACEManager = import("AntiCheatExpertSDKManager")
local this = ACELogic

function ACELogic.CallGameTssFunc(funcName, ...)
  log("ACELogic.CallGameTssFunc", funcName)
  if not IsConsole() then
    local gameACEIns = UACEManager.Get(GetGameInstance())
    log(gameACEIns)
    if gameACEIns then
      local func = gameACEIns[funcName]
      if func then
        func(gameACEIns, ...)
      else
        log(funcName, "找不到方法")
      end
    else
      log("Error No GameACEIns")
    end
  end
end

function ACELogic.AddListener()
  log("AddListener")
  Facade.ProtoManager:AddNtfListener("CSAceAntiDataTransferNtf", this._OnRecvACEData)
  Server.AccountServer.Events.evtOnAccountLoginSuccess:AddListener(this.Init)
end

function ACELogic.RemoveListener()
  log("RemoveListener")
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  Server.AccountServer.Events.evtOnAccountLoginSuccess:RemoveListener(this.Init)
end

function ACELogic.Init(res)
  Module.ACE:OnGetConnectResult(res)
  this._OnStartAntiDataTransfer(res)
end

function ACELogic._OnStartAntiDataTransfer(res)
  log("StartAntiDataTransfer")
  local name = res.name
  local buf = res.data
  local crc = res.crc
  log("ACELogic._OnStartAntiDataTransfer: name ", name, "crc", crc)
  ACELogic.CallGameTssFunc("OnStartAntiDataTransfer", name, buf, crc)
end

function ACELogic._OnRecvACEData(ntf)
  log("_OnRecvACEData")
  local data = ntf.anti_data
  ACELogic.CallGameTssFunc("OnRecvACEData", data)
end

return ACELogic
