-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardTeamComponent
-- Debug sources: @HeroCardTeamComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroCardTeamComponent = {}

-- Original source @HeroCardTeamComponent.lua, lines 14-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardTeamComponent][string:Ctor]
HeroCardTeamComponent.Ctor = function(self)
  loginfo("HeroCardTeamComponent:Ctor()")
  self._wtHeroIcon = self:Wnd("DFImage_HeroIcon", UIImage)
  self._heroId = nil
  self._teamId = nil
  self._bgStage = nil
end

-- Original source @HeroCardTeamComponent.lua, lines 34-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardTeamComponent][string:SetInfo]
HeroCardTeamComponent.SetInfo = function(self, heroId, teamId, bgStage)
  loginfo("HeroCardTeamComponent:SetInfo", heroId, teamId, bgStage)
  self._heroId = heroId
  self._teamId = teamId
  self._bgStage = bgStage
  if self.SetTeam and type(self.SetTeam) == "function" then
    self:SetTeam(self._teamId, self._bgStage)
  end
  if self._heroId == nil then
    self._wtHeroIcon:Hidden()
  else
    local avatarIcon = HeroHelperTool.GetHeroAvatarTeamIcon(tostring(self._heroId))
    if avatarIcon and avatarIcon ~= "" then
      self._wtHeroIcon:SelfHitTestInvisible()
      self._wtHeroIcon:AsyncSetImagePath(avatarIcon, true)
    else
      logerror("HeroCardTeamComponent:SetInfo, avatarIcon is nil, heroId: ", self._heroId)
      self._wtHeroIcon:Hidden()
    end
  end
end

return HeroCardTeamComponent
