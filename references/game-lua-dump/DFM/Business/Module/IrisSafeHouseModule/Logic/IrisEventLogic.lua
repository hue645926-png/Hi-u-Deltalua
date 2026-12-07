-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisEventLogic
-- Debug sources: @IrisEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisEventLogic = {}

-- Original source @IrisEventLogic.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisEventLogic][string:AddIrisListeners]
IrisEventLogic.AddIrisListeners = function()
  Server.MatchServer.Events.evtStartMatching:AddListener(IrisEventLogic.OnStartMatch)
  local GameInst = GetGameInstance()
  UGPGameplayGlobalDelegates.Get(GameInst).OnIrisSafeHouseResetHUD:Clear()
  UGPGameplayGlobalDelegates.Get(GameInst).OnIrisSafeHouseResetHUD:Add(IrisEventLogic.OnIrisSafeHouseResetHUDCall)
end

-- Original source @IrisEventLogic.lua, lines 25-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisEventLogic][string:RemoveIrisListeners]
IrisEventLogic.RemoveIrisListeners = function()
  Server.MatchServer.Events.evtStartMatching:RemoveListener(IrisEventLogic.OnStartMatch)
  local GameInst = GetGameInstance()
end

-- Original source @IrisEventLogic.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisEventLogic][string:OnStartMatch]
IrisEventLogic.OnStartMatch = function(mapId)
  if mapId == 24 then
    EnterIrisWorldLogic.PendingEnterIrisWorld()
  end
end

return IrisEventLogic
