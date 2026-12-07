-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Proto.ProtoLUT
-- Debug sources: @ProtoLUT.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoLUT = {}

-- Original source @ProtoLUT.lua, lines 9-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLUT][string:ProtoName2EncodeName]
ProtoLUT.ProtoName2EncodeName = function(protoName)
  local bIsValiedProtoName = ProtoLUT.IsVailidProtoName(protoName)
  if not bIsValiedProtoName then
    return nil
  end
  local encode = string.format(ProtoLUT.ENCODE_FORMAT, protoName)
  return encode
end

-- Original source @ProtoLUT.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLUT][string:ProtoName2DecodeName]
ProtoLUT.ProtoName2DecodeName = function(protoName)
  local bIsValiedProtoName = ProtoLUT.IsVailidProtoName(protoName)
  if not bIsValiedProtoName then
    return nil
  end
  local encode = string.format(ProtoLUT.DECODE_FORMAT, protoName)
  return encode
end

-- Original source @ProtoLUT.lua, lines 29-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLUT][string:ProtoName2FileName]
ProtoLUT.ProtoName2FileName = function(protoName)
  local bIsValiedProtoName = ProtoLUT.IsVailidProtoName(protoName)
  if not bIsValiedProtoName then
    return nil
  end
  local protoRawName = ProtoLUT.MountProtoKeyName2StructName(protoName)
  local fileName = name2file[protoRawName]
  if fileName == nil then
    return nil
  end
  local fullFileName = ProtoLUT.MountProtoFullPath(fileName)
  return fullFileName
end

-- Original source @ProtoLUT.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLUT][string:MountProtoKeyName2StructName]
ProtoLUT.MountProtoKeyName2StructName = function(protoName)
  return ULuautils.MountProtoKeyName2StructName(protoName)
end

-- Original source @ProtoLUT.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLUT][string:MountProtoFullPath]
ProtoLUT.MountProtoFullPath = function(fileName)
  if fileName == nil or type(fileName) ~= "string" then
    return nil
  end
  local fullFileName = string.format(ProtoLUT.FILE_DIRECTORY_FORMAT, fileName)
  return fullFileName
end

-- Original source @ProtoLUT.lua, lines 57-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Proto.ProtoLUT][string:IsVailidProtoName]
ProtoLUT.IsVailidProtoName = function(protoName)
  if protoName == nil then
    return false
  end
  if type(protoName) ~= "string" then
    return false
  end
  return true
end

return ProtoLUT
