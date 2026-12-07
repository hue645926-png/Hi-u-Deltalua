-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisRaidModule.IrisRaidModule
-- Debug sources: @IrisRaidModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisRaidModule = {}

-- Original source @IrisRaidModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:Ctor]
IrisRaidModule.Ctor = function(self)
end

-- Original source @IrisRaidModule.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:OnInitModule]
IrisRaidModule.OnInitModule = function(self)
  IrisRaidLogic.AddEventListener()
end

-- Original source @IrisRaidModule.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:OnDestroyModule]
IrisRaidModule.OnDestroyModule = function(self)
  IrisRaidLogic.RemoveEventListener()
  self:RemoveAllLuaEvent()
end

-- Original source @IrisRaidModule.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:OnGameFlowChangeLeave]
IrisRaidModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @IrisRaidModule.lua, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:ShowPreviewView]
IrisRaidModule.ShowPreviewView = function(self, RaidID)
  Module.IrisRaid.Field:SetPreviewRaidID(RaidID)
  return IrisRaidLogic.ShowPreview()
end

-- Original source @IrisRaidModule.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:ShowConditionsView]
IrisRaidModule.ShowConditionsView = function(self, Callback)
  return IrisRaidLogic.ShowConditionsView(Callback)
end

-- Original source @IrisRaidModule.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:ShowVoteView]
IrisRaidModule.ShowVoteView = function(self, Callback)
  return IrisRaidLogic.ShowVoteView(Callback)
end

-- Original source @IrisRaidModule.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:ShowMainView]
IrisRaidModule.ShowMainView = function(self, Callback)
  return IrisRaidLogic.ShowMainView(Callback)
end

-- Original source @IrisRaidModule.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:ShowTimeLeftWarning]
IrisRaidModule.ShowTimeLeftWarning = function(self)
  Module.CommonTips:ShowSimpleTip(self.Config.Loc.TimeRemain5Min)
end

-- Original source @IrisRaidModule.lua, lines 74-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:MissionFailed]
IrisRaidModule.MissionFailed = function(self, TimeLimit)
  local StartTimeStamp = UGameplayStatics.GetRealTimeSeconds(GetWorld())
  local ViewDesc = Module.IrisRaid.Config.Loc.RaidMissionFailed
  local PurchaseConfirmTips = {
    title = Module.IrisRaid.Config.Loc.RaidPurchaseReplay,
    desc = Module.IrisRaid.Config.Loc.RaidPurchaseReplay,
    confirmText = Module.IrisRaid.Config.Loc.RaidConfirm,
    cancelText = Module.IrisRaid.Config.Loc.RaidCancel
  }
  local GiveupConfirmTips = {
    title = Module.IrisRaid.Config.Loc.ReturnToSafeHouse,
    desc = Module.IrisRaid.Config.Loc.ReturnToSafeHouse,
    confirmText = Module.IrisRaid.Config.Loc.RaidConfirm,
    cancelText = Module.IrisRaid.Config.Loc.RaidCancel
  }
  Module.CommonTips:ShowReplayPurchaseView(ViewDesc, StartTimeStamp, TimeLimit, PurchaseConfirmTips, GiveupConfirmTips, IrisRaidLogic.GiveupReplay, IrisRaidLogic.ConfirmReplay)
end

-- Original source @IrisRaidModule.lua, lines 92-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:TeamAllDie]
IrisRaidModule.TeamAllDie = function(self, TimeLimit)
  local StartTimeStamp = UGameplayStatics.GetRealTimeSeconds(GetWorld())
  local ViewDesc = Module.IrisRaid.Config.Loc.RaidTeamDead
  local PurchaseConfirmTips = {
    title = Module.IrisRaid.Config.Loc.RaidPurchaseReplay,
    desc = Module.IrisRaid.Config.Loc.RaidPurchaseReplay,
    confirmText = Module.IrisRaid.Config.Loc.RaidConfirm,
    cancelText = Module.IrisRaid.Config.Loc.RaidCancel
  }
  local GiveupConfirmTips = {
    title = Module.IrisRaid.Config.Loc.ReturnToSafeHouse,
    desc = Module.IrisRaid.Config.Loc.ReturnToSafeHouse,
    confirmText = Module.IrisRaid.Config.Loc.RaidConfirm,
    cancelText = Module.IrisRaid.Config.Loc.RaidCancel
  }
  Module.CommonTips:ShowReplayPurchaseView(ViewDesc, StartTimeStamp, TimeLimit, PurchaseConfirmTips, GiveupConfirmTips, IrisRaidLogic.GiveupReplay, IrisRaidLogic.PurchaseRevive)
end

-- Original source @IrisRaidModule.lua, lines 110-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:ExitToSafeHouse]
IrisRaidModule.ExitToSafeHouse = function(self)
  local EMatchOverReason = import("EMatchOverReason")
  local ADFMGameController = import("DFMGameController")
  ADFMGameController.Get(GetWorld()):ClientQuit(EMatchOverReason.GiveUp)
end

-- Original source @IrisRaidModule.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:GetCurrentRaidId]
IrisRaidModule.GetCurrentRaidId = function(self)
  return self.Field:GetCurrentRaidId()
end

-- Original source @IrisRaidModule.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:GetCurrentRule]
IrisRaidModule.GetCurrentRule = function(self)
  return self.Field:GetCurrentRule()
end

-- Original source @IrisRaidModule.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidModule][string:GetCurrentSpawnPoint]
IrisRaidModule.GetCurrentSpawnPoint = function(self)
  return self.Field:GetCurrentSpawnPoint()
end

return IrisRaidModule
