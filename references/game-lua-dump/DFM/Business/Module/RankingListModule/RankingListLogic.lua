-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingListModule.RankingListLogic
-- Debug sources: @RankingListLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingListLogic = {}

-- Original source @RankingListLogic.lua, lines 7-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListLogic][string:RefreshMainPanelOpen]
RankingListLogic.RefreshMainPanelOpen = function(self)
  local Field = Module.RankingList.Field
  if Facade.UIManager:GetPreStackUIId() == UIName2ID.RankingListMainPanel then
    Field:SetSelectIndex(Field:GetLastSelectIndex())
    Field:SetLastViewIsRoleMain(true)
  else
    Field:SetSelectIndex(1)
    Field:SetLastViewIsRoleMain(false)
  end
end

return RankingListLogic
