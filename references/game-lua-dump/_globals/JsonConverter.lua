-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @JsonConverter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JsonConverter = {}

-- Original source @JsonConverter.lua, lines 5-24.
-- First live path: PRIMARY._G[string:JsonConverter][string:Json2Table]
JsonConverter.JsonConverter_Json2Table = function(jsonPath)
  local path = jsonPath
  local bValid, content = ULuaExtension.Ext_LoadFileToString("", path)
  local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
  local Json = JsonFactory.createJson()
  if bValid and content then
    local data = Json.decode(content)
    if data and table.istable(data) then
      return data, Json
    end
  end
  return nil, Json
end

return JsonConverter
