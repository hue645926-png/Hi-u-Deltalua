-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthArmorItem
-- Debug sources: @SOLHealthArmorItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthArmorItem = {}

-- Original source @SOLHealthArmorItem.lua, lines 10-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthArmorItem][string:Ctor]
SOLHealthArmorItem.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  self.wtCurrentValue_Helmet = cppIns.wtCurrentValue_Helmet
  self.wtMaxValue_Helmet = cppIns.wtMaxValue_Helmet
  self.wtCurrentValue_Body = cppIns.wtCurrentValue_Body
  self.wtMaxValue_Body = cppIns.wtMaxValue_Body
  self._helmetArmorItem = cppIns.WBP_CharacterArmorStatus_Helmet
  self._bodyArmorItem = cppIns.WBP_CharacterArmorStatus_Armor
end

-- Original source @SOLHealthArmorItem.lua, lines 23-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthArmorItem][string:BindCharacter]
SOLHealthArmorItem.BindCharacter = function(self, character)
  local ArmorStatusDataView = FArmorStatusDataView()
  ArmorStatusDataView.Character = character
  ArmorStatusDataView.bBodyArmor = true
  ArmorStatusDataView.bHelmet = false
  self._bodyArmorItem:BindCharacter(ArmorStatusDataView)
  local HelmetStatusDataView = FArmorStatusDataView()
  HelmetStatusDataView.Character = character
  HelmetStatusDataView.bBodyArmor = false
  HelmetStatusDataView.bHelmet = true
  self._helmetArmorItem:BindCharacter(HelmetStatusDataView)
  local BreastPlate = Module.SOLHealthSystem.Field.cahceBreastPlate
  local HelmetInfo = Module.SOLHealthSystem.Field.cahceHelmetInfo
  local bHideArmor = true
  local bHideHelmet = true
  if BreastPlate.ItemId > 0 then
    bHideArmor = false
  end
  if HelmetInfo.ItemId > 0 then
    bHideHelmet = false
  end
  self._cppIns:BPSetStyle(bHideHelmet, bHideArmor)
end

-- Original source @SOLHealthArmorItem.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthArmorItem][string:SetHelmetValueTxt]
SOLHealthArmorItem.SetHelmetValueTxt = function(self, current, maxValue)
  self.wtCurrentValue_Helmet:SetText(math.ceil(current))
  self.wtMaxValue_Helmet:SetText("/" .. tostring(math.ceil(maxValue)))
end

-- Original source @SOLHealthArmorItem.lua, lines 55-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthArmorItem][string:SetBodyArmorValueTxt]
SOLHealthArmorItem.SetBodyArmorValueTxt = function(self, current, maxValue)
  self.wtCurrentValue_Body:SetText(math.ceil(current))
  self.wtMaxValue_Body:SetText("/" .. tostring(math.ceil(maxValue)))
end

return SOLHealthArmorItem
