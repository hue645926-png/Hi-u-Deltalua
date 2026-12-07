-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ThemeStruct.ThemeConfigStruct
-- Debug source: @ThemeConfigStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ThemeStruct/ThemeConfigStruct.lua
-- Native chunk: module_bytecode/000116_ThemeConfigStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ThemeConfigStruct = class("ThemeConfigStruct", LuaObject)

function ThemeConfigStruct:Ctor(serverInfo, clientInfo)
  self:RefreshServerInfo(serverInfo)
  self:InitClientInfo(clientInfo)
end

function ThemeConfigStruct:InitClientInfo(clientInfo)
  self.ThemeTabName = clientInfo.ThemeTabName
  self.ThemeTabMedia = clientInfo.ThemeTabMedia
  if self.ThemeTabName == nil then
    self.ThemeTabName = "LOC_ThemeMainConfig,1_ThemeTabName"
  end
  if self.ThemeTabMedia == nil then
    self.ThemeTabMedia = "MallGainBundle_ThemeFZ"
  end
  self.MainTabIcon = clientInfo.MainTabIcon
  self.SubTabIcon = clientInfo.SubTabIcon
end

function ThemeConfigStruct:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[ThemeConfigStruct] RefreshServerInfo serverInfo is nil")
    return
  end
  self.ThemeId = serverInfo.id
  self.ThemeTabOn = serverInfo.start_time
  self.ThemeTabOff = serverInfo.end_time
end

return ThemeConfigStruct
