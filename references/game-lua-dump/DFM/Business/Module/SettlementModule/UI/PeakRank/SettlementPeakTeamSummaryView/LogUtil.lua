-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakTeamSummaryView
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementPeakTeamSummaryView = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakTeamSummaryView][string:BuildTeamsInfo].<upvalue:loginfo>
SettlementPeakTeamSummaryView.BuildTeamsInfo = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakTeamSummaryView][string:OnInitExtraData].<upvalue:logwarning>
SettlementPeakTeamSummaryView.OnInitExtraData = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return SettlementPeakTeamSummaryView
