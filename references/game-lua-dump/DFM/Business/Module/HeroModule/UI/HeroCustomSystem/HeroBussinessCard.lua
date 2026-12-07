-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard
-- Debug sources: @HeroBussinessCard.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroBussinessCard = {}

-- Original source @HeroBussinessCard.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:Ctor]
HeroBussinessCard.Ctor = function(self)
end

-- Original source @HeroBussinessCard.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:InitCardData]
HeroBussinessCard.InitCardData = function(self, heroIdStr, customName)
  self.heroIdStr = heroIdStr
  self:SetSelfCardImgPath(self.heroIdStr)
  self:SetSelfPlayerName(customName)
  self:SetCardByHeroId(heroIdStr)
  self:SetSelfBadgeImgPath(heroIdStr)
end

-- Original source @HeroBussinessCard.lua, lines 25-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:OnBadgePanelInitCardData]
HeroBussinessCard.OnBadgePanelInitCardData = function(self, heroIdStr)
  self.heroIdStr = heroIdStr
  self:SetSelfPlayerName()
  self:InitBadgeInBadgeUI(self.heroIdStr)
  self:SetCardByHeroId(heroIdStr)
end

-- Original source @HeroBussinessCard.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:OnOpen]
HeroBussinessCard.OnOpen = function(self)
  loginfo("HeroBussinessCard:OnOpen")
  if IsHD() then
    self:PlayWidgetAnim(self.WBP_Common_CardS2_in)
  else
    self:PlayWidgetAnim(self.WBP_Common_CardS2_in_1)
  end
end

-- Original source @HeroBussinessCard.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:SetCardByCardId]
HeroBussinessCard.SetCardByCardId = function(self, cardId)
  self:SetCardImgPathByCardId(cardId)
  self:SetCardVideoByCardId(cardId)
end

-- Original source @HeroBussinessCard.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:SetCardByHeroId]
HeroBussinessCard.SetCardByHeroId = function(self, heroId)
  self:SetSelfCardImgPath(heroId)
  self:SetSelfCardVideo(heroId)
end

-- Original source @HeroBussinessCard.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:OnClose]
HeroBussinessCard.OnClose = function(self)
  self:CloseCardVideo()
end

-- Original source @HeroBussinessCard.lua, lines 59-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:OnShow]
HeroBussinessCard.OnShow = function(self)
  self:_InitVideoComp()
  self:ResumeCardVideo()
end

-- Original source @HeroBussinessCard.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroBussinessCard][string:OnHide]
HeroBussinessCard.OnHide = function(self)
  self:StopCardVideo()
end

return HeroBussinessCard
