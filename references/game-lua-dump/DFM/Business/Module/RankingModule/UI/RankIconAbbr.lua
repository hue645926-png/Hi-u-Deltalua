-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingModule.UI.RankIconAbbr
-- Debug sources: @RankIconAbbr.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankIconAbbr = {}

-- Original source @RankIconAbbr.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconAbbr][string:Ctor]
RankIconAbbr.Ctor = function(self)
  self._wtMajorIcon = self:Wnd("DFImage_SmallFlatIcon", UIImage)
  self._wtMinorIcon = self:Wnd("DFImage_SmallFlatNum", UIImage)
end

-- Original source @RankIconAbbr.lua, lines 16-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconAbbr][string:SetRankingIconByScore]
RankIconAbbr.SetRankingIconByScore = function(self, score)
  local rankIconTable = Module.Ranking:GetRankIconByScore(score)
  if rankIconTable then
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMinorIcon.Slot:SetZorder(1)
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorAbbr)
    self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorAbbr)
    local minorData = Module.Ranking:GetMinorDataByScore(score)
    if minorData and minorData.MajorRankEnlisted == Module.Ranking:GetDefinedMaxMajorLevel() then
      self._wtMinorIcon:Collapsed()
    end
  end
end

-- Original source @RankIconAbbr.lua, lines 32-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconAbbr][string:SetTournamentIconByScore]
RankIconAbbr.SetTournamentIconByScore = function(self, score, serial)
  local rankIconTable = Module.Tournament:GetRankIconByScore(score, serial)
  if rankIconTable then
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMinorIcon.Slot:SetZorder(1)
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorAbbr)
    self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorAbbr)
    local rankData = Module.Tournament:GetRankDataByScore(score, serial)
    if rankData and rankData.TierTypeID == Module.Tournament:GetDefinedMaxMajorLevel(serial) then
      self._wtMinorIcon:Collapsed()
    end
  end
end

-- Original source @RankIconAbbr.lua, lines 47-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconAbbr][string:SetCommanderIconByScore]
RankIconAbbr.SetCommanderIconByScore = function(self, score, serial)
  local rankIconTable = Module.Tournament:GetCommanderRankIconByScore(score, serial)
  if rankIconTable then
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMinorIcon.Slot:SetZorder(1)
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorAbbr)
    self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorAbbr)
    local rankData = Module.Tournament:GetCommanderRankDataByScore(score, serial)
    if rankData and rankData.TierTypeID == Module.Tournament:GetCommanderDefinedMaxMajorLevel(serial) then
      self._wtMinorIcon:Collapsed()
    end
  end
end

-- Original source @RankIconAbbr.lua, lines 62-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconAbbr][string:SetPeakIconByScore]
RankIconAbbr.SetPeakIconByScore = function(self, score)
  self:SetIsPeak(true)
  local rankIconTable = Module.Ranking:GetPeakRankIconByScore(score)
  if rankIconTable then
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMinorIcon.Slot:SetZorder(1)
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorAbbr)
    local minorData = Module.Ranking:GetPeakMinorDataByScore(score)
    if not rankIconTable.minorAbbr or minorData and minorData.MajorRankID == Module.Ranking:GetPeakDefinedMaxMajorLevel() then
      self._wtMinorIcon:Collapsed()
    else
      self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorAbbr)
    end
  end
end

-- Original source @RankIconAbbr.lua, lines 79-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconAbbr][string:SetRankIconNone]
RankIconAbbr.SetRankIconNone = function(self)
  self._wtMajorIcon:AsyncSetImagePath(RankingConfig.LevelImageNone.Abbr)
  self._wtMinorIcon:Collapsed()
end

return RankIconAbbr
