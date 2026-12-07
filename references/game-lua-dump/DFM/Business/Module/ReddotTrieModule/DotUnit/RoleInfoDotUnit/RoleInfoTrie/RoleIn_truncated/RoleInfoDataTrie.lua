-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.RoleInfoTrie.RoleIn<truncated>
-- Debug sources: @RoleInfoDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoleIn_truncated = {}

-- Original source @RoleInfoDataTrie.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.RoleInfoTrie.RoleIn<truncated>][string:InitTrie]
RoleIn_truncated.InitTrie = function(self)
  self:GenerateSubTrie(RoleInfoManifest)
end

-- Original source @RoleInfoDataTrie.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.RoleInfoTrie.RoleIn<truncated>][string:CheckRoleInfoNumberBySlotType].<upvalue:GetBadgeRed>
RoleIn_truncated.CheckRoleInfoNumberBySlotType = function()
  local red = Server.HeroServer:HasUnreadAccessorryByType(Module.Hero:GetCurShowHeroId(), EHeroAccessroy.Badge, false)
  return red
end

-- Original source @RoleInfoDataTrie.lua, lines 21-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.RoleInfoTrie.RoleIn<truncated>][string:CheckRoleInfoNumberBySlotType]
RoleIn_truncated.CheckRoleInfoNumberBySlotType__L21_31 = function(id)
  if id == 1 then
    return Module.RoleInfo:GetFirstVictoryUniteRed()
  elseif id == 3 then
    return Module.RoleInfo:GetRoleInfoFirstClickEvaluation()
  elseif id == 5 then
    local socialTbl = Server.RoleInfoServer:GetSocialRedPoint()
    return 0 < #socialTbl or GetBadgeRed()
  end
  return false
end

-- Original source @RoleInfoDataTrie.lua, lines 33-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.RoleInfoTrie.RoleIn<truncated>][string:CheckRoleInfoAvatarPoint]
RoleIn_truncated.CheckRoleInfoAvatarPoint = function(id)
  if id == Module.RoleInfo.Config.SocialBadgeTabIndex then
    return GetBadgeRed()
  end
  local socialTbl = Server.RoleInfoServer:GetSocialTypeRedPoint(id)
  return socialTbl and 0 < #socialTbl
end

return RoleIn_truncated
