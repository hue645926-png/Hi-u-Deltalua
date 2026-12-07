-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic
-- Debug sources: @RangeSaveLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeSaveLoadLogic = {}

-- Original source @RangeSaveLoadLogic.lua, lines 9-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:LoadWeaponAmmo].<upvalue:fBuildKey>
RangeSaveLoadLogic.LoadWeaponAmmo = function(key)
  local bSOL = Server.IrisSafeHouseServer.bRangeSOLMode
  return string.format("Range_%s_%s", bSOL and "SOL" or "MP", key)
end

-- Original source @RangeSaveLoadLogic.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:SaveWeaponAmmo]
RangeSaveLoadLogic.SaveWeaponAmmo = function(weaponId, ammoId)
  local finalKey = fBuildKey(tostring(weaponId))
  Facade.ConfigManager:SetUserInt(finalKey, ammoId)
end

-- Original source @RangeSaveLoadLogic.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:SaveRangeTargetDistance]
RangeSaveLoadLogic.SaveRangeTargetDistance = function(index, distance)
  local finalKey = fBuildKey(string.format("RT%dDISTANCE", index))
  Facade.ConfigManager:SetUserInt(finalKey, distance)
end

-- Original source @RangeSaveLoadLogic.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:SaveRangeTargetHelmet]
RangeSaveLoadLogic.SaveRangeTargetHelmet = function(index, helmetId)
  local finalKey = fBuildKey(string.format("RT%dHELMET", index))
  Facade.ConfigManager:SetUserInt(finalKey, helmetId)
end

-- Original source @RangeSaveLoadLogic.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:SaveRangeTargetArmor]
RangeSaveLoadLogic.SaveRangeTargetArmor = function(index, armorId)
  local finalKey = fBuildKey(string.format("RT%dARMOR", index))
  Facade.ConfigManager:SetUserInt(finalKey, armorId)
end

-- Original source @RangeSaveLoadLogic.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:SaveRangeTargetHP]
RangeSaveLoadLogic.SaveRangeTargetHP = function(index, hp)
  local finalKey = fBuildKey(string.format("RT%dHP", index))
  Facade.ConfigManager:SetUserInt(finalKey, hp)
end

-- Original source @RangeSaveLoadLogic.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:SaveShowDMGHint]
RangeSaveLoadLogic.SaveShowDMGHint = function(bShow)
  local finalKey = fBuildKey("DMGHint")
  Facade.ConfigManager:SetUserBoolean(finalKey, bShow)
end

-- Original source @RangeSaveLoadLogic.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:LoadWeaponAmmo]
RangeSaveLoadLogic.LoadWeaponAmmo__L54_58 = function(weaponId, defaultAmmoId)
  local finalKey = fBuildKey(tostring(weaponId))
  local ammoId = Facade.ConfigManager:GetUserInt(finalKey, defaultAmmoId)
  return ammoId
end

-- Original source @RangeSaveLoadLogic.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:LoadRangeTargetDistance]
RangeSaveLoadLogic.LoadRangeTargetDistance = function(index, distance)
  local finalKey = fBuildKey(string.format("RT%dDISTANCE", index))
  return Facade.ConfigManager:GetUserInt(finalKey, distance)
end

-- Original source @RangeSaveLoadLogic.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:LoadRangeTargetHelmet]
RangeSaveLoadLogic.LoadRangeTargetHelmet = function(index, defaultHelmetId)
  local finalKey = fBuildKey(string.format("RT%dHELMET", index))
  return Facade.ConfigManager:GetUserInt(finalKey, defaultHelmetId)
end

-- Original source @RangeSaveLoadLogic.lua, lines 70-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:LoadRangeTargetArmor]
RangeSaveLoadLogic.LoadRangeTargetArmor = function(index, defaultArmorId)
  local finalKey = fBuildKey(string.format("RT%dARMOR", index))
  return Facade.ConfigManager:GetUserInt(finalKey, defaultArmorId)
end

-- Original source @RangeSaveLoadLogic.lua, lines 75-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:LoadRangeTargetHP]
RangeSaveLoadLogic.LoadRangeTargetHP = function(index, defaultHP)
  local finalKey = fBuildKey(string.format("RT%dHP", index))
  return Facade.ConfigManager:GetUserInt(finalKey, defaultHP)
end

-- Original source @RangeSaveLoadLogic.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeSaveLoadLogic][string:LoadShowDMGHint]
RangeSaveLoadLogic.LoadShowDMGHint = function(bDefaultShow)
  local finalKey = fBuildKey("DMGHint")
  return Facade.ConfigManager:GetUserBoolean(finalKey, bDefaultShow)
end

return RangeSaveLoadLogic
