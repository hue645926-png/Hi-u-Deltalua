-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingModule.RankingField
-- Debug sources: @RankingField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingField = {}

-- Original source @RankingField.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:Ctor]
RankingField.Ctor = function(self)
  loginfo("RankingField:Ctor")
end

-- Original source @RankingField.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetIsRankingVar]
RankingField.SetIsRankingVar = function(self, bRankingVar)
end

-- Original source @RankingField.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetMainPanel]
RankingField.SetMainPanel = function(self, mainPanel)
end

-- Original source @RankingField.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetMainPanel]
RankingField.GetMainPanel = function(self)
end

-- Original source @RankingField.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetMainPanelHandle]
RankingField.SetMainPanelHandle = function(self, mainPanelHandle)
  loginfo("RankingField:SetMainPanelHandle", mainPanelHandle)
  self._mainPanelHandle = mainPanelHandle
end

-- Original source @RankingField.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetMainPanelHandle]
RankingField.GetMainPanelHandle = function(self)
  loginfo("RankingField:GetMainPanelHandle")
  return self._mainPanelHandle
end

-- Original source @RankingField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:OnDeclareField]
RankingField.OnDeclareField = function(self)
  loginfo("RankingField:OnDeclareField")
end

-- Original source @RankingField.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:OnClearField]
RankingField.OnClearField = function(self)
  loginfo("RankingField:OnClearField")
end

-- Original source @RankingField.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:OnDestroyField]
RankingField.OnDestroyField = function(self)
  loginfo("RankingField:OnDestroyField")
end

-- Original source @RankingField.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetDefinedMaxMajorLevel]
RankingField.GetDefinedMaxMajorLevel = function(self)
  return self._definedMaxMajorLevel
end

-- Original source @RankingField.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetDefinedMaxMajorLevel]
RankingField.SetDefinedMaxMajorLevel = function(self, definedMaxMajorLevel)
  loginfo("RankingField:SetDefinedMaxMajorLevel", definedMaxMajorLevel)
  self._definedMaxMajorLevel = definedMaxMajorLevel
end

-- Original source @RankingField.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetSortedMinorTable]
RankingField.GetSortedMinorTable = function(self)
  return self._sortedMinorTable
end

-- Original source @RankingField.lua, lines 82-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetSortedMinorTable]
RankingField.SetSortedMinorTable = function(self, sortedMinorTable)
  loginfo("RankingField:SetSortedMinorTable")
  self._sortedMinorTable = sortedMinorTable
end

-- Original source @RankingField.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetMajorLevel2MinorList]
RankingField.GetMajorLevel2MinorList = function(self)
  return self._majorLevel2MinorList
end

-- Original source @RankingField.lua, lines 91-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetMajorLevel2MinorList]
RankingField.SetMajorLevel2MinorList = function(self, majorLevel2MinorList)
  loginfo("RankingField:SetMajorLevel2MinorList")
  logtable(majorLevel2MinorList, true)
  self._majorLevel2MinorList = majorLevel2MinorList
end

-- Original source @RankingField.lua, lines 97-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetCheckSeasonSettlementDelayHandle]
RankingField.SetCheckSeasonSettlementDelayHandle = function(self, checkSeasonSettlementDelayHandle)
  loginfo("RankingField:SetCheckSeasonSettlementDelayHandle")
  self:ClearCheckSeasonSettlementDelayHandle()
  self._checkSeasonSettlementDelayHandle = checkSeasonSettlementDelayHandle
end

-- Original source @RankingField.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:ClearCheckSeasonSettlementDelayHandle]
RankingField.ClearCheckSeasonSettlementDelayHandle = function(self)
  loginfo("RankingField:ClearCheckSeasonSettlementDelayHandle")
  if self._checkSeasonSettlementDelayHandle then
    Timer.CancelDelay(self._checkSeasonSettlementDelayHandle)
  end
end

-- Original source @RankingField.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:CatchNewSeasonComingTime]
RankingField.CatchNewSeasonComingTime = function(self, newSeasonComingTime)
  loginfo("RankingField:CatchNewSeasonComingTime", newSeasonComingTime)
  self._newSeasonComingTime = newSeasonComingTime
end

-- Original source @RankingField.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetNewSeasonComingTime]
RankingField.GetNewSeasonComingTime = function(self)
  return self._newSeasonComingTime
end

-- Original source @RankingField.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetIsShowingSeasonRestartWindow]
RankingField.GetIsShowingSeasonRestartWindow = function(self)
  loginfo("RankingField:GetIsShowingSeasonRestartWindow")
  return self._isShowingSeasonRestartWindow
end

-- Original source @RankingField.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetIsShowingSeasonRestartWindow]
RankingField.SetIsShowingSeasonRestartWindow = function(self, isShowingSeasonRestartWindow)
  logerror("RankingField:SetIsShowingSeasonRestartWindow", isShowingSeasonRestartWindow)
  self._isShowingSeasonRestartWindow = isShowingSeasonRestartWindow
end

-- Original source @RankingField.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetPeakDefinedMaxMajorLevel]
RankingField.GetPeakDefinedMaxMajorLevel = function(self)
  return self._peakDefinedMaxMajorLevel
end

-- Original source @RankingField.lua, lines 136-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetPeakDefinedMaxMajorLevel]
RankingField.SetPeakDefinedMaxMajorLevel = function(self, peakDefinedMaxMajorLevel)
  loginfo("RankingField:SetPeakDefinedMaxMajorLevel", peakDefinedMaxMajorLevel)
  self._peakDefinedMaxMajorLevel = peakDefinedMaxMajorLevel
end

-- Original source @RankingField.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetPeakSortedMinorTable]
RankingField.GetPeakSortedMinorTable = function(self)
  return self._peakSortedMinorTable
end

-- Original source @RankingField.lua, lines 147-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetPeakSortedMinorTable]
RankingField.SetPeakSortedMinorTable = function(self, peakSortedMinorTable)
  loginfo("RankingField:SetPeakSortedMinorTable")
  self._peakSortedMinorTable = peakSortedMinorTable
end

-- Original source @RankingField.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetPeakGameplayDesMap]
RankingField.GetPeakGameplayDesMap = function(self)
  return self._peakGameplayDesMap
end

-- Original source @RankingField.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetPeakGameplayDesMap]
RankingField.SetPeakGameplayDesMap = function(self, peakGameplayDesMap)
  self._peakGameplayDesMap = peakGameplayDesMap
end

-- Original source @RankingField.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:SetSeasonRestartGMParam]
RankingField.SetSeasonRestartGMParam = function(self, seasonRestartGMParam)
  loginfo("RankingField:SetSeasonRestartGMParam", seasonRestartGMParam)
  self._seasonRestartGMParam = seasonRestartGMParam
end

-- Original source @RankingField.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingField][string:GetSeasonRestartGMParam]
RankingField.GetSeasonRestartGMParam = function(self)
  return self._seasonRestartGMParam
end

return RankingField
