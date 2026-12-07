-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.UnLoadInGame.ProtoUnLoadInGame
-- Debug sources: @ProtoUnLoadInGame.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoUnLoadInGame = {}

-- Original source @ProtoUnLoadInGame.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.UnLoadInGame.ProtoUnLoadInGame][string:ReLoad]
ProtoUnLoadInGame.ReLoad = function()
  ProtoMappingTool.InitProtoMapping()
end

-- Original source @ProtoUnLoadInGame.lua, lines 17-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.UnLoadInGame.ProtoUnLoadInGame][string:UnLoadInGame]
ProtoUnLoadInGame.UnLoadInGame = function()
  if pb == nil then
    return
  end
  if IsInEditor() then
    logerror("ProtoUnLoadInGame.UnLoadInGame, isInEditor, not unload.")
    return
  end
  if IsDynamicUDEnabled() then
    logerror("ProtoUnLoadInGame.UnLoadInGame, IsDynamicUDEnabled, not unload.")
    return
  end
  local index = 0
  for key, value in pairs(pb) do
    local path = ProtoLazyLoader.GetProtoFilePath(key)
    local bInWhitelist = ProtoInGameWhielist.IsInWhitelist(path)
    if path ~= nil and not bInWhitelist then
      rawset(pb, key, nil)
      package.loaded[path] = nil
    end
  end
end

return ProtoUnLoadInGame
