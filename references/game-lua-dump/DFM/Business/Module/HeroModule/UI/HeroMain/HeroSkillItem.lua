-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroMain.HeroSkillItem
-- Debug sources: @HeroSkillItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroSkillItem = {}

-- Original source @HeroSkillItem.lua, lines 11-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSkillItem][string:Ctor]
HeroSkillItem.Ctor = function(self)
  self._wtSkillIcon = self:Wnd("DFMImage_88", UIImage)
  self._wtSkillBuffName = self:Wnd("DFTextBlock_5", UITextBlock)
  self._wtSkillName = self:Wnd("DFTextBlock_113", UITextBlock)
  self._wtSkillDesc = self:Wnd("DFTextBlock_6", UITextBlock)
  self._wtSkillLongDetail = self:Wnd("DFTextBlock_3", UITextBlock)
  self._wtSkillShortDetail = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtSkillBorder1 = self:Wnd("DFBorder_1", UIWidgetBase)
  self._wtSkillBorder2 = self:Wnd("DFBorder_2", UIWidgetBase)
  self._wtSkillVerticalBox = self:Wnd("DFVerticalBox_1", UIWidgetBase)
  if IsHD() then
    self._wtKeyIconBox = self:Wnd("KeyIconBox", UIWidgetBase)
  end
end

-- Original source @HeroSkillItem.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSkillItem][string:OnHide]
HeroSkillItem.OnHide = function(self)
end

-- Original source @HeroSkillItem.lua, lines 49-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSkillItem][string:SetSkillColor]
HeroSkillItem.SetSkillColor = function(self, color)
  if color then
    self._wtSkillName:SetColorAndOpacity(FSlateColor(color))
  else
    self._wtSkillVerticalBox:SetVisibility(ESlateVisibility.Collapsed)
    logerror("HeroSkillItem:SetSkillColor, color is nil!!!")
  end
end

-- Original source @HeroSkillItem.lua, lines 60-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSkillItem][string:SetLongPressIcon]
HeroSkillItem.SetLongPressIcon = function(self, color, skillId)
  if color then
    loginfo("HeroSkillItem:SetLongPress, Color : ", color)
    self._wtSkillBorder1:SetBrushColor(color)
    self._wtSkillBorder2:SetBrushColor(color)
    self._wtSkillLongDetail:SetText(SkillHelperTool.GetSkillLongPressDetailById(skillId))
    self._wtSkillShortDetail:SetText(SkillHelperTool.GetSkillShortPressDetailById(skillId))
    self._wtSkillVerticalBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtSkillVerticalBox:SetVisibility(ESlateVisibility.Collapsed)
    logerror("HeroSkillItem:SetLongPress, color is nil!!!")
  end
end

-- Original source @HeroSkillItem.lua, lines 75-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSkillItem][string:SetSkillInfo]
HeroSkillItem.SetSkillInfo = function(self, skillId, isUltimate, isPassive, actionName, armedForceId)
  loginfo("HeroSkillItem:SetSkillInfo", "skillId", skillId, "isUltimate", isUltimate, "armedForceId", armedForceId)
  self.Hero = armedForceId
  self._wtSkillIcon:AsyncSetImagePath(SkillHelperTool.GetSkillIconById(skillId))
  self._wtSkillDesc:SetText(SkillHelperTool.GetSkillDescById(skillId))
  self._wtSkillName:SetText(SkillHelperTool.GetSkillNameById(skillId))
  self._wtSkillBuffName:SetText(SkillHelperTool.GetSkillBuffNameById(skillId))
  if isUltimate then
    local color = HeroConfig.ExpertIconColorMapping[armedForceId]
    self:SetSkillColor(color)
  end
  if SkillHelperTool.GetSkillCanLongPress(skillId) then
    local color = HeroConfig.ExpertIconColorMapping[armedForceId]
    self:SetLongPressIcon(color, skillId)
  end
  if IsHD() then
    if isPassive then
      self._wtKeyIconBox:Collapsed()
    end
    if actionName then
      self._wtKeyIconBox:InitByActionOrAxisName(actionName, 0.0, true, -1, false)
    end
  end
end

return HeroSkillItem
