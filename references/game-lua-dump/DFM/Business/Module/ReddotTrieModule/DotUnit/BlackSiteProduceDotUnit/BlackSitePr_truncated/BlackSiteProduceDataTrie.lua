-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteProduceDotUnit.BlackSitePr<truncated>
-- Debug sources: @BlackSiteProduceDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSitePr_truncated = {}

-- Original source @BlackSiteProduceDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteProduceDotUnit.BlackSitePr<truncated>][string:InitTrie]
BlackSitePr_truncated.InitTrie = function(self)
  self:GenerateSubTrie(BlackSiteProduceManifest)
end

-- Original source @BlackSiteProduceDataTrie.lua, lines 17-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteProduceDotUnit.BlackSitePr<truncated>][string:CheckWhetherProductionIsCompletedThroughDeviceID]
BlackSitePr_truncated.CheckWhetherProductionIsCompletedThroughDeviceID = function(id)
  local deviceData = Server.BlackSiteServer:GetDeviceData(id)
  if deviceData then
    local produceLine = deviceData:GetProduceLine()
    if produceLine and produceLine:GetProdeceLineState() == BlackSiteDefine.EBlackSiteProduceLineState.Complete then
      return true
    end
  end
  return false
end

-- Original source @BlackSiteProduceDataTrie.lua, lines 31-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteProduceDotUnit.BlackSitePr<truncated>][string:CheckWhetheProduceLineIsIdleThroughDeviceID]
BlackSitePr_truncated.CheckWhetheProduceLineIsIdleThroughDeviceID = function(id)
  local deviceData = Server.BlackSiteServer:GetDeviceData(id)
  if not deviceData then
    logerror("azhengzheng:device data is nil!")
    return false
  end
  return deviceData:CheckProduceLineIsIdle()
end

return BlackSitePr_truncated
