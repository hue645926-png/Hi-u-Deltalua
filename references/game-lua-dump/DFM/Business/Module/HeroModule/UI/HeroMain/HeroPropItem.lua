-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem
-- Debug sources: @HeroPropItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroPropItem = {}

-- Original source @HeroPropItem.lua, lines 11-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:Ctor]
HeroPropItem.Ctor = function(self)
  self._wtItemIcon = self:Wnd("WBP_SlotCompIconImage", UIWidgetBase):Wnd("wtMainIcon", UIImage)
  self._wtSelectedBox = self:Wnd("DFImage_Selected", UIWidgetBase)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._slotType = self.BP_SlotTypeByMode == 1 and ESlotType.MP_ArmedForceProp1 or ESlotType.MP_ArmedForceProp2
  self:Wnd("Button_Props", UIButton):Event("Onclicked", self._OnClicked, self)
  self._wtSkillName = self:Wnd("DFTextBlock_49", UITextBlock)
  self._wtSkillBuffName = self:Wnd("DFTextBlock", UITextBlock)
  self:SetCppValue("bHandleHover", true)
  self:SetCppValue("bHandleHover", true)
  self:Event("OnHovered", self._OnMouseEnter, self)
  self:Event("OnUnhovered", self._OnMouseLeave, self)
end

-- Original source @HeroPropItem.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:SetItemIcon]
HeroPropItem.SetItemIcon = function(self, icon)
  self._wtItemIcon:AsyncSetImagePath(icon)
end

-- Original source @HeroPropItem.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:Init]
HeroPropItem.Init = function(self, heroId)
  self.heroId = heroId
end

-- Original source @HeroPropItem.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:SetSkillText]
HeroPropItem.SetSkillText = function(self, InName, InBuffText)
  self._wtSkillName:SetText(InName)
  self._wtSkillBuffName:SetText(InBuffText)
end

-- Original source @HeroPropItem.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:SetExtraData]
HeroPropItem.SetExtraData = function(self, skillId, fCallback)
  self._skillId = skillId
  self._fCallback = fCallback
end

-- Original source @HeroPropItem.lua, lines 58-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:_OnClicked]
HeroPropItem.OnClicked = function(self)
  Module.ArmedForce:ShowSelectionMPPanel(self._slotType)
  if self._fCallback then
    self._fCallback()
  end
  if DFHD_LUA ~= 1 then
    self._wtSelectedBox:PlayWidgetAnim(self._wtSelectedBox.selected)
  end
end

-- Original source @HeroPropItem.lua, lines 68-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:_OnMouseEnter]
HeroPropItem.OnMouseEnter = function(self, _, _)
  if DFHD_LUA == 1 then
    self:_OnClicked()
    self._wtSelectedBox:PlayWidgetAnim(self._wtSelectedBox.selected)
  end
end

-- Original source @HeroPropItem.lua, lines 75-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem][string:_OnMouseLeave]
HeroPropItem.OnMouseLeave = function(self, _, _)
  if DFHD_LUA == 1 then
    self:_OnClicked()
  end
end

return HeroPropItem
