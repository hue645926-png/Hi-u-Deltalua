-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAttributeItem
-- Debug sources: @SOLHealthSelectItemBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthAttributeItem = {}

-- Original source @SOLHealthSelectItemBase.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAttributeItem][string:OnClickButton]
SOLHealthAttributeItem.OnClickButton = function(self)
  self._bCheck = not self._bCheck
  self:SetCheck(self._bCheck)
  if self.OnClickFun then
    self.OnClickFun(self._bCheck)
  end
end

return SOLHealthAttributeItem
