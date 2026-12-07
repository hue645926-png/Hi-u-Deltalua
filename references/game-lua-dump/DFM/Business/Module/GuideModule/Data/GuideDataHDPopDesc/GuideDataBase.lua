-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc
-- Debug sources: @GuideDataBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataHDPopDesc = {}

-- Original source @GuideDataBase.lua, lines 329-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDesc][string:OnInputTypeChanged]
GuideDataHDPopDesc.OnInputTypeChanged = function(self, inputType)
  loginfo("GuideDataBase: OnInputTypeChanged, inputType:", inputType)
end

return GuideDataHDPopDesc
