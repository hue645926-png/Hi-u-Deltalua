-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAttributeItem
-- Debug sources: @SOLHealthAttributeItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthAttributeItem = {}

-- Original source @SOLHealthAttributeItem.lua, lines 10-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAttributeItem][string:Ctor]
SOLHealthAttributeItem.Ctor = function(self, cppIns, OnClickFun)
  self.wtCurrentValueTxt = cppIns.wtCurValue
  self.wtMaxValueTxt = cppIns.wtMaxValue
  self._cppIns = cppIns
  self._wtRoot = cppIns.wtRoot
  self._bCheck = false
end

-- Original source @SOLHealthAttributeItem.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAttributeItem][string:BindCharacter]
SOLHealthAttributeItem.BindCharacter = function(self, character)
  self._cppIns:BindCharacter(character)
end

-- Original source @SOLHealthAttributeItem.lua, lines 28-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAttributeItem][string:SetValue]
SOLHealthAttributeItem.SetValue = function(self, currentValue, maxValue)
  if self.wtCurrentValueTxt then
    self.wtCurrentValueTxt:SetText(math.ceil(currentValue))
  end
  if self.wtMaxValueTxt then
    self.wtMaxValueTxt:SetText(math.ceil(maxValue))
  end
end

return SOLHealthAttributeItem
