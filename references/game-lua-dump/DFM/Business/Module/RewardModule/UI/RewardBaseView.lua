-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.RewardBaseView
-- Debug sources: @RewardBaseView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardBaseView = {}

-- Original source @RewardBaseView.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardBaseView][string:HandleTransition]
RewardBaseView.HandleTransition = function(self, bLeaving)
  if bLeaving then
    if Module.Reward:GetPendingPopUINum() > 0 then
      Facade.UIManager:CommitTransition(true)
    end
  else
    Facade.UIManager:CommitTransition(false)
  end
end

return RewardBaseView
