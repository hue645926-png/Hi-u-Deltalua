-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Proto.ProtoMappingTool
-- Debug sources: @ProtoMappingTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoMappingTool = {}

-- Original source @ProtoMappingTool.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoMappingTool][string:InitProtoMapping]
ProtoMappingTool.InitProtoMapping = function()
  __proto_require_editor_file = IsInEditor()
  ProtoMappingTool.GenProtoMapping()
  Facade.ProtoManager:InitProtoMapping()
end

-- Original source @ProtoMappingTool.lua, lines 65-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoMappingTool][string:GenProtoMapping]
ProtoMappingTool.GenProtoMapping = function()
  local filePathCollection = {}
  for k, v in pairs(name2file) do
    if type(v) == "string" then
      local bClientPBFile = ProtoMappingTool.IsClientPBFile(v)
      local bNotFound = filePathCollection[v] == nil
      if bClientPBFile and bNotFound then
        filePathCollection[v] = true
      end
    end
  end
  local path
  for key, value in pairs(filePathCollection) do
    path = ProtoLUT.MountProtoFullPath(key)
    if path then
      require(path)
    end
  end
end

-- Original source @ProtoMappingTool.lua, lines 86-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoMappingTool][string:IsClientPBFile]
ProtoMappingTool.IsClientPBFile = function(pbFileName)
  if string.starts_with(pbFileName, "s_") or string.starts_with(pbFileName, "db_") or string.starts_with(pbFileName, "service_") or string.starts_with(pbFileName, "test") then
    return false
  end
  return true
end

return ProtoMappingTool
