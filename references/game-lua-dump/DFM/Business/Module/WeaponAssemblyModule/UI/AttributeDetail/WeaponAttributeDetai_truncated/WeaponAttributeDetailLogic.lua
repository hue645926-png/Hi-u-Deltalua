-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.UI.AttributeDetail.WeaponAttributeDetai<truncated>
-- Debug sources: @WeaponAttributeDetailLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAttributeDetai_truncated = {}

-- Original source @WeaponAttributeDetailLogic.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.UI.AttributeDetail.WeaponAttributeDetai<truncated>][string:GetValueStrById]
WeaponAttributeDetai_truncated.GetValueStrById = function(value, attributeId)
  return WeaponHelperTool.GetWeaponDetailValueStrById(value, attributeId)
end

-- Original source @WeaponAttributeDetailLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.UI.AttributeDetail.WeaponAttributeDetai<truncated>][string:GetValueStr]
WeaponAttributeDetai_truncated.GetValueStr = function(value, attributeDetailRow)
  return WeaponHelperTool.GetWeaponDetailValueStr(value, attributeDetailRow)
end

-- Original source @WeaponAttributeDetailLogic.lua, lines 24-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.UI.AttributeDetail.WeaponAttributeDetai<truncated>][string:IsValueLimited]
WeaponAttributeDetai_truncated.IsValueLimited = function(recId, value, attributeDetailRow)
  if not attributeDetailRow then
    return false
  end
  local bHasLimit, LimitValue = UWeaponAttributeLimitManager.BPGetInstance():GetAttriValueByName(recId, attributeDetailRow.AttrDetailId, 0)
  if bHasLimit and LimitValue == value then
    return true
  end
  return false
end

return WeaponAttributeDetai_truncated
