-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.CommonTipsConfig
-- Debug sources: @CommonTipsConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsConfig = {}

-- Original source @CommonTipsConfig.lua, lines 551-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsConfig][string:GetErrorTable]
CommonTipsConfig.GetErrorTable = function()
  if not CommonTipsConfig.CommonErrorTable then
    CommonTipsConfig.CommonErrorTable = Facade.TableManager:GetTable("ErrcodeMsg")
  end
  return CommonTipsConfig.CommonErrorTable
end

return CommonTipsConfig
