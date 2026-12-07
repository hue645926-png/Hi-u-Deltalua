-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_SubPackLogic
-- Debug sources: @UIManager_SubPackLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_SubPackLogic = {}

-- Original source @UIManager_SubPackLogic.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_SubPackLogic][string:Ctor]
UIManager_SubPackLogic.Ctor = function(self)
  self._mapWeakOwnerUI2Pack = setmetatable({}, weakmeta_key)
end

return UIManager_SubPackLogic
