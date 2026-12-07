-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.ShareConfig
-- Debug sources: @TableManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShareConfig = {}

-- Original source @TableManager.lua, lines 89-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareConfig][string:SocialShareSceneConfig].<metatable>[string:__index].<upvalue:accessTableAfterClear>
ShareConfig.SocialShareSceneConfig_index = function(t)
  local mt = getmetatable(t)
  local path = mt.__path
  assert(path)
  setmetatable(t, nil)
  local ret = Facade.TableManager:_InternalGetTable(path, true)
  assert(ret == t)
end

-- Original source @TableManager.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareConfig][string:SocialShareSceneConfig].<metatable>[string:__index]
ShareConfig.SocialShareSceneConfig_index__L100_103 = function(t, k)
  accessTableAfterClear(t)
  return t[k]
end

-- Original source @TableManager.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareConfig][string:SocialShareSceneConfig].<metatable>[string:__pairs]
ShareConfig.SocialShareSceneConfig_pairs = function(t, k)
  accessTableAfterClear(t)
  return pairs(t)
end

-- Original source @TableManager.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.ShareConfig][string:SocialShareSceneConfig].<metatable>[string:__ipairs]
ShareConfig.SocialShareSceneConfig_ipairs = function(t, k)
  accessTableAfterClear(t)
  return ipairs(t)
end

return ShareConfig
