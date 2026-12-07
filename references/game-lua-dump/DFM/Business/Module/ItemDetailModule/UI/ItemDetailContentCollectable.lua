-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollectable
-- Debug sources: @ItemDetailContentCollectable.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentCollectable = {}

-- Original source @ItemDetailContentCollectable.lua, lines 14-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollectable][string:Ctor]
ItemDetailContentCollectable.Ctor = function(self)
  self._itemInfo = nil
  self._wDesc = self:Wnd("wDesc", UITextBlock)
end

-- Original source @ItemDetailContentCollectable.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollectable][string:SetItem]
ItemDetailContentCollectable.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetCollectableDetail()
end

-- Original source @ItemDetailContentCollectable.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollectable][string:_SetCollectableDetail]
ItemDetailContentCollectable.SetCollectableDetail = function(self)
  if self._itemInfo then
    self:_SetCollectableDetailForArchive()
  end
end

-- Original source @ItemDetailContentCollectable.lua, lines 31-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollectable][string:_SetCollectableDetailForArchive]
ItemDetailContentCollectable.SetCollectableDetailForArchive = function(self)
  local itemFeature = self._itemInfo:GetFeature(EFeatureType.Default)
  local archiveInfo = self._itemInfo:GetArchiveInfo()
  if itemFeature and itemFeature:IsPlayerArchiveItem() then
    local MajorRankID = 0
    local RankName = ""
    if archiveInfo.CustomID ~= 0 then
      MajorRankID = ItemConfigTool.GetCustomizedDogTagMajorRankID(archiveInfo.CustomID)
      for _, RankConfig in pairs(Module.Ranking.Config.RankingMajorRanksTable) do
        if RankConfig.MajorRankID == MajorRankID then
          RankName = RankConfig.MajorRankName
          break
        end
      end
    else
      for _, RankConfig in pairs(Module.Ranking.Config.RankingMajorRanksTable) do
        if RankConfig.ArchiveItemID == tostring(self._itemInfo.id) then
          RankName = RankConfig.MajorRankName
          MajorRankID = tonumber(RankConfig.MajorRankID)
          break
        end
      end
      if MajorRankID == 0 then
        MajorRankID = archiveInfo.MajorRankID
        for _, RankConfig in pairs(Module.Ranking.Config.RankingMajorRanksTable) do
          if RankConfig.MajorRankID == MajorRankID then
            RankName = RankConfig.MajorRankName
            break
          end
        end
      end
    end
    self._wDesc:SetText(string.format(Module.Archive.Config.Loc.Introduction, archiveInfo.CharacterName, archiveInfo.CharacterAvatarLevel, RankName))
    self._wDesc:SelfHitTestInvisible()
  else
    self._wDesc:Collapsed()
  end
end

return ItemDetailContentCollectable
