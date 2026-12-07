-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAddBtnHD
-- Debug sources: @TopBarAddBtnHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarAddBtnHD = {}

-- Original source @TopBarAddBtnHD.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAddBtnHD][string:Ctor]
TopBarAddBtnHD.Ctor = function(self)
  self._wtBtn = self:Wnd("AddButton", UIButton)
  self._wtBtn:Event("OnClicked", self._OnClicked, self)
end

-- Original source @TopBarAddBtnHD.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAddBtnHD][string:OnOpen]
TopBarAddBtnHD.OnOpen = function(self)
end

return TopBarAddBtnHD
