-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthSelectItemBase
-- Debug sources: @SOLHealthSelectItemBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthSelectItemBase = {}

-- Original source @SOLHealthSelectItemBase.lua, lines 9-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthSelectItemBase][string:Ctor]
SOLHealthSelectItemBase.Ctor = function(self, cppIns, OnClickFun)
  self._wtRoot = cppIns.wtRoot
  self._wtButton = cppIns.wtButton
  self._wtButton.OnClicked:Add(CreateCPlusCallBack(self.OnClickButton, self))
  self._bCheck = false
  self.OnClickFun = OnClickFun
end

return SOLHealthSelectItemBase
