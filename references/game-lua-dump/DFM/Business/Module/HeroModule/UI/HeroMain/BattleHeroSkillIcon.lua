-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon
-- Debug sources: @BattleHeroSkillIcon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattleHeroSkillIcon = {}

-- Original source @BattleHeroSkillIcon.lua, lines 11-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon][string:Ctor]
BattleHeroSkillIcon.Ctor = function(self)
  self._wtBtn = self:Wnd("Button_112", UIButton)
  self._wtBtn:Event("OnClicked", self._OnBtnClick, self)
  self:SetCppValue("bHandleHover", true)
  self:SetCppValue("bHandleHover", true)
  self:Event("OnHovered", self._OnMouseEnter, self)
  self:Event("OnUnhovered", self._OnMouseLeave, self)
  self._wtIcon = self:Wnd("Image_Talent", UIImage)
  self._wtSkillName = self:Wnd("DFTextBlock_49", UITextBlock)
  self._wtSkillBuffName = self:Wnd("DFTextBlock", UITextBlock)
end

-- Original source @BattleHeroSkillIcon.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon][string:SetExtraData]
BattleHeroSkillIcon.SetExtraData = function(self, skillId, fCallback)
  self._skillId = skillId
  self._fCallback = fCallback
  self._wtIcon:AsyncSetImagePath(SkillHelperTool.GetSkillIconById(skillId), true)
end

-- Original source @BattleHeroSkillIcon.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon][string:SetIconColor]
BattleHeroSkillIcon.SetIconColor = function(self, Color)
end

-- Original source @BattleHeroSkillIcon.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon][string:SetTextColor]
BattleHeroSkillIcon.SetTextColor = function(self, Color)
  self._wtSkillName:SetColorAndOpacity(Color)
end

-- Original source @BattleHeroSkillIcon.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon][string:SetSkillText]
BattleHeroSkillIcon.SetSkillText = function(self, InName, InBuffText)
  self._wtSkillName:SetText(InName)
  self._wtSkillBuffName:SetText(InBuffText)
end

-- Original source @BattleHeroSkillIcon.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon][string:_OnBtnClick]
BattleHeroSkillIcon.OnBtnClick = function(self)
  if self._fCallback then
    self._fCallback()
  end
end

-- Original source @BattleHeroSkillIcon.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon][string:_OnMouseLeave]
BattleHeroSkillIcon.OnMouseLeave = function(self, _, _)
  if DFHD_LUA == 1 and self._fCallback then
    self._fCallback()
  end
end

return BattleHeroSkillIcon
