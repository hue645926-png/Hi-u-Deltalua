-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisRaidModule.IrisRaidLogic
-- Debug sources: @IrisRaidLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisRaidLogic = {}

-- Original source @IrisRaidLogic.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:RemoveEventListener]
IrisRaidLogic.RemoveEventListener = function()
end

-- Original source @IrisRaidLogic.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:ShowPreview]
IrisRaidLogic.ShowPreview = function()
  logwarning("IrisRaidLogic.ShowPreview")

  local function fOnLoadComplete(uiIns)
    Module.IrisRaid.Field:SetPreiviewPanel(uiIns)
  end

  local Preview = Module.IrisRaid.Field:GetPreviewPanel()
  if Preview then
    logwarning("IrisRaidLogic.ShowPreview2")
    Preview:Show()
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.RaidPreview, fOnLoadComplete)
  end
end

-- Original source @IrisRaidLogic.lua, lines 31-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:ShowConditionsView]
IrisRaidLogic.ShowConditionsView = function(Callback)
  logwarning("IrisRaidLogic.RaidConditionsView")

  local function fOnLoadComplete(uiIns)
    Module.IrisRaid.Field:SetConditionsView(uiIns)
    if Callback then
      Callback(uiIns)
    end
  end

  local ConditionView = Module.IrisRaid.Field:GetConditionsView()
  if ConditionView then
    logwarning("IrisRaidLogic.RaidConditionsView2")
    ConditionView:Show()
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.RaidConditionsView, fOnLoadComplete)
  end
end

-- Original source @IrisRaidLogic.lua, lines 47-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:ShowVoteView]
IrisRaidLogic.ShowVoteView = function(Callback)
  logwarning("IrisRaidLogic.ShowVoteView")

  local function fOnLoadComplete(uiIns)
    Module.IrisRaid.Field:SetVoteView(uiIns)
    if Callback then
      Callback(uiIns)
    end
  end

  local VoteView = Module.IrisRaid.Field:GetVoteView()
  if VoteView then
    logwarning("IrisRaidLogic.ShowVoteView2")
    VoteView:Show()
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.RadidVoteView, fOnLoadComplete)
  end
end

-- Original source @IrisRaidLogic.lua, lines 63-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:ShowMainView]
IrisRaidLogic.ShowMainView = function(Callback)
  logwarning("IrisRaidLogic.ShowMainView")

  local function fOnLoadComplete(uiIns)
    Module.IrisRaid.Field:SetMainView(uiIns)
    if Callback then
      Callback(uiIns)
    end
  end

  local MainView = Module.IrisRaid.Field:GetMainView()
  if MainView then
    logwarning("IrisRaidLogic.ShowMainView2")
    MainView:Show()
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.RaidMainView, fOnLoadComplete)
  end
end

-- Original source @IrisRaidLogic.lua, lines 80-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:GiveupReplay]
IrisRaidLogic.GiveupReplay = function()
  logwarning("IrisRaidLogic.GiveupReplay")
  local UIrisWorldGamePlayUtils = import("IrisWorldGamePlayUtils")
  UIrisWorldGamePlayUtils.PlayerExitRaidGame(GetWorld())
end

-- Original source @IrisRaidLogic.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:ConfirmReplay]
IrisRaidLogic.ConfirmReplay = function()
  logwarning("IrisRaidLogic.ConfirmReplay")
  local UIrisWorldGamePlayUtils = import("IrisWorldGamePlayUtils")
  UIrisWorldGamePlayUtils.ReplayRaidMission(GetWorld())
end

-- Original source @IrisRaidLogic.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:PurchaseRevive]
IrisRaidLogic.PurchaseRevive = function()
  logwarning("IrisRaidLogic.PurchaseRevive")
  local UIrisWorldGamePlayUtils = import("IrisWorldGamePlayUtils")
  UIrisWorldGamePlayUtils.PlayerUseResurrectCoin(GetWorld())
end

-- Original source @IrisRaidLogic.lua, lines 100-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidLogic][string:VoteGiveUp]
IrisRaidLogic.VoteGiveUp = function(GiveUp)
  logwarning("IrisRaidLogic.VoteGiveUp")
  local UIrisWorldGamePlayUtils = import("IrisWorldGamePlayUtils")
  UIrisWorldGamePlayUtils.PlayerGiveUpRaidGame(GetWorld(), GiveUp)
end

return IrisRaidLogic
