-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingModule.UI.RankIconNormal
-- Debug sources: @RankIconNormal.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankIconNormal = {}

-- Original source @RankIconNormal.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:Ctor]
RankIconNormal.Ctor = function(self)
  self._wtMajorIcon = self:Wnd("DFImage_BigFlatIcon", UIImage)
  self._wtMinorIcon = self:Wnd("DFImage_BigFlatNum", UIImage)
end

-- Original source @RankIconNormal.lua, lines 16-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetRankingIconByScore]
RankIconNormal.SetRankingIconByScore = function(self, score, bHideMinorIcon)
  local rankIconTable = Module.Ranking:GetRankIconByScore(score)
  if rankIconTable then
    self:SetMode(0)
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorNormal)
    self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorNormal)
    local minorData = Module.Ranking:GetMinorDataByScore(score)
    if bHideMinorIcon or minorData and minorData.MajorRankEnlisted == Module.Ranking:GetDefinedMaxMajorLevel() then
      self._wtMinorIcon:Collapsed()
    end
  end
end

-- Original source @RankIconNormal.lua, lines 32-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetTournamentIconByScore]
RankIconNormal.SetTournamentIconByScore = function(self, score, serial, bHideMinorIcon)
  local rankIconTable = Module.Tournament:GetRankIconByScore(score, serial)
  if rankIconTable then
    self:SetMode(1)
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorNormal)
    self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorNormal)
    local rankData = Module.Tournament:GetRankDataByScore(score, serial)
    if bHideMinorIcon or rankData and rankData.TierTypeID == Module.Tournament:GetDefinedMaxMajorLevel(serial) then
      self._wtMinorIcon:Collapsed()
    end
  end
end

-- Original source @RankIconNormal.lua, lines 47-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetCommanderIconByScore]
RankIconNormal.SetCommanderIconByScore = function(self, score, serial, bHideMinorIcon)
  local rankIconTable = Module.Tournament:GetCommanderRankIconByScore(score, serial)
  if rankIconTable then
    self:SetMode(2)
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorNormal)
    self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorNormal)
    local rankData = Module.Tournament:GetCommanderRankDataByScore(score, serial)
    if bHideMinorIcon or rankData and rankData.TierTypeID == Module.Tournament:GetCommanderDefinedMaxMajorLevel(serial) then
      self._wtMinorIcon:Collapsed()
    end
  end
end

-- Original source @RankIconNormal.lua, lines 62-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetPeakIconByScore]
RankIconNormal.SetPeakIconByScore = function(self, score, bHideMinorIcon)
  local rankIconTable = Module.Ranking:GetPeakRankIconByScore(score)
  if rankIconTable then
    self:SetMode(3)
    self._wtMajorIcon:SelfHitTestInvisible()
    self._wtMinorIcon:SelfHitTestInvisible()
    self._wtMajorIcon:AsyncSetImagePath(rankIconTable.majorNormal)
    local minorData = Module.Ranking:GetPeakMinorDataByScore(score)
    if not (not bHideMinorIcon and rankIconTable.minorNormal) or minorData and minorData.MajorRankID == Module.Ranking:GetPeakDefinedMaxMajorLevel() then
      self._wtMinorIcon:Collapsed()
    else
      self._wtMinorIcon:AsyncSetImagePath(rankIconTable.minorNormal)
    end
  end
end

-- Original source @RankIconNormal.lua, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetRankIconNone]
RankIconNormal.SetRankIconNone = function(self)
  self._wtMajorIcon:AsyncSetImagePath(RankingConfig.LevelImageNone.Normal)
  self._wtMinorIcon:Collapsed()
end

-- Original source @RankIconNormal.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetTournamentIconNone]
RankIconNormal.SetTournamentIconNone = function(self)
  self._wtMajorIcon:AsyncSetImagePath(RankingConfig.LevelImageNone.MPNormal)
  self._wtMinorIcon:Collapsed()
end

-- Original source @RankIconNormal.lua, lines 88-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetCommanderIconNone]
RankIconNormal.SetCommanderIconNone = function(self)
  self._wtMajorIcon:AsyncSetImagePath(RankingConfig.LevelImageNone.CommanderNormal)
  self._wtMinorIcon:Collapsed()
end

-- Original source @RankIconNormal.lua, lines 93-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.UI.RankIconNormal][string:SetPeakIconNone]
RankIconNormal.SetPeakIconNone = function(self)
  self._wtMajorIcon:AsyncSetImagePath(RankingConfig.PeakLevelImageNone.Normal)
  self._wtMinorIcon:Collapsed()
end

return RankIconNormal
