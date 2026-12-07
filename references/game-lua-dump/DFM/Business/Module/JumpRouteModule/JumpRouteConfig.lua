-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpRouteModule.JumpRouteConfig
-- Debug sources: @JumpRouteConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpRouteConfig = {}

-- Original source @JumpRouteConfig.lua, lines 41-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2GetRewardDisplayTypeFunc][string:Hero]
JumpRouteConfig.ModuleName2GetRewardDisplayTypeFunc_Hero = function(rewardId)
  local accessoryRow = HeroHelperTool.GetAccessoryDataRow(rewardId)
  if not accessoryRow then
    logerror("[jobsjunlin][JumpRouteConfig] GetRewardDisplayType Hero accessoryRow is nil. rewardId:" .. tostring(rewardId))
  else
    if accessoryRow.DisplayType == nil then
      logerror("[jobsjunlin][JumpRouteConfig] GetRewardDisplayType Hero DisplayType is nil. rewardId:" .. tostring(rewardId))
      return JumpRouteConfig.RewardDisplayType.OnlyDisplay
    end
    return accessoryRow.DisplayType
  end
  return JumpRouteConfig.RewardDisplayType.OnlyDisplay
end

-- Original source @JumpRouteConfig.lua, lines 58-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2GetRewardDisplayTypeFunc].<metatable>[string:__index]
JumpRouteConfig.ModuleName2GetRewardDisplayTypeFunc_index = function(table, key)
  return function()
    logwarning("[jobsjunlin][JumpRouteConfig] no implement GetRewardDisplayType.  key:" .. tostring(key))
    return JumpRouteConfig.RewardDisplayType.OnlyDisplay
  end
end

-- Original source @JumpRouteConfig.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsRewardDisplayByModuleFunc][string:Collection]
JumpRouteConfig.ModuleName2IsRewardDisplayByModuleFunc_Collection = function(rewardId)
  return true
end

-- Original source @JumpRouteConfig.lua, lines 85-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsRewardDisplayByModuleFunc].<metatable>[string:__index]
JumpRouteConfig.ModuleName2IsRewardDisplayByModuleFunc_index = function(table, key)
  return function()
    logwarning("[jobsjunlin][JumpRouteConfig] no implement IsOwnedReward.  key:" .. tostring(key))
    return true
  end
end

-- Original source @JumpRouteConfig.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsOwnedRewardFunc][string:Hero]
JumpRouteConfig.ModuleName2IsOwnedRewardFunc_Hero = function(rewardId)
  return Server.HeroServer:GetHeroRelevantUnlockState(rewardId)
end

-- Original source @JumpRouteConfig.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsOwnedRewardFunc].<metatable>[string:__index]
JumpRouteConfig.ModuleName2IsOwnedRewardFunc_index = function(table, key)
  return function()
    logwarning("[jobsjunlin][JumpRouteConfig] no implement IsOwnedReward.  key:" .. tostring(key))
    return false
  end
end

-- Original source @JumpRouteConfig.lua, lines 126-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsValidJumpFunc][string:Hero]
JumpRouteConfig.ModuleName2IsValidJumpFunc_Hero = function(rewardId, jumpId)
  local cfg = Server.JumpServer:GetJumpConfigById(jumpId)
  if cfg then
    local secondEnum = cfg and cfg.JumpSecendEnum or -1
    local thridEnum = cfg and cfg.JumpThridEnum or -1
    if Server.SDKInfoServer:GetShouldBlockBrazilLootBox() and secondEnum == Module.Jump.Config.EJumpSecondEnum.Store and (thridEnum == EStoreTab.StaffLottery or thridEnum == EStoreTab.MandelLottery) then
      return false, JumpRouteConfig.InvalidReason.BlockBySDK
    end
  end
  if Module.Jump:CheckCanJumpByID(jumpId) == false then
    return false, JumpRouteConfig.InvalidReason.InvalidJump
  end
  return true, nil
end

-- Original source @JumpRouteConfig.lua, lines 146-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsValidJumpFunc][string:Collection]
JumpRouteConfig.ModuleName2IsValidJumpFunc_Collection = function(rewardId, jumpId)
  if Module.Jump:CheckCanJumpByID(jumpId) == false then
    return false, JumpRouteConfig.InvalidReason.InvalidJump
  end
  return true, nil
end

-- Original source @JumpRouteConfig.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsValidJumpFunc].<metatable>[string:__index]
JumpRouteConfig.ModuleName2IsValidJumpFunc_index = function(table, key)
  return function()
    logwarning("[jobsjunlin][JumpRouteConfig] no implement IsValidJump.  key:" .. tostring(key))
    return false
  end
end

return JumpRouteConfig
