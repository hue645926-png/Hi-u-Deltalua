-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ArmedForceModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceModule = {}

-- Original source @ArmedForceModule.lua, lines 616-626.
-- First live path: PRIMARY.debug.registry[number:20271]
ArmedForceModule.ArmedForceModule = function()
  local armedForceGoodsIdList = Module.ArmedForce.Field:GetArmedForceGoodsIdList()
  local length = #armedForceGoodsIdList
  local curLength = Module.ArmedForce.Field:GetArmedForceGoodsCount()
  if length == curLength then
    logwarning("ArmedForceModule 生成goods 全部完成", length, curLength)
  else
    logerror("ArmedForceModule 生成goods 3秒内还未生成完所有", length, curLength)
  end
  self:RemoveSelfTick()
end

return ArmedForceModule
