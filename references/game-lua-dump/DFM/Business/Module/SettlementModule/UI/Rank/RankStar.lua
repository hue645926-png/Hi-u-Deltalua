-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.Rank.RankStar
-- Debug sources: @RankStar.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankStar = {}

-- Original source @RankStar.lua, lines 9-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Rank.RankStar][string:Ctor]
RankStar.Ctor = function(self)
  self._wtRankStarList = {}
  for key = 1, 5 do
    table.insert(self._wtRankStarList, self:Wnd("wtRankStar_" .. key, UIWidgetBase))
  end
  self._wtRankStarCountTB = self:Wnd("wtRankStarCountTB", UITextBlock)
end

-- Original source @RankStar.lua, lines 19-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Rank.RankStar][string:SetRankStarNum]
RankStar.SetRankStarNum = function(self, num, bFromSettlement)
  self._reSetStarNum = true
  if self._num ~= num then
    self._num = math.min(num, 5)
    self:SetCppValue("IsMoreThanFiveStar", self._num == -1)
    if bFromSettlement then
      self:SetType(1, 0)
    else
      self:SetType(2, 3)
    end
    if self._num ~= -1 then
      for key = self._num + 1, 5 do
        self._wtRankStarList[key]:Collapsed()
      end
    end
  end
end

-- Original source @RankStar.lua, lines 41-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Rank.RankStar][string:SetRankStarState]
RankStar.SetRankStarState = function(self, activeNum)
  if self._num == -1 then
    self._wtRankStarCountTB:SetText(string.format(Module.Settlement.Config.Loc.CurRankStarNum, activeNum))
  elseif self._reSetStarNum then
    self._reSetStarNum = nil
    for key = 1, self._num do
      self._wtRankStarList[key]:SetVisibleType(activeNum < key and 0 or 1)
    end
  else
    for key = 1, self._num do
      self._wtRankStarList[key]:StopAnimation(self._wtRankStarList[key].WBP_SettlementSectionStar_down)
      self._wtRankStarList[key]:StopAnimation(self._wtRankStarList[key].WBP_SettlementSectionStar_up)
      if activeNum < key then
        if self._wtRankStarList[key].StarVisibleType ~= 0 then
          self._wtRankStarList[key]:SetVisibleType(0)
          self._wtRankStarList[key]:PlayAnimation(self._wtRankStarList[key].WBP_SettlementSectionStar_down, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
        end
      elseif self._wtRankStarList[key].StarVisibleType ~= 1 then
        self._wtRankStarList[key]:SetVisibleType(1)
        self._wtRankStarList[key]:PlayAnimation(self._wtRankStarList[key].WBP_SettlementSectionStar_up, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
      end
    end
  end
end

return RankStar
