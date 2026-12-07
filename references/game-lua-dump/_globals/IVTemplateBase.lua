-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @IVTemplateBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVTemplateBase = {}

-- Original source @IVTemplateBase.lua, lines 486-489.
-- First live path: PRIMARY.debug.registry[number:7][number:7816][string:OnClicked]
IVTemplateBase.OnClicked = function()
  LogUtil.LogWarning("[finnywxu] CLICKED ", self.__cppinst)
  cb()
end

return IVTemplateBase
