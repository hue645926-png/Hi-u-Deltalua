-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TournamentModule.TournamentField
-- Debug sources: @TournamentField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentField = {}

-- Original source @TournamentField.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:Ctor]
TournamentField.Ctor = function(self)
  loginfo("TournamentField:Ctor")
end

-- Original source @TournamentField.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:SetIsTournamentVar]
TournamentField.SetIsTournamentVar = function(self, bTournamentVar)
end

-- Original source @TournamentField.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:SetMainPanel]
TournamentField.SetMainPanel = function(self, mainPanel)
end

-- Original source @TournamentField.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:GetMainPanel]
TournamentField.GetMainPanel = function(self)
end

-- Original source @TournamentField.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:SetMainPanelHandle]
TournamentField.SetMainPanelHandle = function(self, mainPanelHandle)
  loginfo("TournamentField:SetMainPanelHandle", mainPanelHandle)
  self._mainPanelHandle = mainPanelHandle
end

-- Original source @TournamentField.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:GetMainPanelHandle]
TournamentField.GetMainPanelHandle = function(self)
  loginfo("TournamentField:GetMainPanelHandle")
  return self._mainPanelHandle
end

-- Original source @TournamentField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:OnDeclareField]
TournamentField.OnDeclareField = function(self)
  loginfo("TournamentField:OnDeclareField")
end

-- Original source @TournamentField.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:OnClearField]
TournamentField.OnClearField = function(self)
  loginfo("TournamentField:OnClearField")
end

-- Original source @TournamentField.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:OnDestroyField]
TournamentField.OnDestroyField = function(self)
  loginfo("TournamentField:OnDestroyField")
  self:ClearCheckSeasonSettlementDelayHandle()
end

-- Original source @TournamentField.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:GetSortedTitleTable]
TournamentField.GetSortedTitleTable = function(self)
  return self._sortedTitleTable
end

-- Original source @TournamentField.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:SetSortedTitleTable]
TournamentField.SetSortedTitleTable = function(self, sortedTitleTable)
  loginfo("TournamentField:SetSortedTitleTable")
  self._sortedTitleTable = sortedTitleTable
end

-- Original source @TournamentField.lua, lines 77-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:SetCheckSeasonSettlementDelayHandle]
TournamentField.SetCheckSeasonSettlementDelayHandle = function(self, checkSeasonSettlementDelayHandle)
  loginfo("TournamentField:SetCheckSeasonSettlementDelayHandle")
  self:ClearCheckSeasonSettlementDelayHandle()
  self._checkSeasonSettlementDelayHandle = checkSeasonSettlementDelayHandle
end

-- Original source @TournamentField.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:ClearCheckSeasonSettlementDelayHandle]
TournamentField.ClearCheckSeasonSettlementDelayHandle = function(self)
  loginfo("TournamentField:ClearCheckSeasonSettlementDelayHandle")
  if self._checkSeasonSettlementDelayHandle then
    Timer.CancelDelay(self._checkSeasonSettlementDelayHandle)
  end
end

-- Original source @TournamentField.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:CatchNewSeasonComingTime]
TournamentField.CatchNewSeasonComingTime = function(self, newSeasonComingTime)
  loginfo("TournamentField:CatchNewSeasonComingTime", newSeasonComingTime)
  self._newSeasonComingTime = newSeasonComingTime
end

-- Original source @TournamentField.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:GetNewSeasonComingTime]
TournamentField.GetNewSeasonComingTime = function(self)
  return self._newSeasonComingTime
end

-- Original source @TournamentField.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:GetIsShowingSeasonRestartWindow]
TournamentField.GetIsShowingSeasonRestartWindow = function(self)
  loginfo("TournamentField:GetIsShowingSeasonRestartWindow")
  return self._isShowingSeasonRestartWindow
end

-- Original source @TournamentField.lua, lines 104-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentField][string:SetIsShowingSeasonRestartWindow]
TournamentField.SetIsShowingSeasonRestartWindow = function(self, isShowingSeasonRestartWindow)
  logerror("TournamentField:SetIsShowingSeasonRestartWindow", isShowingSeasonRestartWindow)
  self._isShowingSeasonRestartWindow = isShowingSeasonRestartWindow
end

return TournamentField
