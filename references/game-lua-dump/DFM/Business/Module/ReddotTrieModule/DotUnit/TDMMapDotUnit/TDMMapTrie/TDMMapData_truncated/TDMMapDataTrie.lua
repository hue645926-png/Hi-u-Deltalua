-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.TDMMapDotUnit.TDMMapTrie.TDMMapData<truncated>
-- Debug sources: @TDMMapDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TDMMapData_truncated = {}

-- Original source @TDMMapDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TDMMapDotUnit.TDMMapTrie.TDMMapData<truncated>][string:InitTrie]
TDMMapData_truncated.InitTrie = function(self)
  self:GenerateSubTrie(TDMMapManifest)
end

-- Original source @TDMMapDataTrie.lua, lines 17-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TDMMapDotUnit.TDMMapTrie.TDMMapData<truncated>][string:CheckAllModeRemind]
TDMMapData_truncated.CheckAllModeRemind = function(id)
  for k, v in pairs(Server.GameModeServer:GetAvailableTDMGroup() or {}) do
    local openedMap = Server.GameModeServer:GetOpenedMapInGroup(v)
    if openedMap and openedMap[1] then
      local reddotRecorder = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.TDMMapReddotRecorder)
      local modeData = Module.BattlefieldEntry:GetModeDataByGroupId(v)
      local groupIdLabelIdStr = string.format("%d_%s", v, tostring(modeData and modeData.ModeLabel or ""))
      if modeData and modeData.ModeLabel and modeData.ModeLabel ~= "" and modeData.ModeLabelNeedReddot and reddotRecorder and reddotRecorder[groupIdLabelIdStr] ~= "1" then
        return true
      end
      for i, j in pairs(openedMap) do
        local mapData = Module.BattlefieldEntry:GetMapDataByMatchId(j.match_id, v)
        local groupIdMatchIdLabelIdStr = string.format("%d_%d_%s", v, j.match_id, tostring(mapData and mapData.MapLabel or ""))
        if mapData and mapData.MapLabel and mapData.MapLabel ~= "" and mapData.MapLabelNeedReddot and reddotRecorder and reddotRecorder[groupIdMatchIdLabelIdStr] ~= "1" then
          return true
        end
      end
    end
  end
  return false
end

return TDMMapData_truncated
