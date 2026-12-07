-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteConstructDotUnit.BlackSite<truncated>
-- Debug sources: @BlackSiteConstructDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSite_truncated = {}

-- Original source @BlackSiteConstructDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteConstructDotUnit.BlackSite<truncated>][string:InitTrie]
BlackSite_truncated.InitTrie = function(self)
  self:GenerateSubTrie(BlackSiteConstructManifest)
end

-- Original source @BlackSiteConstructDataTrie.lua, lines 17-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteConstructDotUnit.BlackSite<truncated>][string:CheckIfTheDeviceIsUnlockedThroughId]
BlackSite_truncated.CheckIfTheDeviceIsUnlockedThroughId = function(id)
  if id == 1003 or id == 1008 or id == 1009 or id == 1012 or id == 1013 or id == 1014 or id == 1015 or id == 1016 or id == 1017 or id == 1018 then
    return false
  end
  local deviceData = Server.BlackSiteServer:GetDeviceData(id)
  if deviceData then
    return deviceData:CheckIfTheDeviceIsUnlocked()
  end
  return false
end

-- Original source @BlackSiteConstructDataTrie.lua, lines 32-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteConstructDotUnit.BlackSite<truncated>][string:CheckIfTheDeviceCanUpgradeThroughId]
BlackSite_truncated.CheckIfTheDeviceCanUpgradeThroughId = function(id)
  if id == 1003 or id == 1008 or id == 1009 or id == 1012 or id == 1013 or id == 1014 or id == 1015 or id == 1016 or id == 1017 or id == 1018 then
    return false
  end
  local deviceData = Server.BlackSiteServer:GetDeviceData(id)
  return deviceData and deviceData:GetDeviceCanUpgrade()
end

return BlackSite_truncated
