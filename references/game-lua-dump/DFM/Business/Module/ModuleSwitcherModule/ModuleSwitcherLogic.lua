-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherLogic
-- Debug sources: @ModuleSwitcherLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleSwitcherLogic = {}

-- Original source @ModuleSwitcherLogic.lua, lines 17-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherLogic][string:_AddListeners]
ModuleSwitcherLogic.AddListeners = function()
  Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated:AddListener(ModuleSwitcherLogic._OnModuleSwitcher)
  if IsPS5Family() then
    loginfo("ModuleSwitcherLogic._AddListeners  OnPlatformChunksDownloadCompleteDelegate")
    if Module.ConsolePackage and not Module.ConsolePackage:IsPlayGoFinished() then
      Server.ModuleSwitcherServer:SetIsPlayGoLoadFinish(false)
    else
      Server.ModuleSwitcherServer:SetIsPlayGoLoadFinish(true)
    end
    local DFMInitialChunkManager = UDFMInitialChunkManager.Get(GetWorld())
    if DFMInitialChunkManager then
      DFMInitialChunkManager.OnPlatformChunksDownloadCompleteDelegate:Add(ModuleSwitcherLogic._OnPlatformChunksDownloadFinished)
    end
  end
end

-- Original source @ModuleSwitcherLogic.lua, lines 37-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherLogic][string:_RemoveListeners]
ModuleSwitcherLogic.RemoveListeners = function()
  Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated:RemoveListener(ModuleSwitcherLogic._OnModuleSwitcher)
  if IsPS5Family() then
    loginfo("ModuleSwitcherLogic._RemoveListeners  OnPlatformChunksDownloadCompleteDelegate")
    local DFMInitialChunkManager = UDFMInitialChunkManager.Get(GetWorld())
    if DFMInitialChunkManager then
      DFMInitialChunkManager.OnPlatformChunksDownloadCompleteDelegate:Remove(ModuleSwitcherLogic._OnPlatformChunksDownloadFinished)
    end
  end
end

-- Original source @ModuleSwitcherLogic.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherLogic][string:_OnPlatformChunksDownloadFinished]
ModuleSwitcherLogic.OnPlatformChunksDownloadFinished = function()
  if IsPS5Family() then
    Server.ModuleSwitcherServer:SetIsPlayGoLoadFinish(true)
  end
end

-- Original source @ModuleSwitcherLogic.lua, lines 56-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherLogic][string:_OnModuleSwitcher]
ModuleSwitcherLogic.OnModuleSwitcher = function()
  local needTip = false
  if Server.MatchServer:GetIsIdle() or Server.MatchServer:GetIsMatching() then
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) and Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceSOL) ~= EFirstLockResult.Open then
      needTip = true
    end
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceMP) ~= EFirstLockResult.Open then
      needTip = true
    end
  end
  if needTip and Module.ModuleSwitcher.Field._OpenTip == false then
    Module.ModuleSwitcher.Field._OpenTip = true
    if Server.MatchServer:GetIsMatching() then
      Server.TeamServer:SendCancelMatching()
    end
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.ModuleSwitcher.Config.Loc.ModuleCloseBackToHall, function()
      Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
      Server.GameModeServer:SetMatchModes({})
      Module.IrisSafeHouse:RedirectEnterToModeHallFlow()
      Module.ModuleSwitcher.Field._OpenTip = false
    end, Module.ModuleSwitcher.Config.Loc.ModuleSwitcherConfirmBtnText)
  end
end

return ModuleSwitcherLogic
